// Exercice pratique – Compteur global avec Provider
// pubspec.yaml :  dependencies: provider: ^6.0.0   (ou : flutter pub add provider)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 1. Le modèle : un ChangeNotifier qui contient l'état global
class Compteur extends ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners(); // reconstruit les widgets qui écoutent
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}

// 2. On fournit le modèle tout en haut de l'arbre des widgets
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Compteur(),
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
      home: Scaffold(
        appBar: AppBar(title: const Text('Compteur Provider')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MonWidgetPrincipal(),
              SizedBox(height: 20),
              SecondWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

// 3. Premier consommateur : affiche la valeur + bouton Incrémenter
class MonWidgetPrincipal extends StatelessWidget {
  const MonWidgetPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    final compteur = Provider.of<Compteur>(context);
    return Column(
      children: [
        Text('Compteur principal : ${compteur.count}',
            style: const TextStyle(fontSize: 22)),
        ElevatedButton(
          onPressed: compteur.increment,
          child: const Text('Incrémenter'),
        ),
      ],
    );
  }
}

// 4. Second consommateur : même valeur + bouton Décrémenter
class SecondWidget extends StatelessWidget {
  const SecondWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final compteur = Provider.of<Compteur>(context);
    return Column(
      children: [
        Text('Compteur secondaire : ${compteur.count}',
            style: const TextStyle(fontSize: 20)),
        ElevatedButton(
          onPressed: compteur.decrement,
          child: const Text('Décrémenter'),
        ),
      ],
    );
  }
}
