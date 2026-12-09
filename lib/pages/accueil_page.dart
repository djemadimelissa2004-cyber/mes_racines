import 'package:flutter/material.dart';
import 'package:mes_racines/theme/couleurs.dart';
import 'package:mes_racines/widgets/bouton_racines.dart';
import 'package:mes_racines/pages/arbre_page.dart';

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
    final TextEditingController _nomController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }
  
  void _entrer() {
    if (_nomController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Entrez votre nom pour continuer')),
      );
      return;
    }
        Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const ArbrePage()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Couleurs.creme,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 120,
              height: 130,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: const BoxDecoration(color: Couleurs.vertOlive, shape: BoxShape.circle),
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      width: 16,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF7A5A44),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Mes Racines',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Couleurs.brunFonce),
            ),
            const SizedBox(height: 12),
            const Text(
              '« Gardons la mémoire de notre famille »',
              style: TextStyle(fontSize: 17, color: Couleurs.brunFonce),
            ),
                        const SizedBox(height: 150),
            SizedBox(
              width: 300,
              child: TextField(
                controller: _nomController,
                decoration: InputDecoration(
                  hintText: 'Entrez votre nom',
                  hintStyle: const TextStyle(color: Color(0xFF9A8F85)),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFD9CFC1)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Couleurs.vertOlive),
                  ),
                ),
              ),
              
            ),
                        const SizedBox(height: 18),
            BoutonRacines(texte: 'Entrer', onPressed: _entrer),
          ],
        ),
      ),
    );
  }
}