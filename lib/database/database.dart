import 'package:hive_ce/hive_ce.dart';
import 'package:studytracker_v2/models/materia.dart';

class HiveDataBase {
  static const _boxName = "StudyTracker";

  Box get _box => Hive.box(_boxName);

  Future<void> store(List<Materia> materias) async {
    await _box.put("materias", materias);
  }

  List<Materia> getmaterias() {
    final data = _box.get("materias");
    if (data == null) return [];
    return (data as List).cast<Materia>();
  }
}