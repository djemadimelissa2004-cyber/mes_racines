import 'package:flutter/material.dart';
import 'package:mes_racines/models/personne.dart';
import 'package:mes_racines/theme/couleurs.dart';
import 'package:mes_racines/widgets/bouton_racines.dart';

class VisibilitePage extends StatefulWidget {
  final Personne personne;

  const VisibilitePage({super.key, required this.personne});

  @override
  State<VisibilitePage> createState() => _VisibilitePageState();
}

class _VisibilitePageState extends State<VisibilitePage> {
  static const List<String> choix = ['Toute la famille', 'Proches seulement', 'Personnes choisies'];
  late String _choix;

  @override
  void initState() {
    super.initState();
    _choix = widget.personne.visibilite;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Couleurs.creme,
      appBar: AppBar(backgroundColor: Couleurs.creme, foregroundColor: Couleurs.brunFonce, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Qui peut voir le profil de ${widget.personne.prenom} ?',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Couleurs.brunFonce),
            ),
            const SizedBox(height: 20),
            ...choix.map((option) {
              return ListTile(
                leading: Icon(
                  option == _choix ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                  color: Couleurs.vertOlive,
                ),
                title: Text(option, style: const TextStyle(fontSize: 20)),
                onTap: () => setState(() => _choix = option),
              );
            }),
            const Spacer(),
            Center(
              child: BoutonRacines(
                texte: 'Enregistrer',
                onPressed: () {
                  widget.personne.visibilite = _choix;
                  Navigator.pop(context);
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}