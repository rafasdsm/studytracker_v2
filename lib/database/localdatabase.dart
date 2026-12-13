import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:studytracker_v2/database/database.dart';
import 'package:studytracker_v2/models/materia.dart';
import 'package:studytracker_v2/models/notas.dart';
import 'package:studytracker_v2/models/presenca.dart';

class AppSession extends ValueNotifier {
  static final AppSession _instance = AppSession._();
  factory AppSession() => _instance;
  AppSession._() : super(null);
  List<Materia> materias = [];
  final hive = HiveDataBase();

  int faltas_geral() {
    int gerais = 0;
    for (Materia materia in materias) {
      gerais += materia.faltas();
    }
    return gerais;
  }

  // Média apenas das matérias que já têm nota. Antes dividia por todas as
  // matérias (inclusive vazias) e dava NaN quando não havia nenhuma.
  double media_geral() {
    double medias = 0;
    int cont = 0;
    for (Materia materia in materias) {
      if (materia.notas.isEmpty) continue;
      medias += materia.media();
      cont++;
    }
    if (cont == 0) return 0;
    return medias / cont;
  }

  void insert_materia(Materia materia) {
    materias.add(materia);
    hive.store(materias);
    notifyListeners();
  }

  // Passa pelo método da Materia para que o status seja recalculado.
  void insert_presenca(Presenca presenca, Materia materia) {
    materia.insert_presenca(presenca);
    hive.store(materias);

    notifyListeners();
  }

  void insert_nota(Nota nota, Materia materia) {
    materia.insert_nota(nota);
    hive.store(materias);

    notifyListeners();
  }
}
