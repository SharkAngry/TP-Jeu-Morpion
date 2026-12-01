import 'plateau.dart';
import 'dart:io';


class InterfaceConsole {
    void afficher(Plateau P){
        print('');
        for (int ligne = 0; ligne < 3; ligne++){
            final cases = <String>[];
            for (int colonne = 0; colonne < 3; colonne++){
                cases.add(_textCase(p, ligne * 3 + colonne));
        }
        print(' ${cases.join(' | ')} ');
        if (ligne < 2 ) print('---------------');
    }
    print('');
    }



String _textCase(Plateau P, int i){
    final s = p.caseA(i);
    if (s == null) return '${i + 1}';
    return s.name.toUpperCase();
}

 int demanderCoup(String nom) {
    while (true) {
      stdout.write('$nom, choisis une case (1-9) : ');
      final saisie = stdin.readLineSync() ?? '';
      final numero = int.tryParse(saisie.trim());
      if (numero != null && numero >= 1 && numero <= 9) {
        return numero - 1; // le joueur tape 1-9, le plateau utilise 0-8
      }
      print('Saisie invalide : tape un chiffre de 1 à 9.');
    }
  }

  void annoncer(String msg) {
    print(msg);
  }
}
