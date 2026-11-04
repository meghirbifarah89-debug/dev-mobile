import 'package:flutter/material.dart';

import 'app_routes.dart';
import 'app_theme.dart';
import 'screens/accueil_screen.dart';
import 'screens/competences_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/formation_screen.dart';
import 'screens/profil_screen.dart';

void main() {
  runApp(const MonCvApp());
}

class MonCvApp extends StatelessWidget {
  const MonCvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mon CVAPP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: AppRoutes.accueil,
      routes: {
        AppRoutes.accueil: (context) => const AccueilScreen(),
        AppRoutes.formation: (context) => const FormationScreen(),
        AppRoutes.competences: (context) => const CompetencesScreen(),
        AppRoutes.contact: (context) => const ContactScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.profil) {
          final args = settings.arguments as Map<String, String>;
          return MaterialPageRoute(
            builder: (context) => ProfilScreen(
              nom: args['nom'] ?? 'Inconnu',
              niveau: args['niveau'] ?? '-',
            ),
          );
        }
        return null;
      },
    );
  }
}