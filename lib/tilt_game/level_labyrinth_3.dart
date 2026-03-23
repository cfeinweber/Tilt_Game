// Importiert das Flutter-Material-Framework, das notwendige UI-Komponenten und Widgets bereitstellt.
import 'package:flutter/material.dart';

// Importiert die Spiellogik (TiltGameEngine), die das Verhalten des Balls, die Sensorsteuerung
// und die Physik wie Kollisionen und Sprünge übernimmt.
import 'tilt_engine.dart';

// Definiert das dritte Level deines Spiels. Dieses Level wird – wie die anderen – als eigenständiges Widget erstellt.
// Es verwendet ein StatelessWidget, da das Level selbst keine sich ändernden Zustände verwaltet.
class LabyrinthLevel3 extends StatelessWidget {
  // Konstruktor der Klasse – durch "const" wird das Widget unveränderlich (optimiert für Performance).
  const LabyrinthLevel3({super.key});

  // Hier wird die Karte (Map) des dritten Levels als Textmatrix definiert.
  // Jedes Zeichen im String steht für eine Zelle im Spielfeldraster.
  // Legende:
  // '#' = Wand (nicht passierbar)
  // '.' = freier Weg
  // 'S' = Startpunkt (Ball startet hier)
  // 'G' = Zielpunkt (Goal)
  // 'H' = Sprunghindernis (wird nur übersprungen, wenn man „jumpend“ ist)
  static const map = [
    "####################################",  // Oberer Rand des Labyrinths
    "#..................##.............S#",  // 'S' = Start, '.' = Wege
    "#..................##..............#",  // Viele Mauern und Gänge
    "#....#########.H.H.#########.......#",
    "#...........##............##.......#",
    "#...........##............##.......#",
    "#######.....##.....##..............#",
    "#...........##.....##..............#",
    "#...........##.....#################",
    "#.....########.....................#",
    "#.....##...........................#",
    "#.....##...........###########.....#",
    "#.....###############..............#",
    "#..................##...H..H...H...#",
    "#..................##..............#",
    "###HHH########.....#####....########",
    "#...........##.....##..............#",
    "#...........#########..............#",
    "#....##.....##..G..##.....##########",
    "#....##.....##.....##..............#",
    "#....#########.....##..............#",
    "#....##............##########......#",
    "#....##............##......##......#",  // 'G' = Ziel (Goal)
    "#....##..HH..########......##...H..#",
    "#....##....................##......#",  // Oberer Rand des Labyrinths
    "#....##.................#####..H...#",  // 'S' = Start, '.' = Wege
    "#....##..............#.....##......#",  // Viele Mauern und Gänge
    "#....##.....#########......##......#",
    "#....##............##......##......#",
    "#....##............##......##......#",
    "#.HH.##.....##.....##..............#",
    "#....##.....##.....##..............#",
    "#######.....##.....##..H...#########",
    "#.....########.....##..............#",
    "#..................##..............#",
    "#..................##########......#",
    "#.....###############..............#",
    "#...........##.............H.......#",
    "#...........##...........#####.....#",
    "#....#########.....##....#####.....#",
    "#....##......H.....##..............#",
    "#....##......H.....##..............#",
    "#....##..H..##.....#################",
    "#....##.....##.....##..............#",
    "#....##.....#########..............#",
    "#..........................##......#",
    "#..........................##......#",  // 'G' = Ziel (Goal)
    "####################################",  // untere Spielfeldgrenze
  ];

  // Baut das Widget für das Level.
  @override
  Widget build(BuildContext context) {
    // Gibt eine Instanz der TiltGameEngine zurück, die das Level rendert und steuert.
    return const TiltGameEngine(
      map: map,                // übergibt die oben definierte Karte
      title: "Level 3 – Hard", // Titel für die AppBar in der Engine-Ansicht
    );
  }
}
