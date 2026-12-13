import 'package:studytracker_v2/models/notas.dart';
import 'package:studytracker_v2/models/presenca.dart';
import 'package:uuid/uuid.dart';

enum StatusMateria { Cursando, Aprovado, Reprovado }

class Materia {
  final String id;
  String nome;
  String professor;
  List<Nota> notas;
  List<Presenca> presencas;
  List<int> diassemana;
  int cargatotal;
  int cargadiaria;
  double percentual_falta;
  double media_minima;
  StatusMateria status = StatusMateria.Cursando;

  // Quantidade total de aulas previstas na matéria.
  int _total_dias() {
    if (cargadiaria <= 0) return 0;
    return (cargatotal / cargadiaria).ceil();
  }

  // Quantidade de dias que o aluno precisa comparecer (total de aulas
  // menos o limite de faltas permitido). Antes era igual ao total de aulas,
  // o que tornava impossível atingir 100% tendo qualquer falta.
  int get presenca_obrigatoria {
    int obrigatoria = _total_dias() - limitefalta();
    return obrigatoria < 0 ? 0 : obrigatoria;
  }

  void update_status() {
    // Estourou o limite de faltas: reprovado por falta, não adianta esperar.
    if (faltas() > limitefalta()) {
      status = StatusMateria.Reprovado;
      return;
    }

    // Todas as aulas já foram registradas (presença ou falta): matéria encerrada.
    if (_total_dias() > 0 && presencas.length >= _total_dias()) {
      status = media() >= media_minima
          ? StatusMateria.Aprovado
          : StatusMateria.Reprovado;
      return;
    }

    status = StatusMateria.Cursando;
  }

  double media([List<double> notas = const [], List<int> pesos = const []]) {
    double Numnotas = 0;
    int Numpesos = 0;
    int cont = 0;
    if (notas.isNotEmpty && pesos.isNotEmpty) {
      for (double nota in notas) {
        if (cont >= pesos.length) break;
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
          (presenca.tipo == PresencaTipo.FaltaJustificada &&
              contarJustificadas)) {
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
    // 1e-9 evita erro de ponto flutuante (ex.: 100 * 0.29 = 28.999999999999996)
    return ((_total_dias() * percentual_falta) + 1e-9).floor();
  }

  double calcularPercentual(int quantidade, int total) {
    if (total <= 0) return 0;

    return (quantidade / total) * 100;
  }

  double percentual_falta_atual() {
    return (calcularPercentual(faltas(), limitefalta()) / 100);
  }

  // Retorna um valor entre 0.0 e 1.0 (usado direto no LinearProgressIndicator).
  // Antes retornava 0-100, então a barra ficava sempre cheia.
  double percentual_presenca_atual() {
    if (presenca_obrigatoria <= 0) return 1.0;
    double percentual = dias_idos() / presenca_obrigatoria;
    return percentual > 1 ? 1.0 : percentual;
  }

  void insert_nota(Nota nota) {
    notas.add(nota);
    update_status();
  }

  void insert_presenca(Presenca presenca) {
    // Só pode haver um registro por dia: um novo registro substitui o anterior.
    presencas.removeWhere(
      (p) =>
          p.data.year == presenca.data.year &&
          p.data.month == presenca.data.month &&
          p.data.day == presenca.data.day,
    );
    presencas.add(presenca);
    update_status();
  }

  Materia({
    String? id,
    required this.nome,
    required this.diassemana,
    required this.professor,
    required this.cargadiaria,
    required this.cargatotal,
    required this.media_minima,
    List<Nota>? notas,
    List<Presenca>? presencas,
    double? percentual_falta,
  }) : id = id ?? Uuid().v4(),
       notas = notas ?? [],
       presencas = presencas ?? [],
       percentual_falta = percentual_falta ?? 0;
}
