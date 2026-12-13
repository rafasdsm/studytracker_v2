import 'package:hive_ce/hive_ce.dart';
import 'package:studytracker_v2/models/materia.dart';
import 'package:studytracker_v2/models/notas.dart';
import 'package:studytracker_v2/models/presenca.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<Materia>(),
  AdapterSpec<Nota>(),
  AdapterSpec<Presenca>(),
  AdapterSpec<StatusMateria>(),
  AdapterSpec<NotaTipo>(),
  AdapterSpec<PresencaTipo>(),
])
class HiveAdapters {}