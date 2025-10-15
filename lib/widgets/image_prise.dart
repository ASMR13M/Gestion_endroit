import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({super.key, required this.onPhotoSelectionnee});

  final void Function(File image) onPhotoSelectionnee;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;

  void _prendrePhoto() async {
    final imagePicker = ImagePicker();
    final photoPrise = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (photoPrise == null) {
      return;
    }

    setState(() {
      _photoSelectionnee = File(photoPrise.path);
    });

    widget.onPhotoSelectionnee(_photoSelectionnee!);
  }

  @override
  Widget build(BuildContext context) {
    Widget contenu = TextButton.icon(
      onPressed: _prendrePhoto,
      icon: const Icon(Icons.camera),
      label: const Text('Prendre photo'),
    );

    if (_photoSelectionnee != null) {
      contenu = GestureDetector(
        onTap: _prendrePhoto,
        child: Image.file(
          _photoSelectionnee!,
          fit: BoxFit.cover,
          width: double.infinity,
          height: 200,
        ),
      );
    }

    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Colors.grey),
      ),
      alignment: Alignment.center,
      child: contenu,
    );
  }
}
