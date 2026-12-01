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
int choisirCoup(Plateau plateau) => throw UnimplementedError();
}
class Ordinateur extends Joueur {
final Random _alea = Random();
Ordinateur(super.nom, super.symbole);
@override
int choisirCoup(Plateau plateau) => throw UnimplementedError();
}