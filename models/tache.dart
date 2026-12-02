// models/ : classes de données (aucune logique d'interface)

class Tache {
  final int id;
  final String titre;
  bool terminee;

  Tache({required this.id, required this.titre, this.terminee = false});
}
