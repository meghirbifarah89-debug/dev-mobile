import 'package:flutter/material.dart';

import '../app_routes.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accueil')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 70,
                backgroundImage: const AssetImage('assets/images/profil.jpg'),
                onBackgroundImageError: (error, stackTrace) {
                  debugPrint('IMAGE ERROR: $error');
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Maryam',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Étudiante en informatique de gestion',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.profil,
                    arguments: {
                      'nom': 'Maryam',
                      'niveau': 'Licence en informatique de gestion',
                    },
                  );
                },
                child: const Text('Mon profil'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.formation),
                child: const Text('Ma formation'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.competences),
                child: const Text('Mes compétences'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.contact),
                child: const Text('Me contacter'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}