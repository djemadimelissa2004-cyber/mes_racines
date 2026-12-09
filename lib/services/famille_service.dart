import 'package:mes_racines/models/personne.dart';

// Service qui garde les données de l'application en mémoire
class FamilleService {
  static String nomFamille = 'Djemadi';

  static List<Personne> personnes = [
    Personne(id: '1', prenom: 'Fatima', nom: 'Djemadi', lien: 'Grand-parent', anneeNaissance: 1948, pays: 'Algérie', role: 'Administrateur', histoires: ['Elle préparait le couscous chaque vendredi à Tlemcen.']),
    Personne(id: '2', prenom: 'Ahmed', nom: 'Djemadi', lien: 'Grand-parent', anneeNaissance: 1945, pays: 'Algérie'),
    Personne(id: '3', prenom: 'Karim', nom: 'Djemadi', lien: 'Parent', anneeNaissance: 1972, pays: 'France', histoires: ['Il est parti à Marseille en 1995 pour ses études.']),
    Personne(id: '4', prenom: 'Nadia', nom: 'Djemadi', lien: 'Parent', anneeNaissance: 1975, pays: 'Canada', visibilite: 'Proches seulement'),
    Personne(id: '5', prenom: 'Yanis', nom: 'Djemadi', lien: 'Frère/Sœur', anneeNaissance: 2008, pays: 'Canada', aValider: true),
  ];
}