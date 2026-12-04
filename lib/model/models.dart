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

  double media() {
    double somanota = 0;
    double somapeso = 0;
    double media = 0;
    if (notas.isNotEmpty) {
      for (Nota nota in notas) {
        List<double> notalist = [];
        int cont = 0;
        if (cont <= 2) {
          notalist.add(nota.nota);
          cont++;
        } else {
          somanota += notalist[0] * notalist[1];
          cont = 0;
        }
      }
      for (Nota nota in notas) {
        somapeso += nota.peso;
      }

      media = (somanota / somapeso).floorToDouble();
    }
    return media;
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

  Nota({
    required this.materia_id,
    required this.id,
    required this.peso,
    required this.nota,
    required this.tipo,
  });
}
