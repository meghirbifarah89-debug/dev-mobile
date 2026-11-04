import 'package:flutter/material.dart';

class CompetencesScreen extends StatelessWidget {
  const CompetencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const competences = [
      'Flutter',
      'Dart',
      'HTML / CSS',
      'JavaScript',
      'SQL',
      'Git & GitHub',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Compétences')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: competences
                    .map((c) => Chip(
                  label: Text(c),
                  avatar: const Icon(Icons.check_circle, size: 18),
                ))
                    .toList(),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Retour'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}