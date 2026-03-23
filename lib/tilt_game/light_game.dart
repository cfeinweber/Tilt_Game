import 'package:flutter/material.dart';

class LightGame extends StatelessWidget {
  const LightGame({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Light Game'),
      ),
      body: const Center(
        child: Text('Light Game Screen'),
      ),
    );
  }
}