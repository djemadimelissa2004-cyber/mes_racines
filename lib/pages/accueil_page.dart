import 'package:flutter/material.dart';
import 'package:mes_racines/theme/couleurs.dart';

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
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
          ],
        ),
      ),
    );
  }
}