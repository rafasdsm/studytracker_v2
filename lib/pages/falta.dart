import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'dart:math';

class FaltaInputPage extends StatefulWidget {
  FaltaInputPage({super.key});

  @override
  State<FaltaInputPage> createState() => _FaltaInputPageState();
}

class _FaltaInputPageState extends State<FaltaInputPage> {
  List<int> dias_semana = [6, 7, 4];
  ValueNotifier<int> tipo_falta = ValueNotifier<int>(0);

  DateTime return_weekday() {
    DateTime dia_atual = DateTime.now();
    DateTime data_modificada = dia_atual;
    for (int i = 0; i < 7; i++) {
      if (dias_semana.contains(data_modificada.weekday)) {
        return data_modificada;
      }
      data_modificada = data_modificada.subtract(Duration(days: 1));
    }
    return data_modificada;
  }

  @override
  Widget build(BuildContext context) {
    DateTime datapermitidas = return_weekday();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text(
                    "Data da falta",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  // mudar o calendário para que ele
                  dataselector(datapermitidas),
                  SizedBox(height: 20),
                  tipofaltacontainer(),

                  SizedBox(height: 20),

                  // colocar funcionalidade para adicionar falta
                  savebtn(),
                  SizedBox(height: 20),
                  // adicionar a funcionalidade de saber quantas faltas inda tem
                  alertcard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Center savebtn() {
    return Center(
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.deepPurpleAccent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: Text(
              'Registrar falta',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Center alertcard() {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            spacing: 5,
            children: [
              Text(
                "Após adicionar essa falta",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "10",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  Text("/12 faltas"),
                ],
              ),
              SizedBox(
                height: 5,
                child: LinearProgressIndicator(
                  borderRadius: BorderRadius.circular(20),
                  value: 0.8,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ValueListenableBuilder tipofaltacontainer() {
    return ValueListenableBuilder(
      valueListenable: tipo_falta,
      builder: (context, value, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 20,
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  tipo_falta.value = tipo_falta.value == 1 ? 0 : 1;
                  print(tipo_falta.value);
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: BoxBorder.all(
                    color: tipo_falta.value == 0
                        ? Colors.deepPurpleAccent
                        : Colors.black,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Sem justificativa",
                    style: TextStyle(
                      fontSize: 15,
                      color: tipo_falta.value == 0
                          ? Colors.deepPurpleAccent
                          : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  tipo_falta.value = tipo_falta.value == 0 ? 1 : 0;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: BoxBorder.all(
                    color: tipo_falta.value == 1
                        ? Colors.deepPurpleAccent
                        : Colors.black,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Falta justificada",
                    style: TextStyle(
                      fontSize: 15,
                      color: tipo_falta.value == 1
                          ? Colors.deepPurpleAccent
                          : Colors.black,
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

  GestureDetector dataselector(DateTime _datapermitida) {
    return GestureDetector(
      onTap: () async {
        await showDatePicker(
          context: context,
          firstDate: DateTime(DateTime.now().year - 6),
          lastDate: DateTime.now(),
          initialEntryMode: DatePickerEntryMode.calendarOnly,
          currentDate: _datapermitida,
          selectableDayPredicate: (day) {
            return dias_semana.contains(day.weekday);
          },
        );
      },
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              Icon(Icons.calendar_month),
              Text(
                "${_datapermitida.day}/${_datapermitida.month}/${_datapermitida.year}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
