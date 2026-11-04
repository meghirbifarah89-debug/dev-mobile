import 'package:flutter/material.dart';

class FormationScreen extends StatelessWidget {
  const FormationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formations = [
      {
        'titre': 'Licence en informatique de gestion',
        'lieu': 'ESSECT',
        'periode': '2024 - présent',
      },
      {
        'titre': 'Baccalauréat',
        'lieu': 'Lycée',
        'periode': '2023',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Formation')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: formations.length,
              itemBuilder: (context, index) {
                final f = formations[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.school),
                    title: Text(f['titre']!),
                    subtitle: Text('${f['lieu']} • ${f['periode']}'),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Retour'),
            ),
          ),
        ],
      ),
    );
  }
}