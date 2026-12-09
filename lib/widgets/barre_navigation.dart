import 'package:flutter/material.dart';
import 'package:mes_racines/theme/couleurs.dart';

// Barre du bas du prototype
class BarreNavigation extends StatelessWidget {
  final String ongletActif;

  const BarreNavigation({super.key, required this.ongletActif});

  static const List<String> onglets = ['Arbre', 'Lieux', 'Raconter', 'Recettes', 'Famille'];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      color: Colors.white,
      padding: const EdgeInsets.only(top: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: onglets.map((onglet) {
          return Text(
            onglet,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: onglet == ongletActif ? Couleurs.vertOlive : const Color(0xFF9A8F85),
            ),
          );
        }).toList(),
      ),
    );
  }
}