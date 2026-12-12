import 'package:uuid/uuid.dart';

enum PresencaTipo { Falta, FaltaJustificada, Presenca }

class Presenca {
  late final id = Uuid().v4();
  String materiaid;
  PresencaTipo tipo;
  DateTime data;
  Presenca({required this.materiaid, required this.tipo, required this.data});
}
