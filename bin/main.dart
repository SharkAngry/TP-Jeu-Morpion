import 'package:morpion/interface_console.dart';
import 'package:morpion/joueur.dart';
import 'package:morpion/partie.dart';
import 'package:morpion/plateau.dart';
import 'package:morpion/symbole.dart';

void main() {
  final ui = InterfaceConsole();

  final joueurs = [
    Humain('Joueur 1', Symbole.x, ui),
    Ordinateur('Ordinateur', Symbole.o),
  ];

  Partie(Plateau(), joueurs, ui).lancer();
}
