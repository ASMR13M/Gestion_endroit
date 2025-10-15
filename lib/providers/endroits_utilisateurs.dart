import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../modele/endroit.dart';

class EndroitsUtilisateur extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateur() : super(const []);

  void ajoutendroit(Endroit nouveauEndroit) {
    state = [nouveauEndroit, ...state];
  }
}

// Création du provider
final endroitsprovider =
    StateNotifierProvider<EndroitsUtilisateur, List<Endroit>>(
      (ref) => EndroitsUtilisateur(),
    );
