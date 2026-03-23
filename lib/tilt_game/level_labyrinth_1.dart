// Importiert das Flutter-Framework, um Widgets und Material‑Design-Komponenten zu nutzen.
import 'package:flutter/material.dart';

// Importiert die Spiellogik-Engine, in der Physik und Sensorsteuerung implementiert sind.
import 'tilt_engine.dart';

// Definiert die Klasse für Level 1 als eigenes Widget.
// Da das Level fix ist (nur Karte & Titel), reicht ein StatelessWidget.
class LabyrinthLevel1 extends StatelessWidget {
  // Konstruktor der Klasse, `const` weil das Widget keine variablen Zustände hat.
  const LabyrinthLevel1({super.key});

  // Das Level‑Layout als Textkarte.
  // Jedes Zeichen steht für ein Element auf dem Spielfeld:
  // - '#' = Wand
  // - '.' = freier Weg
  // - 'S' = Startposition
  // - 'G' = Zielpunkt
  static const map = [
    "####################################",  // Oberer Rand des Labyrinths
    "#S........................##.......#",  // 'S' = Start, '.' = Wege
    "#.........................##.......#",  // Viele Mauern und Gänge
    "#....################.....##.......#",
    "#..................##.....##.......#",
    "#..................##.....##.......#",
    "#######.....##.....##..............#",
    "#...........##.....##..............#",
    "#...........##.....#################",
    "#..H..########.....................#",
    "#.....##...........................#",
    "#.....##...........##########......#",
    "#.....###############..............#",
    "#..................##..............#",
    "#..................##....#####.....#",
    "##############.....##....#####.....#",
    "#...........##.....##..............#",
    "#...........##.....##..............#",
    "#######.....##.....####....#########",
    "#....##.....##.....##..............#",
    "#....##.....##.....##..............#",
    "#..................##......##......#",
    "#..................##......##.....G#",  // 'G' = Ziel (Goal)
    "####################################",  // Untere Begrenzung
  ];

  // Baut die Benutzeroberfläche des Levels auf.
  @override
  Widget build(BuildContext context) {
    // Ruft direkt die Spiellogik auf (TiltGameEngine) und übergibt Karte & Titel.
    return const TiltGameEngine(
      map: map,                       // Übergibt die statische Karte oben
      title: "Level 1 – Easy",        // Überschrift für die AppBar
    );
  }
}
