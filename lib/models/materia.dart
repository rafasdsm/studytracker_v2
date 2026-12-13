import 'package:studytracker_v2/models/notas.dart';
import 'package:studytracker_v2/models/presenca.dart';
import 'package:uuid/uuid.dart';

enum StatusMateria { Cursando, Aprovado, Reprovado }

class Materia {
  late final id = Uuid().v4();
  String nome;
  String professor;
  List<Nota> notas;
  List<Presenca> presencas;
  List<int> diassemana;
  int cargatotal;
  int cargadiaria;
  double percentual_falta;
  double media_minima;
  late int presenca_obrigatoria;
  StatusMateria status = StatusMateria.Cursando;

  void update_status() {
    if (dias_idos() >= presenca_obrigatoria) {
      if (media() >= media_minima &&
          dias_idos() >= presenca_obrigatoria &&
          faltas() <= limitefalta()) {
        status = StatusMateria.Aprovado;
      } else {
        status = StatusMateria.Reprovado;
      }
    } else {
      status = StatusMateria.Cursando;
    }
  }

  double media([List<double> notas = const [], List<int> pesos = const []]) {
    double Numnotas = 0;
    int Numpesos = 0;
    int cont = 0;
    if (notas.isNotEmpty && pesos.isNotEmpty) {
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

  int faltas([bool contarJustificadas = false]) {
    int cont = 0;
    for (Presenca presenca in presencas) {
      if (presenca.tipo == PresencaTipo.Falta ||
          presenca.tipo == PresencaTipo.FaltaJustificada &&
              contarJustificadas == true) {
        cont++;
      }
    }
    return cont;
  }

  int dias_idos() {
    int cont = 0;
    for (Presenca presenca in presencas) {
      if (presenca.tipo == PresencaTipo.Presenca) {
        cont++;
      }
    }
    return cont;
  }

  int limitefalta() {
    return (cargatotal * percentual_falta ~/ cargadiaria);
  }

  double calcularPercentual(int quantidade, int total) {
    if (total <= 0) return 0;

    return (quantidade / total) * 100;
  }

  double percentual_falta_atual() {
    return calcularPercentual(faltas(), limitefalta());
  }

  double percentual_presenca_atual() {
    return calcularPercentual(dias_idos(), presenca_obrigatoria);
  }

  void insert_nota(Nota nota) {
    notas.add(nota);
  }

  void insert_presenca(Presenca presenca) {
    presencas.add(presenca);
  }

  Materia({
    required this.nome,
    required this.diassemana,
    required this.professor,
    required this.cargadiaria,
    required this.cargatotal,
    required this.media_minima,
    List<Nota>? notas,
    List<Presenca>? presencas,
    double? percentual_falta,
  }) : notas = notas ?? [],
       presencas = presencas ?? [],
       percentual_falta = percentual_falta ?? 0,
       presenca_obrigatoria = (cargatotal / cargadiaria).ceil();
}
