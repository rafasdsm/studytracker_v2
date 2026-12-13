import 'package:uuid/uuid.dart';

enum NotaTipo {
  Prova,
  Trabalho,
  Seminario
}

class Nota {
  final String? id;
  String materia_id;
  String nome;
  double nota;
  int peso;
  DateTime data;
  NotaTipo tipo;
  
  Nota({
  String? id,
  required this.materia_id,
  required this.nome,
  required this.nota,
  required this.peso,
  required this.data,
  required this.tipo,
}) : id = id ?? Uuid().v4();
}
