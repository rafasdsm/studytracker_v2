import 'package:uuid/uuid.dart';

class Nota {
  late final id = Uuid().v4();
  String materia_id;
  String nome;
  double nota;
  int peso;
  DateTime data;
  
  Nota({
    required this.materia_id,
    required this.nome,
    required this.nota,
    required this.peso,
    required this.data,
  });
}
