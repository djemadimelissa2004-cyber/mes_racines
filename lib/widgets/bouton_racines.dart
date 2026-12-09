import 'package:flutter/material.dart';
import 'package:mes_racines/theme/couleurs.dart';

// Bouton vert arrondi du prototype, réutilisé dans toutes les pages
class BoutonRacines extends StatelessWidget {
  final String texte;
  final VoidCallback onPressed;

  const BoutonRacines({super.key, required this.texte, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Couleurs.vertOlive,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
        ),
        onPressed: onPressed,
        child: Text(texte, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}