import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class NotaInputPage extends StatefulWidget {
  NotaInputPage({super.key});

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

  void check_cansave() {
    if (_nomenota.text.isEmpty || _nota.text.isEmpty || _peso.text.isEmpty) {
      _cansave.value = false;
    } else {
      _cansave.value = true;
    }
  }

  void save_nota(context) {
    print(
      "Avaliação: ${_nomenota.text}\nNota: ${_nota.text}\nPeso: ${_peso.text}\nData: ${_datanota.value}\nTipo ${avaliacaotipo.value}",
    );
    Navigator.pop(context);
  }

  String date_tostring(DateTime _data) {
    return "${_data.day}/${_data.month}/${_data.year}";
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
