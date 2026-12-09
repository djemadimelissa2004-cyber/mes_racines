import 'package:flutter/material.dart';
import 'package:mes_racines/services/famille_service.dart';
import 'package:mes_racines/theme/couleurs.dart';
import 'package:mes_racines/widgets/barre_navigation.dart';

class ArbrePage extends StatefulWidget {
  const ArbrePage({super.key});

  @override
  State<ArbrePage> createState() => _ArbrePageState();
}

class _ArbrePageState extends State<ArbrePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Couleurs.creme,
      bottomNavigationBar: const BarreNavigation(ongletActif: 'Arbre'),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text(
              'Mon Arbre',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Couleurs.brunFonce),
            ),
            const SizedBox(height: 4),
            Text(
              'Famille ${FamilleService.nomFamille} · ${FamilleService.personnes.length} personnes',
              style: const TextStyle(fontSize: 16, color: Couleurs.brunFonce),
            ),
          ],
        ),
      ),
    );
  }
}