import 'interface_console.dart';
import 'joueur.dart';
import 'plateau.dart';
class Partie {
final Plateau plateau;
final List<Joueur> joueurs; // exactement 2
final InterfaceConsole ui;
Partie(this.plateau, this.joueurs, this.ui);
void lancer() => throw UnimplementedError();
}