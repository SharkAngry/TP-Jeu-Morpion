import 'symbole.dart';

class Plateau {
  final List<Symbole?> _cases = List.filled(9, null);

  /// Méthode privée utilitaire pour éviter de répéter la vérification des bornes
  void _verifierIndice(int i) {
    if (i < 0 || i >= 9) {
      throw RangeError.range(i, 0, 8, 'i', 'L\'indice doit être entre 0 et 8.');
    }
  }

  /// Renvoie le symbole présent dans la case i, ou null si elle est vide.
  Symbole? caseA(int i) {
    _verifierIndice(i);
    return _cases[i];
  }

  /// Renvoie true si la case i est vide.
  bool caseLibre(int i) {
    _verifierIndice(i);
    return _cases[i] == null;
  }

  /// Place le symbole s dans la case i.
  void placer(int i, Symbole s) {
    _verifierIndice(i);
    if (!caseLibre(i)) {
      throw StateError('La case $i est déjà occupée.');
    }
    _cases[i] = s;
  }

  /// Renvoie true si les 9 cases sont occupées.
  bool estPlein() {
    return !_cases.contains(null);
  }

  /// Renvoie le symbole gagnant s'il y a un alignement de 3, sinon null.
  Symbole? gagnant() {
    // Les 8 combinaisons gagnantes (3 lignes, 3 colonnes, 2 diagonales)
    const lignesGagnantes = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // Lignes
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // Colonnes
      [0, 4, 8], [2, 4, 6],            // Diagonales
    ];

    for (final ligne in lignesGagnantes) {
      final a = _cases[ligne[0]];
      final b = _cases[ligne[1]];
      final c = _cases[ligne[2]];

      if (a != null && a == b && a == c) {
        return a;
      }
    }
    return null;
  }
}