// controllers/ : logique de gestion des tâches (l'état global partagé)

import 'package:flutter/foundation.dart';
import '../models/tache.dart';

class TacheController extends ChangeNotifier {
  final List<Tache> _taches = [];
  int _prochainId = 0;

  // Les deux listes demandées (lecture seule depuis l'interface)
  List<Tache> get aFaire => _taches.where((t) => !t.terminee).toList();
  List<Tache> get terminees => _taches.where((t) => t.terminee).toList();

  // Nombre de tâches dans chaque liste
  int get nbAFaire => aFaire.length;
  int get nbTerminees => terminees.length;

  /// Ajouter une nouvelle tâche (ignorée si le titre est vide)
  void ajouter(String titre) {
    final texte = titre.trim();
    if (texte.isEmpty) return;
    _taches.add(Tache(id: _prochainId++, titre: texte));
    notifyListeners();
  }

  /// Marquer une tâche comme terminée : elle passe dans la 2e liste
  void terminer(Tache tache) {
    tache.terminee = true;
    notifyListeners();
  }

  /// Supprimer une tâche de la liste terminée
  void supprimer(Tache tache) {
    _taches.removeWhere((t) => t.id == tache.id);
    notifyListeners();
  }

  /// Bonus : "Tout effacer" dans la liste des tâches terminées
  void toutEffacerTerminees() {
    _taches.removeWhere((t) => t.terminee);
    notifyListeners();
  }

  /// Vider la liste "À faire" (icône poubelle de la colonne de gauche)
  void toutEffacerAFaire() {
    _taches.removeWhere((t) => !t.terminee);
    notifyListeners();
  }
}
