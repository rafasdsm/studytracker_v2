import 'package:uuid/uuid.dart';

enum NotaTipo {
  Prova,
  Trabalho,
  Seminario
}

class Nota {
  late final id = Uuid().v4();
  String materia_id;
  String nome;
  double nota;
  int peso;
  DateTime data;
  NotaTipo tipo;
  
  Nota({
    required this.materia_id,
    required this.nome,
    required this.nota,
    required this.peso,
    required this.data,
    required this.tipo,
  });
}
