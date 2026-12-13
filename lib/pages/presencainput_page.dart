import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/database/localdatabase.dart';
import 'package:studytracker_v2/models/materia.dart';
import 'package:studytracker_v2/models/presenca.dart';

class PresencaInputPage extends StatefulWidget {
  final Materia materia;
  const PresencaInputPage({required this.materia, super.key});

  @override
  State<PresencaInputPage> createState() => _PresencaInputPageState();
}

class _PresencaInputPageState extends State<PresencaInputPage> {
  late final data_select = ValueNotifier<DateTime>(return_alloweddatas());
  final type_presenca = ValueNotifier<int>(0);
  final _session = AppSession();
  bool _saving = false;

  @override
  void dispose() {
    data_select.dispose();
    type_presenca.dispose();
    super.dispose();
  }

  String data_to_string(DateTime data) {
    return "${data.day}/${data.month}/${data.year}";
  }

  void save(context) async {
    if (_saving) return; // evita registro duplicado por toque duplo
    _saving = true;
    Materia _materia = widget.materia;
    PresencaTipo tipo = PresencaTipo.Falta;
    if (type_presenca.value == 0) {
      tipo = PresencaTipo.Falta;
    } else if (type_presenca.value == 1) {
      tipo = PresencaTipo.FaltaJustificada;
    } else if (type_presenca.value == 2) {
      tipo = PresencaTipo.Presenca;
    }
    _session.insert_presenca(
      Presenca(materiaid: _materia.id, tipo: tipo, data: data_select.value),
      _materia,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Presença adicionada com sucesso!"),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
    // esperar um tempo para fazer o pop
    await Future.delayed(Duration(seconds: 1));
    if (!context.mounted) return;
    Navigator.pop(context);
  }

  DateTime return_alloweddatas() {
    // sem dias cadastrados o while abaixo nunca terminaria
    if (widget.materia.diassemana.isEmpty) return DateTime.now();
    DateTime agora = DateTime.now();
    // só a data (sem hora), para comparar registros do mesmo dia
    DateTime hoje = DateTime(agora.year, agora.month, agora.day);
    while (widget.materia.diassemana.contains(hoje.weekday) == false) {
      hoje = DateTime(hoje.year, hoje.month, hoje.day - 1);
    }
    return hoje;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.wh,
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 20,
            children: [
              datapicker(),
              selectbtns(),
              GestureDetector(
                onTap: () => save(context),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.deepPurpleAccent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    child: Text(
                      "Registrar presença",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ValueListenableBuilder<int> selectbtns() {
    return ValueListenableBuilder(
      valueListenable: type_presenca,
      builder: (context, value, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  type_presenca.value = 0;
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: type_presenca.value == 0
                        ? Colors.deepPurpleAccent
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Falta",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: type_presenca.value == 0
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  type_presenca.value = 1;
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: type_presenca.value == 1
                        ? Colors.deepPurpleAccent
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Falta justificada",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: type_presenca.value == 1
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  type_presenca.value = 2;
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: type_presenca.value == 2
                        ? Colors.deepPurpleAccent
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Presenca",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: type_presenca.value == 2
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  ValueListenableBuilder<DateTime> datapicker() {
    return ValueListenableBuilder(
      valueListenable: data_select,
      builder: (context, value, child) {
        return GestureDetector(
          onTap: () async {
            final data = await showDatePicker(
              context: context,
              initialDate: data_select.value,
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
              currentDate: return_alloweddatas(),
              selectableDayPredicate: (day) {
                return widget.materia.diassemana.contains(day.weekday);
              },
            );
            if (data != null) {
              data_select.value = DateTime(data.year, data.month, data.day);
            }
          },
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                    border: BoxBorder.all(color: Colors.black),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(),
                        Text(
                          data_to_string(data_select.value),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(Icons.calendar_month),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
