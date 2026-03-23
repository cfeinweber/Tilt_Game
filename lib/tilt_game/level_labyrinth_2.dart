// Importiert das Flutter-Material-Framework — notwendig für Widgets, Layouts und UI-Elemente.
import 'package:flutter/material.dart';

// Importiert die Spiellogik (TiltGameEngine), die Sensoren, Bewegung und Physik steuert.
import 'tilt_engine.dart';

// Definiert eine neue Klasse für das zweite Level deines Spiels.
// Da das Level fix (statisch) ist und keine Zustandsänderungen hat, verwenden wir ein StatelessWidget.
class LabyrinthLevel2 extends StatelessWidget {
  // Konstruktor der Klasse – 'const' bedeutet: unveränderlich (keine dynamischen Variablen im Widget).
  const LabyrinthLevel2({super.key});

  // Definiert die Karte (Map) des Labyrinths als statische Textdarstellung.
  // Jedes Zeichen in einem String entspricht einer Zellposition im Spielfeld.
  // Legende:
  // - '#' = Wand
  // - '.' = freier Weg
  // - 'S' = Startpunkt (Startposition des Balls)
  // - 'G' = Ziel (Goal)
  // - 'H' = spezielle Wand, über die gesprungen werden kann (Jump-Wall)
  static const map = [
    "####################################",  // Oberer Rand des Labyrinths
    "#S.................................#",  // 'S' = Start, '.' = Wege
    "#..................................#",  // Viele Mauern und Gänge
    "#....#######################.......#",
    "#...........##............##.......#",
    "#...........##............##.......#",
    "#######.....##.....##..............#",
    "#...........##.....##..............#",
    "#...........##.....#################",
    "#..H..########..............H......#",
    "#.....##....................H......#",
    "#.....##...........###########.....#",
    "#.....###############..............#",
    "#..................##..............#",
    "#..................##....##........#",
    "###HHH########.....###########.....#",
    "#...........##.....##..............#",
    "#...........#########..............#",
    "#######.....##.....##.....##########",
    "#....##.....##.....##..............#",
    "#....#########.....##..............#",
    "#....##............##......##......#",
    "#....##............##......##......#",  // 'G' = Ziel (Goal)
    "#....##......########......##......#",
    "#....##....................##......#",  // Oberer Rand des Labyrinths
    "#.....H.................#####......#",  // 'S' = Start, '.' = Wege
    "#.....H....................##......#",  // Viele Mauern und Gänge
    "#....################......##......#",
    "#....##............##......##......#",
    "#....##....................##......#",
    "#######.....##.....................#",
    "#...........##.....##..............#",
    "#...........##.....#################",
    "#..H..########.....................#",
    "#.....##...........................#",
    "#.....##...........##########......#",
    "#.....###############..............#",
    "#..................##..............#",
    "#..................##....#####.....#",
    "##############.....##....#####.....#",
    "#G...........H.....##..............#",
    "#............H.....##..............#",
    "#######..H..##.....####....#########",
    "#....##.....##.....##..............#",
    "#....##.....#########..............#",
    "#..........................##......#",
    "#..........................##......#",  // 'G' = Ziel (Goal)
    "####################################", // untere Begrenzung
  ];

  // Baut das Level-Widget. Wird von Flutter aufgerufen, um das UI darzustellen.
  @override
  Widget build(BuildContext context) {
    // Übergibt die Karte (map) und den Leveltitel an die TiltGameEngine.
    // Diese Engine sorgt für das Rendern, die Physik und die Sensorsteuerung innerhalb des Levels.
    return const TiltGameEngine(
      map: map,                  // übergibt die oben definierte Karte
      title: "Level 2 – Medium", // Titel für die AppBar innerhalb des Spiels
    );
  }
}
//H ist sprung