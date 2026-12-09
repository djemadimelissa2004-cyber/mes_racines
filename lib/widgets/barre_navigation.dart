import 'package:flutter/material.dart';

// Barre du bas du prototype
class BarreNavigation extends StatelessWidget {
  const BarreNavigation({super.key});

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
        children: onglets.map((onglet) => Text(onglet)).toList(),
      ),
    );
  }
}