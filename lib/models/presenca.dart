import 'package:uuid/uuid.dart';

enum PresencaTipo { Falta, FaltaJustificada, Presenca }

class Presenca {
  final String? id;
  String materiaid;
  PresencaTipo tipo;
  DateTime data;
  Presenca({
    String? id,
    required this.materiaid,
    required this.tipo,
    required this.data,
  }) : id = id ?? Uuid().v4();
}
