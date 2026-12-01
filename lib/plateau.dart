import 'symbole.dart';
class Plateau {
final List<Symbole?> _cases = List.filled(9, null);
Symbole? caseA(int i) => throw UnimplementedError();
bool caseLibre(int i) => _cases[i] == null;
void placer(int i, Symbole s) => throw UnimplementedError();
bool estPlein() => throw UnimplementedError();
Symbole? gagnant() => throw UnimplementedError();
}