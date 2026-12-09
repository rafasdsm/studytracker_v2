import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/models.dart';

class AppSession extends ChangeNotifier {
  static AppSession? _instance;
  AppSession._();

  factory AppSession() {
    _instance ??= AppSession._();
    return _instance!;
  }

  List<Materia> materias = [];
  int pageindex = 0;
  DateTime data_atual = DateTime.now();
  List<String> alertas = [];

  void change_pageindex(int index) {
    if (pageindex != index) {
      pageindex = index;
      notifyListeners();
    }
  }

  void endmateria(Materia targetmateria) {
    Materia _materia = materias[materias.indexOf(targetmateria)];
    double media = _materia.media();
    int faltas = _materia.faltas();
    int presencas = 0;

    for (Presenca pre in _materia.presencas) {
      if (pre.tipo == PresencaTipo.Presenca) {
        presencas++;
      }
    }

    if (media >= _materia.mediaminima && faltas <= _materia.limite_falta) {
      _materia.status = StatusMateria.Aprovado.name;
    } else if (media < _materia.mediaminima ||
        faltas >= _materia.limite_falta) {
      _materia.status = StatusMateria.Reprovado.name;
    }
    if (presencas <= _materia.diasDeAula()) {
      _materia.status = StatusMateria.Reprovado.name;
    }
    notifyListeners();
  }

  void seek_alerts() {
    for (Materia materia in materias) {
      if (materia.media() < materia.mediaminima && materia.notas.length >= 2) {
        alertas.add("${materia.nome}: Risco de reprovar por nota");
      } else if (materia.faltas() >= materia.limite_falta - 2) {
        alertas.add("${materia.nome}: Risco de reprovar por falta");
      }
    }
    notifyListeners();
  }

  void update_materia(Materia materia) {
    try {
      materias[materias.indexOf(materia)] = materia;
    } catch (e) {
      print(e);
    }
  }

  void insert_nota(Materia materia, Nota nota) {
    materias[materias.indexOf(materia)].insert_nota(nota);
    notifyListeners();
  }

  void insert_presenca(PresencaTipo tipo, Presenca presenca, Materia materia) {
    materias[materias.indexOf(materia)].insert_presenca(presenca);
    notifyListeners();
  }

  void insert_materia(Materia materia) {
    materia.id = materias.length + 1;
    materias.add(materia);
    notifyListeners();
  }
}
