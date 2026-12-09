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
    return const Scaffold(
      backgroundColor: Couleurs.creme,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Mes Racines',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Couleurs.brunFonce),
            ),
                        SizedBox(height: 12),
            Text(
              '« Gardons la mémoire de notre famille »',
              style: TextStyle(fontSize: 17, color: Couleurs.brunFonce),
            ),
          ],
        ),
      ),
    );
  }
}