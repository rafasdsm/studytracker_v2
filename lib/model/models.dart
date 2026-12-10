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

  Map<String, dynamic> toMap() => {
    'id': id,
    'nome': nome,
    'professor': professor,
    'cargadiaria': cargadiaria,
    'cargatotal': cargatotal,
    'mediaminima': mediaminima,
    'mediamaxima': mediamaxima,
    'percentual_falta': percentual_falta,
    'status': status,
    'diasaula': diasaula,
    'notas': notas.map((n) => n.toMap()).toList(),
    'presencas': presencas.map((p) => p.toMap()).toList(),
  };

  factory Materia.fromMap(Map m) {
    final materia = Materia(
      id: m['id'],
      nome: m['nome'],
      professor: m['professor'],
      cargadiaria: m['cargadiaria'],
      cargatotal: m['cargatotal'],
      mediaminima: m['mediaminima'],
      diasaula: List<int>.from(m['diasaula']),
      percentual_falta: m['percentual_falta'],
    );
    materia.mediamaxima = m['mediamaxima'];
    materia.status = m['status'];
    materia.notas = (m['notas'] as List)
        .map((n) => Nota.fromMap(Map.from(n)))
        .toList();
    materia.presencas = (m['presencas'] as List)
        .map((p) => Presenca.fromMap(Map.from(p)))
        .toList();
    return materia;
  }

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

    Map<String, dynamic> toMap() => {
        'id': id,
        'materia_id': materia_id,
        'data': data.toIso8601String(),
        'tipo': tipo.name,
      };

  factory Presenca.fromMap(Map m) => Presenca(
        id: m['id'],
        materia_id: m['materia_id'],
        data: DateTime.parse(m['data']),
        tipo: PresencaTipo.values.byName(m['tipo']),
      );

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

    Map<String, dynamic> toMap() => {
        'id': id,
        'materia_id': materia_id,
        'nome': nome,
        'peso': peso,
        'nota': nota,
        'tipo': tipo,
        'data': data.toIso8601String(),
      };

  factory Nota.fromMap(Map m) => Nota(
        id: m['id'],
        materia_id: m['materia_id'],
        nome: m['nome'],
        peso: m['peso'],
        nota: m['nota'],
        tipo: m['tipo'],
        data: DateTime.parse(m['data']),
      );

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
