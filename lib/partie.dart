import 'interface_console.dart';
import 'joueur.dart';
import 'plateau.dart';

class Partie {
  final Plateau plateau;
  final List<Joueur> joueurs;
  final InterfaceConsole ui;

  Partie(this.plateau, this.joueurs, this.ui);

  void lancer() {
    int joueurActuel = 0;

    while (true) {
      ui.afficher(plateau);

      Joueur joueur = joueurs[joueurActuel];

      int coup = joueur.choisirCoup(plateau);

      plateau.placer(coup, joueur.symbole);

      // Vérifier d'abord s'il y a un gagnant
      final vainqueur = plateau.gagnant();

      if (vainqueur != null) {
        ui.afficher(plateau);
        ui.annoncer(
          '${joueur.nom} a gagné avec ${vainqueur.name.toUpperCase()} !',
        );
        break;
      }

      // Vérifier ensuite si le plateau est plein
      if (plateau.estPlein()) {
        ui.afficher(plateau);
        ui.annoncer('Match nul !');
        break;
      }

      // Passer au joueur suivant
      joueurActuel = 1 - joueurActuel;
    }
  }
}
