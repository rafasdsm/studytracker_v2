Map<String, double> NotaTipo = {"Trabalho": 2, "Prova": 1};

enum PresencaTipo { Falta, Falta_Justificada, Presenca }

enum StatusIcon { Aprovado, Reprovado, PerigoNota, PerigoFalta, Cursando }

enum StatusMateria { Aprovado, Cursando, Perigo, Reprovado }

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
  late double percentual_falta;
  String status = StatusMateria.Cursando.name;
  List<int> diasaula;

  int diasDeAula() {
    if (cargadiaria <= 0) return 0;
    return (cargatotal / cargadiaria).ceil();
  }

  Map<String, bool> diasaula_tomap() {
    Map<String, bool> result = {
      "Segunda": false,
      "Terça": false,
      "Quarta": false,
      "Quinta": false,
      "Sexta": false,
      "Sábado": false,
      "Domingo": false,
    };
    for (int dia in diasaula) {
      if (dia == 1) {
        result["Segunda"] = true;
      }
      if (dia == 2) {
        result["Terça"] = true;
      }
      if (dia == 3) {
        result["Quarta"] = true;
      }
      if (dia == 4) {
        result["Quinta"] = true;
      }
      if (dia == 5) {
        result["Sexta"] = true;
      }
      if (dia == 6) {
        result["Sábado"] = true;
      }
      if (dia == 7) {
        result["Domingo"] = true;
      }
    }

    return result;
  }

  void update_status() {
    if (notas.length >= 2 && presencas.isNotEmpty) {
      if (media().ceilToDouble() >= mediaminima && faltas() <= limite_falta) {
        status = StatusIcon.Aprovado.name;
      } else if (media().ceilToDouble() < mediaminima &&
          faltas() > limite_falta) {
        status = StatusIcon.Reprovado.name;
      }
    } else {
      status = StatusIcon.Cursando.name;
    }
  }

  double media() {
    if (notas.isEmpty || notas.length <= 1) return 0;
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

  void insert_nota(Nota nota) {
    notas.add(nota);
  }

  void insert_presenca(Presenca presenca) {
    presencas.add(presenca);
  }

  Materia({
    this.id = 0,
    required this.cargadiaria,
    required this.cargatotal,
    required this.mediaminima,
    required this.nome,
    required this.professor,
    required this.diasaula,
    this.percentual_falta = 0.25,
  }) {
    notas = [];
    presencas = [];
    limite_falta = (cargatotal * percentual_falta) ~/ cargadiaria;
  }
}

class Presenca {
  int? id;
  int materia_id;
  DateTime data;
  PresencaTipo tipo;
  Presenca({
    this.id,
    required this.materia_id,
    required this.data,
    required this.tipo,
  });
}

class Nota {
  int? id;
  int materia_id;
  String nome;
  int peso;
  double nota;
  String tipo;
  DateTime data;

  Nota({
    this.id,
    required this.nome,
    required this.materia_id,
    required this.peso,
    required this.nota,
    required this.tipo,
    required this.data,
  });
}
