
import 'dart:math';
import 'interface_console.dart';
import 'plateau.dart';
import 'symbole.dart';

abstract class Joueur {
  final String nom;
  final Symbole symbole;
  Joueur(this.nom, this.symbole);
  int choisirCoup(Plateau plateau);
}
class Humain extends Joueur {
  final InterfaceConsole ui;
  Humain(super.nom, super.symbole, this.ui);
  @override
  int choisirCoup(Plateau plateau) {
    int coup;
    do {
      coup = ui.demanderCoup(nom);

      if (plateau.caseLibre(coup) == false) {
        ui.annoncer("Cette case est déjà occupée !");
      }
    } while (plateau.caseLibre(coup) == false);

    return coup;
  }
}
class Ordinateur extends Joueur {
  final Random _alea = Random();
  Ordinateur(super.nom, super.symbole);
  @override
  int choisirCoup(Plateau plateau) {
    List<int> casesLibres = [];

    for (int i = 0; i < 9; i++) {
      if (plateau.caseLibre(i)) {
        casesLibres.add(i);
      }
    }
    if (casesLibres.isEmpty) {
      throw StateError("Aucune case libre !");
    }
    int position = _alea.nextInt(casesLibres.length);
    return casesLibres[position];
  }
}
