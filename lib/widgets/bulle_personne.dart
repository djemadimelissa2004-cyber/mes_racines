import 'package:flutter/material.dart';
import 'package:mes_racines/models/personne.dart';
import 'package:mes_racines/theme/couleurs.dart';

// Bulle ronde d'un membre de l'arbre (composant "boulle" du prototype)
class BullePersonne extends StatelessWidget {
  final Personne personne;
  final VoidCallback onTap;

  const BullePersonne({super.key, required this.personne, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 76,
        height: 76,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFE2EEE6),
          shape: BoxShape.circle,
          border: Border.all(color: Couleurs.vertOlive, width: 2),
        ),
        child: Text(
          personne.prenom,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}