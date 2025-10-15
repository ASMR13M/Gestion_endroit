import 'package:flutter/material.dart';
import '../modele/endroit.dart';
import '../vue/endroits_detail.dart';

class EndroitsList extends StatelessWidget {
  const EndroitsList({super.key, required this.endroits});

  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context) {
    // Si la liste est vide
    if (endroits.isEmpty) {
      return const Center(
        child: Text(
          'Pas d\'endroits favoris pour le moment',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    // Si la liste contient des endroits
    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        return ListTile(
          leading: CircleAvatar(
            radius: 26,
            backgroundImage: FileImage(endroit.image),
          ),
          title: Text(endroit.nom),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => EndroitDetail(endroit: endroit),
              ),
            );
          },
        );
      },
    );
  }
}
