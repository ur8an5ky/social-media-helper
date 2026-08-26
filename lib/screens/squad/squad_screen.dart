import 'package:flutter/material.dart';

class SquadScreen extends StatelessWidget {
  const SquadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skład')),
      body: const Center(child: Text('Tryb: Skład')),
    );
  }
}