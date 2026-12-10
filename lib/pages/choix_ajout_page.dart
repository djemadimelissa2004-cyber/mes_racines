import 'package:flutter/material.dart';
import 'package:mes_racines/pages/formulaire_personne_page.dart';
import 'package:mes_racines/theme/couleurs.dart';
import 'package:mes_racines/widgets/barre_navigation.dart';

class ChoixAjoutPage extends StatelessWidget {
  const ChoixAjoutPage({super.key});

  static const List<String> choix = ['👤 Personne', '🎙️ Histoire', '🍲 Recette', '📍 Lieu', '😊 Moment'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Couleurs.creme,
      appBar: AppBar(
        backgroundColor: Couleurs.creme,
        foregroundColor: Couleurs.brunFonce,
        elevation: 0,
      ),
      bottomNavigationBar: const BarreNavigation(ongletActif: 'Arbre'),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Que veux-tu ajouter ?',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Couleurs.brunFonce),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 176 / 90,
                children: choix.map((texte) => _tuile(context, texte)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tuile(BuildContext context, String texte) {
    return GestureDetector(
      onTap: () {
        if (texte == '👤 Personne') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormulairePersonnePage()),
          );
        }
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFD9CFC1)),
        ),
        child: Text(texte, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      ),
    );
  }
}