// Importiert das Flutter-Material-Paket, das grundlegende Widgets und Design-Ressourcen bereitstellt.
import 'package:flutter/material.dart';

// Importiert die einzelnen Level-Dateien für das Tilt-Spiel.
import 'level_labyrinth_1.dart';
import 'level_labyrinth_2.dart';
import 'level_labyrinth_3.dart';

// Definiert die Klasse TiltGame als ein StatelessWidget.
// Ein StatelessWidget ändert seinen Zustand nicht während der Laufzeit.
class TiltGame extends StatelessWidget {
  // Konstruktor der Klasse (const = unveränderbares Widget)
  const TiltGame({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold stellt die grundlegende Seitenstruktur für Material Design bereit.
    return Scaffold(
      // Erstellt eine AppBar (obere Leiste) mit dem Titel "Tilt Levels".
      appBar: AppBar(
        title: const Text("Tilt Levels"),
      ),

      // Der Hauptinhalt der Seite wird im Body definiert.
      body: Container(
        // Fügt rund um den Inhalt 20 Pixel Innenabstand hinzu.
        padding: const EdgeInsets.all(20),

        // Verleiht dem Container einen Farbverlauf-Hintergrund.
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            // Definiert zwei Farben für den Verlauf (dunkles Blau zu Mittelblau).
            colors: [Color(0xFF0B0F26), Color(0xFF101C47)],
            // Verlauf startet oben
            begin: Alignment.topCenter,
            // und endet unten
            end: Alignment.bottomCenter,
          ),
        ),

        // Die eigentliche Liste der Level-Karten (ListView = scrollbare Liste)
        child: ListView(
          children: [
            // Erstellt eine Karte für "Level 1 – Easy".
            _levelCard(
              context,
              title: "Level 1 – Easy",                         // Titel des Levels
              subtitle: "Einfaches Neon-Labyrinth",            // Untertitel/Beschreibung
              page: const LabyrinthLevel1(),                   // Seite, die beim Tippen geöffnet wird
              difficulty: "Easy",                              // Schwierigkeitsgrad
              colors: const [Color(0xFF00E5FF), Color(0xFF2B6FFF)], // Verlauf für die Karte
            ),

            // Karte für "Level 2 – Medium".
            _levelCard(
              context,
              title: "Level 2 – Medium",
              subtitle: "Mehr Wände, mehr Chaos",
              page: const LabyrinthLevel2(),
              difficulty: "Medium",
              colors: const [Color(0xFFFFC400), Color(0xFFFF9100)],
            ),

            // Karte für "Level 3 – Hard".
            _levelCard(
              context,
              title: "Level 3 – Hard",
              subtitle: "Komplex und eng",
              page: const LabyrinthLevel3(),
              difficulty: "Hard",
              colors: const [Color(0xFFFF1744), Color(0xFFD50000)],
            ),
          ],
        ),
      ),
    );
  }

  // Diese Methode erstellt das visuelle Design einer einzelnen Level-Karte.
  Widget _levelCard(
    BuildContext context, {                    // Kontext und benannte Parameter
    required Widget page,                      // Seite, die geöffnet werden soll
    required String title,                     // Überschrift (Levelname)
    required String subtitle,                  // Beschreibung
    required String difficulty,                // Schwierigkeitsgrad
    required List<Color> colors,               // Farben für den Verlauf
  }) {
    // InkWell erkennt Tipp-Gesten mit visuellem Effekt (Ripple-Effekt).
    return InkWell(
      // Wenn auf die Karte getippt wird ⇒ navigiere zur angegebenen Seite.
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      // Abgerundete Ecken für den Tipp-Effekt.
      borderRadius: BorderRadius.circular(18),

      // Container für das Layout der Karte.
      child: Container(
        // Fügt am unteren Rand Abstand zur nächsten Karte hinzu.
        margin: const EdgeInsets.only(bottom: 16),

        // Innenabstand innerhalb der Karte.
        padding: const EdgeInsets.all(18),

        // Definiert das Aussehen der Karte (Verlauf, Schatten, runde Ecken).
        decoration: BoxDecoration(
          // Runde Ecken.
          borderRadius: BorderRadius.circular(18),

          // Farbverlauf, der mit den oben übergebenen Farben erstellt wird.
          gradient: LinearGradient(colors: colors),

          // Schatten unter der Karte, damit sie „angehoben“ aussieht.
          boxShadow: const [
            BoxShadow(
              blurRadius: 12,                    // Weichheit des Schattens
              offset: Offset(0, 6),             // Verschiebung des Schattens nach unten
              color: Colors.black45,            // Farbe des Schattens
            ),
          ],
        ),

        // Inhalt der Karte wird in einer horizontalen Reihe (Row) angeordnet.
        child: Row(
          children: [
            // Das Gamepad-Symbol links auf der Karte.
            const Icon(Icons.sports_esports, size: 48, color: Colors.white),

            // Horizontaler Abstand zwischen Icon und Textbereich.
            const SizedBox(width: 16),

            // Expanded sorgt dafür, dass der Textbereich den restlichen Platz einnimmt.
            Expanded(
              child: Column(
                // Texte werden linksbündig angeordnet.
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Der Titel des Levels (z. B. „Level 1 – Easy“).
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Vertikaler Abstand unter dem Titel.
                  const SizedBox(height: 4),

                  // Der Untertitel (z. B. „Einfaches Neon-Labyrinth“).
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white70),
                  ),

                  // Vertikaler Abstand zwischen Untertitel und Schwierigkeitsgrad.
                  const SizedBox(height: 8),

                  // Schwierigkeitsgrad in kleiner, fett gedruckter Schrift.
                  Text(
                    difficulty,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
