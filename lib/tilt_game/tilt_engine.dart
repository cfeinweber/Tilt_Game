// Importiert Standardbibliotheken für Timer, Zufall und mathematische Funktionen.
import 'dart:async';
import 'dart:math';

// Importiert das Flutter-Framework fürs UI.
import 'package:flutter/material.dart';

// Importiert die Sensors-API von sensors_plus, um Zugriff auf Beschleunigungswerte zu erhalten.
import 'package:sensors_plus/sensors_plus.dart';

// Ein Alias für „Liste von Strings“, die das Labyrinth beschreibt.
typedef LabyrinthMap = List<String>;

// Haupt-Widget der Spiellogik: bekommt Karte und Titel übergeben.
class TiltGameEngine extends StatefulWidget {
  final LabyrinthMap map; // Das Level-Layout als Textkarte.
  final String title;     // Überschrift im AppBar.

  const TiltGameEngine({
    super.key,
    required this.map,
    required this.title,
  });

  @override
  State<TiltGameEngine> createState() => _TiltGameEngineState();
}

// Der eigentliche Status des Spiels – hier passiert alles dynamische (Bewegung, Physik usw.).
class _TiltGameEngineState extends State<TiltGameEngine> {
  // Streams für Sensor-Daten (Beschleunigung & User-Beschleunigung)
  StreamSubscription? _accel;
  StreamSubscription? _userAccel; // wird für Sprung erkannt
  Timer? _timer;                  // für das regelmäßige Tick-Update

  // Aktuelle Position & Geschwindigkeit des Balls
  Offset ballPos = const Offset(80, 80);
  Offset ballVel = Offset.zero;

  // Aktueller Neigungswert des Geräts (x, y)
  double tiltX = 0;
  double tiltY = 0;

  // Variablen für die Sprung-Mechanik
  double jumpStrength = 0;
  bool jumping = false;

  // Physik-Konstanten
  final double accel = 900;      // Stärke der Beschleunigung
  final double friction = 0.92;  // Reibung (verlangsamt Ball)
  final double maxSpeed = 700;   // maximale Geschwindigkeit
  final double ballRadius = 10;  // Radius des Balles

  // Spielfeld-Größe
  Size? boardSize;

  // Wände und Zielinformationen
  List<Rect> walls = [];     // Normale Wände
  List<Rect> jumpWalls = []; // Wände, über die man springen kann
  Rect goal = Rect.zero;     // Zielbereich

  // Gewinn-Status
  bool won = false;
  bool dialogShown = false;

  // Abstand vom Rand, damit nichts abgeschnitten wird
  static const double inset = 20.0;

  @override
  void initState() {
    super.initState();

    // Lauscht auf normale Beschleunigungssensorwerte (X, Y-Neigung).
    _accel = accelerometerEvents.listen((e) {
      // Berechnet Neigung (-x für horizontales Kippen, y für vertikales Kippen)
      tiltX = (-e.x / 6).clamp(-1.0, 1.0);
      tiltY = (e.y / 6).clamp(-1.0, 1.0);
    });

    // Lauscht auf zusätzliche UserAcceleration -> z.B. Stoßbewegungen
    _userAccel = userAccelerometerEvents.listen((e) {
      // Wenn schnelle Bewegung nach unten passiert (z < -8) => "Sprung"
      if (e.z < -8) {
        jumpStrength = 1.0;
        jumping = true;

        // Nach 300 ms Sprung wieder deaktivieren
        Future.delayed(const Duration(milliseconds: 300), () {
          jumping = false;
          jumpStrength = 0;
        });
      }
    });

    // Alle 16 ms wird ein Tick ausgeführt (~60 FPS)
    _timer = Timer.periodic(const Duration(milliseconds: 16), (_) => _tick());
  }

  @override
  void dispose() {
    // Streams und Timer stoppen, wenn das Widget zerstört wird
    _accel?.cancel();
    _userAccel?.cancel();
    _timer?.cancel();
    super.dispose();
  }

  // ---------- Level laden und Spielfeld berechnen ----------
  void _loadLevel(Size size) {
    // Innenbereich des Spielfelds (mit Rahmen)
    final inner = Rect.fromLTWH(inset, inset, size.width - 2 * inset, size.height - 2 * inset);

    final rows = widget.map.length;         // Anzahl Zeilen
    final cols = widget.map[0].length;      // Anzahl Spalten

    // Berechne Zellengröße
    final cellW = inner.width / cols;
    final cellH = inner.height / rows;

    // Leert vorherige Leveldaten
    walls.clear();
    jumpWalls.clear();

    Offset start = const Offset(80, 80); // Startposition

    // Durchläuft jedes Zeichen in der Map und erzeugt passende Objekte.
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final ch = widget.map[r][c]; // aktuelles Zeichen
        final rect = Rect.fromLTWH(inner.left + c * cellW, inner.top + r * cellH, cellW, cellH);

        // # = Wand
        if (ch == '#') walls.add(rect);
        // H = Sprungwand
        if (ch == 'H') jumpWalls.add(rect);
        // S = Startpunkt
        if (ch == 'S') start = rect.center;
        // G = Ziel – leicht verkleinert (deflate)
        if (ch == 'G') goal = rect.deflate(min(cellW, cellH) * 0.15);
      }
    }

    // Ball initialisieren
    ballPos = start;
    ballVel = Offset.zero;
  }

  // ---------- Physik-Update pro Frame ----------
  void _tick() {
    // Wenn das Widget nicht aktiv, gewonnen oder keine Spielfeldgröße bekannt ist → abbrechen.
    if (!mounted || won || boardSize == null) return;

    const dt = 0.016; // angenommene Zeit zwischen Frames

    // Berechne Beschleunigung basierend auf Neigung
    final ax = tiltX * accel;
    final ay = tiltY * accel;

    // Geschwindigkeit aktualisieren mit Beschleunigung
    var vx = (ballVel.dx + ax * dt);
    var vy = (ballVel.dy + ay * dt);

    // Begrenze die Geschwindigkeit auf maxSpeed
    final sp = sqrt(vx * vx + vy * vy);
    if (sp > maxSpeed) {
      final s = maxSpeed / sp;
      vx *= s;
      vy *= s;
    }

    // Reibung anwenden → Ball verlangsamt sich über Zeit
    vx *= friction;
    vy *= friction;

    // Nächstes Positionsupdate
    var nextPos = ballPos + Offset(vx * dt, vy * dt);

    // Kollision mit Spielfeldrändern prüfen
    nextPos = _bounds(nextPos);

    // Wände prüfen und ggf. Kollision berechnen
    final (posAfterWalls, velAfterWalls) = _collideWalls(nextPos, Offset(vx, vy));

    // Position & Geschwindigkeit anpassen
    ballPos = posAfterWalls;
    ballVel = velAfterWalls;

    // Ziel erreicht?
    if (Rect.fromCircle(center: ballPos, radius: ballRadius).overlaps(goal)) {
      won = true;
      ballVel = Offset.zero;
      // Wenn noch kein Dialog gezeigt → anzeigen
      if (!dialogShown) {
        dialogShown = true;
        _showWinDialog();
      }
    }

    // UI aktualisieren (Ball neu zeichnen)
    setState(() {});
  }

  // ---------- Spielfeldgrenzen prüfen ----------
  Offset _bounds(Offset p) {
    final left = inset + ballRadius;
    final top = inset + ballRadius;
    final right = boardSize!.width - inset - ballRadius;
    final bottom = boardSize!.height - inset - ballRadius;
    return Offset(p.dx.clamp(left, right), p.dy.clamp(top, bottom));
  }

  // ---------- Wand-Kollision ----------
  (Offset, Offset) _collideWalls(Offset pos, Offset vel) {
    var p = pos;
    var v = vel;

    // Kollisionsprüfung für normale Wände
    for (final w in walls) {
      p = _resolveCollision(p, v, w)?.$1 ?? p;
      v = _resolveCollision(p, v, w)?.$2 ?? v;
    }

    // Wenn kein Sprung aktiv ist, prüfe auch Sprungwände
    if (!jumping) {
      for (final w in jumpWalls) {
        p = _resolveCollision(p, v, w)?.$1 ?? p;
        v = _resolveCollision(p, v, w)?.$2 ?? v;
      }
    }

    return (p, v);
  }

  // ---------- Einzelne Wandkollision berechnen ----------
  (Offset, Offset)? _resolveCollision(Offset p, Offset v, Rect w) {
    // Finde den nächsten Punkt auf der Wand zum Ballmittelpunkt
    final cx = p.dx.clamp(w.left, w.right);
    final cy = p.dy.clamp(w.top, w.bottom);

    final dx = p.dx - cx;
    final dy = p.dy - cy;

    final dist2 = dx * dx + dy * dy;
    final r2 = ballRadius * ballRadius;

    // Wenn Abstand größer als Radius → keine Kollision
    if (dist2 >= r2) return null;

    // Normale Richtung berechnen
    final dist = sqrt(max(dist2, 0.0001));
    final nx = dx / dist;
    final ny = dy / dist;

    // Ball aus der Wand herausdrücken
    final push = ballRadius - dist;
    final newPos = p + Offset(nx * push, ny * push);

    // Geschwindigkeit nach Kollision anpassen (Reflexion)
    final dot = v.dx * nx + v.dy * ny;
    final newVel = v - Offset(nx * dot, ny * dot) * 0.9;

    return (newPos, newVel);
  }

  // ---------- Gewinn-Dialog anzeigen ----------
  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // Dialog kann nicht durch Tippen außerhalb geschlossen werden
      builder: (_) => AlertDialog(
        title: const Text("🎉 Geschafft!"),
        content: const Text("Weiter zum nächsten Level?"),
        actions: [
          // Zurück ins Hauptmenü
          TextButton(
            onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
            child: const Text("Menü"),
          ),
          // Level neustarten
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Nochmal"),
          ),
        ],
      ),
    );
  }

  // ---------- UI-Aufbau ----------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      // LayoutBuilder liefert verfügbare Größe (wichtig fürs Level-Layout)
      body: LayoutBuilder(
        builder: (_, c) {
          final size = Size(c.maxWidth, c.maxHeight);
          if (boardSize == null || boardSize != size) {
            boardSize = size;
            _loadLevel(size);
          }

          // Stack legt Ball und Spielfeld übereinander
          return Stack(
            children: [
              // Hintergrund und Elemente werden vom CustomPainter gezeichnet
              Positioned.fill(
                child: CustomPaint(
                  painter: _NeonPainter(
                    walls: walls,
                    jumpWalls: jumpWalls,
                    goal: goal,
                    inset: inset,
                    won: won,
                  ),
                ),
              ),
              // Der Ball selbst wird als farbiger Kreis dargestellt
              Positioned(
                left: ballPos.dx - ballRadius,
                top: ballPos.dy - ballRadius,
                child: Container(
                  width: ballRadius * 2,
                  height: ballRadius * 2,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [Colors.white, Color(0xFF1E88E5)],
                      center: Alignment(-0.3, -0.3),
                    ),
                    boxShadow: [
                      BoxShadow(
                          blurRadius: 12, spreadRadius: 2, color: Colors.blueAccent)
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ---------- Painter-Klasse, die das Spielfeld zeichnet ----------
class _NeonPainter extends CustomPainter {
  final List<Rect> walls;
  final List<Rect> jumpWalls;
  final Rect goal;
  final double inset;
  final bool won;

  _NeonPainter({
    required this.walls,
    required this.jumpWalls,
    required this.goal,
    required this.inset,
    required this.won,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Hintergrund mit Farbverlauf
    final bg = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF0B0F26), Color(0xFF152057)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);

    // Wandfarbe und Umrandung
    final wallPaint = Paint()..color = const Color(0xFF1F2A44);
    final outline = Paint()
      ..color = Colors.white12
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Alle normalen Wände zeichnen
    for (final r in walls) {
      canvas.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(8)), wallPaint);
      canvas.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(8)), outline);
    }

    // Sprungwände in anderer Farbe
    final jumpPaint = Paint()..color = const Color(0xFF7B1FA2);
    for (final r in jumpWalls) {
      canvas.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(8)), jumpPaint);
    }

    // Ziel: grün bei Gewinn, sonst cyan
    final goalPaint = Paint()..color = won ? Colors.green : Colors.cyanAccent;
    canvas.drawRRect(RRect.fromRectAndRadius(goal, const Radius.circular(12)), goalPaint);
  }

  @override
  bool shouldRepaint(_) => true; // Ständig neu zeichnen erlaubt
}
