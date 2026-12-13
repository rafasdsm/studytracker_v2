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

  // aceita vírgula como separador decimal (teclado pt-BR)
  double? _toDouble(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.'));

  void check_cansave() {
    final nota = _toDouble(_nota.text);
    final peso = int.tryParse(_peso.text.trim());
    _cansave.value =
        _nomenota.text.trim().isNotEmpty &&
        nota != null &&
        nota >= 0 &&
        nota <= 10 &&
        peso != null &&
        peso > 0;
  }

  void save_nota(context) async {
    Materia materia = widget.materia;
    NotaTipo tipo;
    // antes comparava o ValueNotifier com int (sempre falso): tudo virava Seminário
    if (avaliacaotipo.value == 0) {
      tipo = NotaTipo.Prova;
    } else if (avaliacaotipo.value == 1) {
      tipo = NotaTipo.Trabalho;
    } else {
      tipo = NotaTipo.Seminario;
    }
    // desabilita o botão para um segundo toque não duplicar a nota
    _cansave.value = false;
    _session.insert_nota(
      Nota(
        materia_id: materia.id,
        nome: _nomenota.text.trim(),
        nota: _toDouble(_nota.text)!,
        peso: int.parse(_peso.text.trim()),
        data: hoje,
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
    if (!context.mounted) return;
    Navigator.pop(context);
  }

  String date_tostring(DateTime data) {
    return DateFormat('dd/MM/yyyy').format(data);
  }

  late final ValueNotifier<String> _datanota = ValueNotifier<String>(
    date_tostring(hoje),
  );

  @override
  void dispose() {
    _datanota.dispose();
    _nomenota.dispose();
    _peso.dispose();
    _nota.dispose();
    _cansave.dispose();
    avaliacaotipo.dispose();
    super.dispose();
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
          child: Container(
            width: double.infinity,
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
                    initialDate: hoje,
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                    initialEntryMode: DatePickerEntryMode.calendarOnly,
                  );

                  if (data != null) {
                    hoje = data;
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
