import 'package:flutter/material.dart';
import 'package:mes_racines/pages/accueil_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Mes Racines',
      debugShowCheckedModeBanner: false,
      home: AccueilPage(),
    );
  }
}
