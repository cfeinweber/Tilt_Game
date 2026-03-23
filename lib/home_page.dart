import 'package:flutter/material.dart';
import 'tilt_game/tilt_game.dart';
import 'tilt_game/light_game.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      // Erstellt eine App-Bar mit dem Titel „Sensor Mini Games“.
      appBar: AppBar(title: const Text('Sensor Mini Games')),

      // Der Hauptinhalt der Seite: ein Rasterlayout (GridView) mit quadratischen Kacheln.
      body: GridView.count(
        // Legt den Innenabstand (Padding) um das Raster fest.
        padding: const EdgeInsets.all(16),

        // Bestimmt, dass das Raster zwei Spalten hat.
        crossAxisCount: 2,

        // Abstand zwischen den Spalten.
        crossAxisSpacing: 16,

        // Abstand zwischen den Zeilen.
        mainAxisSpacing: 16,

        // Die Listenelemente (Widgets), die im Raster angezeigt werden.
        children: [
          // Erstellt eine Kachel für das Tilt Game.
          _gameTile(
            context,                        // Übergibt den Kontext.
            title: 'Tilt Game',              // Titel der Kachel.
            icon: Icons.screen_rotation,     // Symbol, das auf der Kachel angezeigt wird.
            page: const TiltGame(),          // Seite, die geöffnet wird, wenn man auf die Kachel tippt.
          ),

          // Erstellt eine Kachel für das Light Game.
          _gameTile(
            context,
            title: 'Light Game',
            icon: Icons.light_mode,
            page: const LightGame(),
          ),
        ],
      ),
    );
  }

  // Hilfsmethode innerhalb der Klasse — sie erstellt eine einzelne Kachel (Tile) für ein Spiel.
  Widget _gameTile(
    BuildContext context, {                // Erhält den Build-Kontext und benannte Parameter.
    required String title,                 // Erforderlicher Text-Titel für die Kachel.
    required IconData icon,                // Erforderliches Symbol.
    required Widget page,                  // Widget/Seite, die geöffnet wird, wenn man auf die Kachel tippt.
  }) {
    // GestureDetector erkennt Benutzerinteraktionen (z. B. Tippen, Wischen, Drücken).
    return GestureDetector(
      // Wird aufgerufen, wenn der Benutzer auf die Kachel tippt.
      onTap: () {
        // Öffnet eine neue Seite mit einem Übergang (Navigation in Flutter).
        Navigator.push(
          context,                                       // Aktueller Kontext.
          MaterialPageRoute(builder: (_) => page),        // Erstellt eine Route zur 'page'.
        );
      },

      // Card ist ein visuell abgesetztes Element (mit Hintergrund und Schatten),
      // das typische Material-Design-Karten darstellt.
      child: Card(
        elevation: 4,                                     // Leichter Schatteneffekt unter der Karte.

        // Inhalt der Karte (Icon und Text werden vertikal angeordnet).
        child: Column(
          // Zentriert Inhalte vertikal in der Mitte der Karte.
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Zeigt das Icon des Spiels an.
            Icon(icon, size: 48),

            // Fügt einen vertikalen Abstand zwischen Icon und Text hinzu.
            const SizedBox(height: 12),

            // Zeigt den Spieletitel unterhalb des Icons an.
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
