// Importiert das Flutter-Material-Design-Paket, das Widgets und Funktionen
// für das Erstellen moderner UI-Elemente bereitstellt.
import 'package:flutter/material.dart';

// Importiert die Datei 'home_page.dart', in der vermutlich die Startseite (HomePage) definiert ist.
import 'home_page.dart';

// Die Hauptfunktion der App – sie ist der Einstiegspunkt jedes Dart-Programms.
void main() {
  // Startet die Flutter-App und übergibt eine Instanz der Klasse SensorGamesApp.
  runApp(const SensorGamesApp());
}

// Definiert eine neue Klasse namens SensorGamesApp, die ein StatelessWidget ist.
// Ein StatelessWidget ist ein Widget, das keine sich ändernden Zustände hat.
class SensorGamesApp extends StatelessWidget {
  // Konstruktor der Klasse – 'const' bedeutet, dass das Widget unveränderlich ist.
  const SensorGamesApp({super.key});

  // Überschreibt die build()-Methode, die das UI der App beschreibt.
  @override
  Widget build(BuildContext context) {
    // Gibt ein MaterialApp-Widget zurück, das die Grundstruktur einer Flutter-App liefert.
    return MaterialApp(
      // Der Titel der App – wird z. B. in Task-Managern oder im App-Switcher angezeigt.
      title: 'Sensor Mini Games',

      // Definiert das visuelle Thema der App (Farben, Schriften, Material-Design-Varianten).
      // useMaterial3: true aktiviert das aktuelle Material-Design 3 von Google.
      theme: ThemeData(useMaterial3: true),

      // Bestimmt das Widget, das beim Starten der App als Erstes angezeigt wird.
      // Hier also die HomePage (die in home_page.dart definiert ist).
      home: const HomePage(),
    );
  }
}
