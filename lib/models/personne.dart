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
  });
}