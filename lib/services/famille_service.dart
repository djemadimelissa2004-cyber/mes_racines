import 'package:mes_racines/models/personne.dart';
import 'package:mes_racines/models/recette.dart';

// Service qui garde les données de l'application en mémoire
class FamilleService {
  static String nomFamille = 'Djemadi';

  static List<Personne> personnes = [
    Personne(id: '1', prenom: 'Gelthoum', nom: 'Djemadi', lien: 'Grand-mère', anneeNaissance: 1945, pays: 'Tlemcen'),
    Personne(id: '2', prenom: 'Houssen', nom: 'Djemadi', lien: 'Grand-père', anneeNaissance: 1942, pays: 'Tlemcen', role: "Sans l'application"),
    Personne(id: '3', prenom: 'Djamal', nom: 'Djemadi', lien: 'Oncle', anneeNaissance: 1970, pays: 'Marseille'),
    Personne(id: '4', prenom: 'Nadia', nom: 'Djemadi', lien: 'Sœur et maman', anneeNaissance: 1978, pays: 'Béjaïa', role: "Gère l'arbre", visibilite: 'Proches seulement', histoires: ["Mon premier jour d'école", 'Le départ au Canada']),
    Personne(id: '5', prenom: 'Farida', nom: 'Djemadi', lien: 'Tante', anneeNaissance: 1975, pays: 'Marseille'),
    Personne(id: '6', prenom: 'Aksel', nom: 'Djemadi', lien: 'Cousin', anneeNaissance: 2006, pays: 'Montréal'),
    Personne(id: '7', prenom: 'Remy', nom: 'Djemadi', lien: 'Cousin', anneeNaissance: 2009, pays: 'Marseille'),
    Personne(id: '8', prenom: 'Melissa', nom: 'Djemadi', lien: 'Moi', anneeNaissance: 2004, pays: 'Montréal'),
    Personne(id: '9', prenom: 'Kylian', nom: 'Djemadi', lien: 'Neveu', anneeNaissance: 2015, pays: 'Montréal'),
    Personne(id: '10', prenom: 'Celia', nom: 'Djemadi', lien: 'Cousine', anneeNaissance: 2007, pays: 'Montréal', role: 'Invitée', aValider: true),
  ];

  static List<Recette> recettes = [
    Recette(id: '1', titre: 'Couscous', auteur: 'Gelthoum', ingredients: 'Semoule, agneau, légumes, pois chiches', etapes: 'Cuire la viande et les légumes, puis la semoule à la vapeur.', duree: 120),
    Recette(id: '2', titre: 'Makrout', auteur: 'Nadia', ingredients: 'Semoule, beurre, dattes, miel', etapes: 'Farcir la pâte avec les dattes, frire, puis tremper dans le miel.', duree: 90),
    Recette(id: '3', titre: 'Basboussa', auteur: 'Nadia', ingredients: 'Semoule, sucre, yaourt, sirop', etapes: 'Mélanger, cuire au four, puis arroser de sirop.', duree: 50),
    Recette(id: '4', titre: 'Tajine zitoune', auteur: 'Melissa', ingredients: 'Poulet, olives vertes, carottes, citron', etapes: 'Faire revenir le poulet, ajouter les olives et laisser mijoter.', duree: 60),
  ];
  
  static void ajouterPersonne(Personne personne) {
    personnes.add(personne);
  }

  static void modifierPersonne(Personne personneModifiee) {
    final index = personnes.indexWhere((p) => p.id == personneModifiee.id);
    if (index != -1) {
      personnes[index] = personneModifiee;
    }
  }

  static void supprimerPersonne(String id) {
    personnes.removeWhere((p) => p.id == id);
  }

  static String nouvelId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
  
  static void ajouterRecette(Recette recette) {
    recettes.add(recette);
  }

  static void modifierRecette(Recette recetteModifiee) {
    final index = recettes.indexWhere((r) => r.id == recetteModifiee.id);
    if (index != -1) {
      recettes[index] = recetteModifiee;
    }
  }

  static void supprimerRecette(String id) {
    recettes.removeWhere((r) => r.id == id);
  }
}