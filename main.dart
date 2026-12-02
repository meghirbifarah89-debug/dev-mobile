// Challenge – Gestionnaire de tâches (To-Do List) avec Provider, architecture MVC
// lib/
//  ├── main.dart
//  ├── models/tache.dart                  (M : données)
//  ├── controllers/tache_controller.dart  (C : logique + ChangeNotifier)
//  └── views/taches_page.dart             (V : interface)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/tache_controller.dart';
import 'views/taches_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => TacheController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestionnaire de Tâches',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      home: const TachesPage(),
    );
  }
}
