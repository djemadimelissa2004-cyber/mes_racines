// Modèle qui représente une recette de famille
class Recette {
  String id;
  String titre;
  String auteur;
  String ingredients;
  String etapes;
  int duree;

  Recette({
    required this.id,
    required this.titre,
    required this.auteur,
    required this.ingredients,
    required this.etapes,
    required this.duree,
  });
}