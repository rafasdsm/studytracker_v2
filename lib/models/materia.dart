import 'package:studytracker_v2/models/notas.dart';
import 'package:studytracker_v2/models/presenca.dart';
import 'package:uuid/uuid.dart';

class Materia {
  late final id = Uuid().v4();
  String nome;
  String professor;
  late List<Nota> notas;
  late List<Presenca> presencas;

  double media([List<double> notas = const [], List<int> pesos = const []]) {
    double Numnotas = 0;
    int Numpesos = 0;
    int cont = 0;
    if (notas.isEmpty && pesos.isEmpty) {
      for (double nota in notas) {
        Numnotas += nota * pesos[cont];
        Numpesos += pesos[cont];
        cont++;
      }
      if (Numpesos == 0) {
        return 0;
      }
      return Numnotas / Numpesos;
    }

    for (Nota nota in this.notas) {
      Numnotas += nota.nota * nota.peso;
      Numpesos += nota.peso;
      cont++;
    }
    if (Numpesos == 0) {
      return 0;
    }
    return Numnotas / Numpesos;
  }

  int faltas([bool contar_justificadas = false]) {
    int cont = 0;
    for (Presenca presenca in presencas) {
      if (presenca.tipo == PresencaTipo.Falta ||
          presenca.tipo == PresencaTipo.FaltaJustificada &&
              contar_justificadas == true) {
        cont++;
      }
    }
    return cont;
  }

  

  Materia({required this.nome, required this.professor}) {
    notas = [];
    presencas = [];
  }
}
