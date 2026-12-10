import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/models.dart';
import 'package:hive_ce/hive_ce.dart';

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

  void load_databank() {
    final db = Hive.box("StudyTracker");
    final data = db.get("materias", defaultValue: []) as List;
    materias = data.map((m) => Materia.fromMap(Map.from(m))).toList();
  }

  Future<void> save_databank() async {
    final db = Hive.box("StudyTracker");
    await db.put("materias", materias.map((m) => m.toMap()).toList());
  }

  void endmateria(Materia targetmateria) {
    Materia materia = materias[materias.indexOf(targetmateria)];
    double media = materia.media();
    int faltas = materia.faltas();
    int presencas = 0;

    for (Presenca pre in materia.presencas) {
      if (pre.tipo == PresencaTipo.Presenca) {
        presencas++;
      }
    }

    if (media >= materia.mediaminima && faltas <= materia.limite_falta) {
      materia.status = StatusMateria.Aprovado.name;
    } else if (media < materia.mediaminima || faltas >= materia.limite_falta) {
      materia.status = StatusMateria.Reprovado.name;
    }
    save_databank();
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

  void insert_nota(Materia materia, Nota nota) {
    materias[materias.indexOf(materia)].insert_nota(nota);
    save_databank();
    notifyListeners();
  }

  void insert_presenca(PresencaTipo tipo, Presenca presenca, Materia materia) {
    materias[materias.indexOf(materia)].insert_presenca(presenca);
    save_databank();
    notifyListeners();
  }

  void insert_materia(Materia materia) {
    materia.id = materias.length + 1;
    materias.add(materia);
    save_databank();
    notifyListeners();
  }

  void remove_materia(Materia materia) {
    materias.remove(materia);
    save_databank();
    notifyListeners();
  }
}
