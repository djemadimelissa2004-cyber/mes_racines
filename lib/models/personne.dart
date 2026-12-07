// Modèle qui représente un membre de la famille
class Personne {
  String id;
  String prenom;
  String nom;
  String lien; // Parent, Enfant, Frère/Sœur, Grand-parent, Conjoint
  int anneeNaissance;
  String pays;

  Personne({
    required this.id,
    required this.prenom,
    required this.nom,
    required this.lien,
    required this.anneeNaissance,
    required this.pays,
  });
}