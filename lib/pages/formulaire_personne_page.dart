import 'package:flutter/material.dart';
import 'package:mes_racines/models/personne.dart';
import 'package:mes_racines/theme/couleurs.dart';
import 'package:mes_racines/widgets/bouton_racines.dart';
import 'package:mes_racines/services/famille_service.dart';

class FormulairePersonnePage extends StatefulWidget {
  final Personne? personne;

  const FormulairePersonnePage({super.key, this.personne});

  @override
  State<FormulairePersonnePage> createState() => _FormulairePersonnePageState();
}

class _FormulairePersonnePageState extends State<FormulairePersonnePage> {
  final _formKey = GlobalKey<FormState>();
  final _prenomController = TextEditingController();
  final _nomController = TextEditingController();
  final _anneeController = TextEditingController();
  final _paysController = TextEditingController();
  String _lien = 'Parent';

  static const List<String> liens = [
    'Grand-mère', 'Grand-père', 'Parent', 'Sœur et maman', 'Oncle', 'Tante',
    'Frère/Sœur', 'Cousin', 'Cousine', 'Neveu', 'Enfant', 'Moi',
  ];

  @override
  void dispose() {
    _prenomController.dispose();
    _nomController.dispose();
    _anneeController.dispose();
    _paysController.dispose();
    super.dispose();
  }

  void _enregistrer() {
    if (!_formKey.currentState!.validate()) return;
    final nouvelle = Personne(
      id: FamilleService.nouvelId(),
      prenom: _prenomController.text.trim(),
      nom: _nomController.text.trim(),
      lien: _lien,
      anneeNaissance: int.parse(_anneeController.text.trim()),
      pays: _paysController.text.trim(),
    );
    FamilleService.ajouterPersonne(nouvelle);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${nouvelle.prenom} a été ajouté(e) à l'arbre")),
    );
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  Widget _champ(TextEditingController controller, String label, {bool nombre = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: nombre ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (valeur) {
          if (valeur == null || valeur.trim().isEmpty) return 'Champ obligatoire';
          if (nombre && int.tryParse(valeur) == null) return 'Entrez une année valide';
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Couleurs.creme,
      appBar: AppBar(
        backgroundColor: Couleurs.creme,
        foregroundColor: Couleurs.brunFonce,
        elevation: 0,
        title: Text(widget.personne == null ? 'Ajouter une personne' : 'Modifier les informations'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _champ(_prenomController, 'Prénom'),
            _champ(_nomController, 'Nom'),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DropdownButtonFormField<String>(
                initialValue: _lien,
                decoration: InputDecoration(
                  labelText: 'Lien',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                items: liens.map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(),
                onChanged: (valeur) => setState(() => _lien = valeur!),
              ),
            ),
            _champ(_anneeController, 'Né(e) en', nombre: true),
            _champ(_paysController, 'Lieu'),
            const SizedBox(height: 20),
            Center(child: BoutonRacines(texte: 'Enregistrer', onPressed: _enregistrer)),
          ],
        ),
      ),
    );
  }
}