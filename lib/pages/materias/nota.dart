import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/models.dart';

class NotaFaltaInputPage extends StatefulWidget {
  Materia materia;
  NotaFaltaInputPage({super.key, required this.materia});

  @override
  State<NotaFaltaInputPage> createState() => _NotaFaltaInputPageState();
}

class _NotaFaltaInputPageState extends State<NotaFaltaInputPage> {
  Map<String, bool> selected = {"nota": true, "falta": false};
  // varivael de controle
  // verifica se o usuario está na tela de nota ou de falta
  ValueNotifier<bool> nota = ValueNotifier<bool>(true);

  ValueNotifier<DateTime> datafalta = ValueNotifier<DateTime>(DateTime.now());
  ValueNotifier<String> tipofalta = ValueNotifier<String>(
    "Falta não justificada",
  );

  TextEditingController _notavalor = TextEditingController();
  ValueNotifier<DateTime> dataprova = ValueNotifier<DateTime>(DateTime.now());
  TextEditingController _peso = TextEditingController();
  ValueNotifier<String> tiponota = ValueNotifier<String>("Prova");

  ValueNotifier<bool> cansave = ValueNotifier<bool>(false);

  @override
  void dispose() {
    super.dispose();
    nota.dispose();
    tiponota.dispose();
    datafalta.dispose();
    tipofalta.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Future<void> _selectdate() async {
      DateTime? inp = await showDatePicker(
        context: context,
        firstDate: DateTime(1900),
        lastDate: DateTime.now(),
        initialDate: DateTime.now(),
      );
      if (inp != null) {
        setState(() {
          if (nota.value) {
            dataprova.value = inp;
          } else {
            datafalta.value = inp;
          }
          ;
        });
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: SafeArea(
        child: Column(
          children: [
            selectnotafalta(),
            SizedBox(height: 20),
            ValueListenableBuilder(
              valueListenable: nota,
              builder: (context, value, child) {
                // se estiver selecionado "Nota"
                if (value == true) {
                  return notainput(_selectdate);
                } else {
                  return faltainput(_selectdate);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Column faltainput(Future<void> Function() _selectdate) {
    List<String> options = ["Falta não justificada", "Falta justificada"];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: SizedBox(
            child: GestureDetector(
              onTap: _selectdate,
              child: Container(
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: Colors.grey.shade300),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: 50),
                    Icon(Icons.calendar_month),
                    SizedBox(width: 20),
                    Text(
                      "${datafalta.value.day}/${datafalta.value.month}/${datafalta.value.year}",
                      style: TextStyle(fontSize: 15),
                    ),
                    SizedBox(width: 50),
                  ],
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
        ValueListenableBuilder(
          valueListenable: tipofalta,
          builder: (context, _tipofalta, child) {
            return Padding(
              padding: const EdgeInsets.only(left: 30, right: 30),
              child: DropdownButton(
                isExpanded: true,
                value: _tipofalta,
                items: options.map((e) {
                  return DropdownMenuItem(child: Text(e), value: e);
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    tipofalta.value = value;
                  }
                },
              ),
            );
          },
        ),
        SizedBox(height: 20),
        GestureDetector(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            width: 200,
            height: 50,
            alignment: Alignment.center,
            child: Text(
              "Salvar Falta",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }

  Padding notainput(Future<void> Function() _selectdate) {
    void checksave() {
      if (_notavalor.text.isNotEmpty && _peso.text.isNotEmpty) {
        if (int.parse(_peso.text) > 0) {
          cansave.value = true;
        } else {
          cansave.value = false;
        }
      } else {
        cansave.value = false;
      }
    }

    List<String> options = ["Prova", "Trabalho"];
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Column(
        spacing: 20,
        children: [
          SizedBox(
            child: TextField(
              onChanged: (value) => checksave(),
              decoration: InputDecoration(
                labelText: "Nota",
                border: OutlineInputBorder(),
              ),
              controller: _notavalor,
              keyboardType: TextInputType.number,
            ),
          ),
          SizedBox(
            child: TextField(
              onChanged: (value) => checksave(),
              decoration: InputDecoration(
                labelText: "Peso",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              controller: _peso,
            ),
          ),
          ValueListenableBuilder(
            valueListenable: tiponota,
            builder: (context, _tiponota, child) {
              return Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: DropdownButton(
                  isExpanded: true,
                  value: _tiponota,
                  items: options.map((e) {
                    return DropdownMenuItem(child: Text(e), value: e);
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      tiponota.value = value;
                      checksave();
                    }
                  },
                ),
              );
            },
          ),
          SizedBox(height: 20),
          GestureDetector(
            onTap: _selectdate,
            child: Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Spacer(),
                  Icon(Icons.calendar_month),
                  SizedBox(width: 20),
                  Text(
                    "${dataprova.value.day}/${dataprova.value.month}/${datafalta.value.year}",
                  ),
                  Spacer(),
                ],
              ),
            ),
          ),

          ValueListenableBuilder(
            valueListenable: cansave,
            builder: (context, value, child) {
              return GestureDetector(
                child: Container(
                  decoration: BoxDecoration(
                    color: value ? Colors.green : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  width: 200,
                  height: 50,
                  alignment: Alignment.center,
                  child: Text(
                    "Salvar Nota",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Padding selectnotafalta() {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  selected["nota"] = true;
                  selected["falta"] = false;
                  nota.value = true;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  width: 170,
                  decoration: BoxDecoration(
                    color: selected["nota"] == true
                        ? Colors.white
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "Nota",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  selected["nota"] = false;
                  selected["falta"] = true;
                  nota.value = false;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  width: 170,
                  decoration: BoxDecoration(
                    color: selected["falta"] == true
                        ? Colors.white
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "Falta",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
