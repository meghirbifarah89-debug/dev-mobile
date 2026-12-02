// views/ : interface utilisateur uniquement.
// L'accès au contrôleur se fait UNIQUEMENT via Provider.of(context).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/tache_controller.dart';
import '../models/tache.dart';

class TachesPage extends StatefulWidget {
  const TachesPage({super.key});

  @override
  State<TachesPage> createState() => _TachesPageState();
}

class _TachesPageState extends State<TachesPage> {
  // Le TextEditingController est un état local de la vue (pas global)
  final _saisie = TextEditingController();

  void _ajouter() {
    // listen: false car on appelle une méthode, on n'affiche rien
    Provider.of<TacheController>(context, listen: false).ajouter(_saisie.text);
    _saisie.clear();
  }

  @override
  void dispose() {
    _saisie.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestionnaire de Tâches'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Zone de saisie
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _saisie,
                    decoration: const InputDecoration(
                      hintText: 'Nouvelle tâche...',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onSubmitted: (_) => _ajouter(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _ajouter, child: const Text('Ajouter')),
              ],
            ),
          ),
          // Les deux listes côte à côte
          const Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: ColonneAFaire()),
                Expanded(child: ColonneTerminees()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Colonne "À faire" ----------
class ColonneAFaire extends StatelessWidget {
  const ColonneAFaire({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<TacheController>(context);
    return _Colonne(
      titre: 'À faire (${ctrl.nbAFaire})',
      couleur: Colors.orange.shade100,
      onToutEffacer: ctrl.nbAFaire == 0 ? null : ctrl.toutEffacerAFaire,
      taches: ctrl.aFaire,
      action: (t) => IconButton(
        icon: const Icon(Icons.check, color: Colors.green),
        tooltip: 'Marquer comme terminée',
        onPressed: () => ctrl.terminer(t),
      ),
    );
  }
}

// ---------- Colonne "Terminées" ----------
class ColonneTerminees extends StatelessWidget {
  const ColonneTerminees({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<TacheController>(context);
    return _Colonne(
      titre: 'Terminées (${ctrl.nbTerminees})',
      couleur: Colors.green.shade100,
      // Bonus : bouton "Tout effacer"
      onToutEffacer: ctrl.nbTerminees == 0 ? null : ctrl.toutEffacerTerminees,
      taches: ctrl.terminees,
      action: (t) => IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        tooltip: 'Supprimer',
        onPressed: () => ctrl.supprimer(t),
      ),
    );
  }
}

// ---------- Widget réutilisable pour une colonne ----------
class _Colonne extends StatelessWidget {
  final String titre;
  final Color couleur;
  final VoidCallback? onToutEffacer;
  final List<Tache> taches;
  final Widget Function(Tache) action;

  const _Colonne({
    required this.titre,
    required this.couleur,
    required this.onToutEffacer,
    required this.taches,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: couleur,
      padding: const EdgeInsets.all(6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(titre,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              IconButton(
                icon: const Icon(Icons.delete_forever),
                color: Colors.red,
                tooltip: 'Tout effacer',
                onPressed: onToutEffacer,
              ),
            ],
          ),
          Expanded(
            child: taches.isEmpty
                ? const Center(child: Text('Aucune tâche'))
                : ListView(
                    children: [
                      for (final t in taches)
                        Card(
                          child: ListTile(
                            dense: true,
                            title: Text(t.titre),
                            trailing: action(t),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
