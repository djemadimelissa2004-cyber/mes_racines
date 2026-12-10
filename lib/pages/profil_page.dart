import 'package:flutter/material.dart';
import 'package:mes_racines/models/personne.dart';
import 'package:mes_racines/pages/visibilite_page.dart';
import 'package:mes_racines/services/famille_service.dart';
import 'package:mes_racines/theme/couleurs.dart';
import 'package:mes_racines/widgets/barre_navigation.dart';
import 'package:mes_racines/widgets/bouton_racines.dart';

class ProfilPage extends StatefulWidget {
  final Personne personne;

  const ProfilPage({super.key, required this.personne});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  @override
  Widget build(BuildContext context) {
    final personne = widget.personne;
    return Scaffold(
      backgroundColor: Couleurs.creme,
      appBar: AppBar(
        backgroundColor: Couleurs.creme,
        foregroundColor: Couleurs.brunFonce,
        elevation: 0,
        title: const Text('Mon arbre'),
        actions: [
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: _ouvrirMenu),
        ],
      ),
      bottomNavigationBar: const BarreNavigation(ongletActif: 'Arbre'),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              width: 100,
              height: 100,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFE2EEE6),
                shape: BoxShape.circle,
                border: Border.all(color: Couleurs.vertOlive, width: 2),
              ),
              child: Text(personne.initiale, style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
            Text(
              personne.nomComplet,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Couleurs.brunFonce),
            ),
            const SizedBox(height: 6),
            Text(
              '${personne.lien} · né(e) en ${personne.anneeNaissance} à ${personne.pays}',
              style: const TextStyle(fontSize: 16, color: Couleurs.brunFonce),
            ),
            const SizedBox(height: 20),
            Text(
              '${personne.histoires.length} histoires · ${FamilleService.recettes.where((r) => r.auteur == personne.prenom).length} recettes',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Couleurs.vertOlive),
            ),
            const SizedBox(height: 30),
            const Text(
              'Ses histoires :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: personne.histoires.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.play_arrow, color: Couleurs.vertOlive),
                    title: Text(personne.histoires[index]),
                  );
                },
              ),
            ),
            BoutonRacines(texte: 'Raconter une histoire', onPressed: _raconterHistoire),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _raconterHistoire() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Raconter une histoire'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: "Titre de l'histoire"),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
            TextButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  setState(() {
                    widget.personne.histoires.add(controller.text.trim());
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    );
  }

  void _ouvrirMenu() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.personne.prenom, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ListTile(title: const Text('✏️ Modifier les informations'), onTap: () {}),
              ListTile(title: const Text('🔒 Qui peut voir ce profil ?'), onTap: _ouvrirVisibilite),
              ListTile(title: const Text('📤 Partager avec un proche'), onTap: () {}),
              ListTile(title: const Text("🗑️ Supprimer de l'arbre"), onTap: _supprimer),
              const SizedBox(height: 10),
              Center(
                child: BoutonRacines(texte: 'Annuler', onPressed: () => Navigator.pop(context)),
              ),
            ],
          ),
        );
      },
    );
  }

  void _ouvrirVisibilite() async {
    Navigator.pop(context);
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => VisibilitePage(personne: widget.personne)),
    );
    setState(() {});
  }

  void _supprimer() {
    Navigator.pop(context);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Supprimer de l'arbre ?"),
          content: Text("${widget.personne.prenom} sera retiré(e) de l'arbre."),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
            TextButton(
              onPressed: () {
                FamilleService.supprimerPersonne(widget.personne.id);
                Navigator.pop(context);
                Navigator.pop(this.context);
              },
              child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}