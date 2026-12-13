import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:studytracker_v2/models/materia.dart';
import 'package:studytracker_v2/models/notas.dart';
import 'package:studytracker_v2/models/presenca.dart';

class AppSession extends ValueNotifier {
  static final AppSession _instance = AppSession._();
  factory AppSession() => _instance;
  AppSession._() : super(null);
  List<Materia> materias = [];


  int faltas_geral() {
    int gerais = 0;
    for (Materia materia in materias) {
      gerais += materia.faltas();
    }
    return gerais;
  }

  double media_geral() {
    double medias = 0;
    for (Materia materia in materias) {
      medias += materia.media();
    }
    return (medias / materias.length);
  }

  void insert_materia(Materia materia) {
    materias.add(materia);
    notifyListeners();
  }

  void insert_presenca(Presenca presenca, Materia materia) {
    materias[materias.indexOf(materia)].presencas.add(presenca);
    notifyListeners();
  }

  void insert_nota(Nota nota, Materia materia) {
    materias[materias.indexOf(materia)].notas.add(nota);
    notifyListeners();
  }
}
