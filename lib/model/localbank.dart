import 'package:studytracker_v2/model/models.dart';

class AppSession {
  // Private static instance
  static AppSession? _instance;

  // Private named constructor
  AppSession._();
  List<Materia> materias = [];

  void insert_materia(Materia materia) {
    materia.id = materias.length+1;
    materias.add(materia);
    print("Materia Adicionada: ${materia.nome}");
  }

  // Factory constructor that ensures only one instance
  factory AppSession() {
    _instance ??= AppSession._();
    return _instance!;
  }
}
