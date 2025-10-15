import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';
import '../providers/endroits_utilisateurs.dart';
import '../widgets/image_prise.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  File? _photoSelectionnee;

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  void _enregistreEndroit() {
    final nomSaisi = _nomController.text;

    if (nomSaisi.isEmpty || _photoSelectionnee == null) {
      // Afficher un message d'erreur si le nom ou la photo manque
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez remplir le nom et prendre une photo !'),
        ),
      );
      return;
    }

    final nouveauEndroit = Endroit(nom: nomSaisi, image: _photoSelectionnee!);

    ref.read(endroitsprovider.notifier).ajoutendroit(nouveauEndroit);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajout d\'un nouveau endroit')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(
                labelText: 'Nom de l\'endroit',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ImagePrise(
              onPhotoSelectionnee: (image) {
                _photoSelectionnee = image;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _enregistreEndroit,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un nouveau endroit'),
            ),
          ],
        ),
      ),
    );
  }
}
