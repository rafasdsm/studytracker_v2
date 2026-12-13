import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/database/localdatabase.dart';
import 'package:studytracker_v2/models/materia.dart';
import 'package:studytracker_v2/models/notas.dart';

class NotaInputPage extends StatefulWidget {
  final Materia materia;
  const NotaInputPage({required this.materia, super.key});

  @override
  State<NotaInputPage> createState() => _NotaInputPageState();
}

class _NotaInputPageState extends State<NotaInputPage> {
  final _nota = TextEditingController();
  final _nomenota = TextEditingController();
  final _peso = TextEditingController();
  DateTime hoje = DateTime.now();
  final _cansave = ValueNotifier<bool>(false);
  final avaliacaotipo = ValueNotifier<int>(0);
  final _session = AppSession();

  void check_cansave() {
    if (_nomenota.text.isEmpty || _nota.text.isEmpty || _peso.text.isEmpty) {
      _cansave.value = false;
    } else {
      _cansave.value = true;
    }
  }

  void save_nota(context) async {
    Materia materia = widget.materia;
    NotaTipo tipo;
    if (avaliacaotipo == 0) {
      tipo = NotaTipo.Prova;
    } else if (avaliacaotipo == 1) {
      tipo = NotaTipo.Trabalho;
    } else {
      tipo = NotaTipo.Seminario;
    }
    _session.insert_nota(
      Nota(
        materia_id: materia.id,
        nome: _nomenota.text,
        nota: double.parse(_nota.text),
        peso: int.parse(_peso.text),
        data: DateFormat('dd/MM/yyyy').parse(_datanota.value),
        tipo: tipo,
      ),
      materia,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Nota adicionada com sucesso!"),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
    // esperar um tempo para fazer o pop
    await Future.delayed(Duration(seconds: 1));
    Navigator.pop(context);
  }

  String date_tostring(DateTime data) {
    return "${data.day}/${data.month}/${data.year}";
  }

  late final ValueNotifier<String> _datanota = ValueNotifier<String>(
    date_tostring(hoje),
  );

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _datanota.dispose();
    _nomenota.dispose();
    _peso.dispose();
    _nota.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ValueListenableBuilder(
        valueListenable: _cansave,
        builder: (context, value, child) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                spacing: 20,
                children: [
                  SizedBox(height: 10),
                  TextField(
                    onChanged: (value) => check_cansave(),
                    controller: _nomenota,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      labelText: "Nome da avaliação",
                    ),
                  ),
                  valornotaepeso(),
                  datapicker(),
                  ValueListenableBuilder(
                    valueListenable: avaliacaotipo,
                    builder: (context, int value, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        spacing: 20,
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => avaliacaotipo.value = 0,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: value == 0
                                      ? Colors.deepPurpleAccent
                                      : Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                alignment: Alignment.center,
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Text(
                                    "Prova",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: value == 0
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
                              onTap: () => avaliacaotipo.value = 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: value == 1
                                      ? Colors.deepPurpleAccent
                                      : Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                alignment: Alignment.center,
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Text(
                                    "Trabalho",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: value == 1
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
                              onTap: () => avaliacaotipo.value = 2,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: value == 2
                                      ? Colors.deepPurpleAccent
                                      : Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                alignment: Alignment.center,
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Text(
                                    "Seminário",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: value == 2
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
                  ),
                  savebtn(context),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  ValueListenableBuilder<bool> savebtn(context) {
    return ValueListenableBuilder(
      valueListenable: _cansave,
      builder: (context, value, child) {
        return GestureDetector(
          onTap: () => _cansave.value == true ? save_nota(context) : null,
          child: Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: value == true ? Colors.deepPurple : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  "Salvar",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: value == true ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  ValueListenableBuilder<String> datapicker() {
    return ValueListenableBuilder(
      valueListenable: _datanota,
      builder: (context, value, child) {
        return Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  final data = await showDatePicker(
                    context: context,
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                    initialEntryMode: DatePickerEntryMode.calendarOnly,
                  );

                  if (data != null) {
                    _datanota.value = date_tostring(data);
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: BoxBorder.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(),
                        Text(
                          value,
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
            ),
          ],
        );
      },
    );
  }

  Row valornotaepeso() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 15,
      children: [
        Expanded(
          child: TextField(
            onChanged: (value) => check_cansave(),
            controller: _nota,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              labelText: "Nota (0 a 10)",
            ),
          ),
        ),
        Expanded(
          child: TextField(
            onChanged: (value) => check_cansave(),
            controller: _peso,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              hintText: "Peso",
            ),
          ),
        ),
      ],
    );
  }
}
