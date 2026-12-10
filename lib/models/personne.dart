// Modèle qui représente un membre de la famille
class Personne {
  String id;
  String prenom;
  String nom;
  String lien; // Parent, Enfant, Frère/Sœur, Grand-parent, Conjoint
  int anneeNaissance;
  String pays;
  String visibilite; // Toute la famille, Proches seulement, Juste pour moi
  String role; // Membre ou Administrateur
  bool aValider; // true si la personne attend d'être acceptée
  List<String> histoires; // souvenirs racontés sur cette personne

  Personne({
    required this.id,
    required this.prenom,
    required this.nom,
    required this.lien,
    required this.anneeNaissance,
    required this.pays,
    this.visibilite = 'Toute la famille',
    this.role = 'Membre',
    this.aValider = false,
    List<String>? histoires,
  }) : histoires = histoires ?? [];

  // Prénom + nom, par exemple "Nadia Djemadi"
  String get nomComplet => '$prenom $nom';

  // Première lettre du prénom, affichée dans la bulle
  String get initiale => prenom.isNotEmpty ? prenom[0].toUpperCase() : '?';
  
  int get generation {
    if (lien.startsWith('Grand')) return 1;
    if (['Parent', 'Oncle', 'Tante', 'Sœur et maman'].contains(lien)) return 2;
    return 3;
  }
}