Map<String, double> NotaTipo = {"Trabalho": 2, "Prova": 1};

enum PresencaTipo { Falta, Falta_Justificada, Presenca }

enum StatusIcon { Aprovado, Reprovado, PerigoNota, PerigoFalta, Cursando }

class Materia {
  int id;
  String nome;
  String professor;
  int cargadiaria;
  int cargatotal;
  double mediaminima;
  double mediamaxima = 10;
  late List<Nota> notas;
  late List<Presenca> presencas;
  late int limite_falta;
  double percentual_falta = 0.25;
  String status = StatusIcon.Cursando.name;
  Map<String, bool> diasaula;

  double media() {
    if (notas.isEmpty) return 0;
    double somanota = 0;
    double somapeso = 0;
    for (final n in notas) {
      somanota += n.nota * n.peso;
      somapeso += n.peso;
    }
    return somapeso == 0 ? 0 : somanota / somapeso;
  }

  int faltas() {
    int faltas = 0;
    if (presencas.isNotEmpty) {
      for (Presenca presenca in presencas) {
        if (presenca.tipo == PresencaTipo.Falta) {
          faltas++;
        }
      }
    }
    return faltas;
  }

  Materia({
    this.id = 0,
    required this.cargadiaria,
    required this.cargatotal,
    required this.mediaminima,
    required this.nome,
    required this.professor,
    required this.diasaula,
  }) {
    notas = [];
    presencas = [];
    limite_falta = (cargatotal * percentual_falta) ~/ cargadiaria;
  }
}

class Presenca {
  String id;
  String materia_id;
  DateTime data;
  PresencaTipo tipo;
  Presenca({
    required this.id,
    required this.materia_id,
    required this.data,
    required this.tipo,
  });
}

class Nota {
  String id;
  String materia_id;
  int peso;
  double nota;
  String tipo;
  DateTime data;

  Nota({
    required this.materia_id,
    required this.id,
    required this.peso,
    required this.nota,
    required this.tipo,
    required this.data
  });
}
