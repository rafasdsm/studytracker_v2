import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/localbank.dart';

import 'package:studytracker_v2/model/models.dart';

class FaltaInputPage extends StatefulWidget {
  final Materia materia;
  const FaltaInputPage({required this.materia, super.key});

  @override
  State<FaltaInputPage> createState() => _FaltaInputPageState();
}

class _FaltaInputPageState extends State<FaltaInputPage> {
  final AppSession _session = AppSession();
  ValueNotifier<int> tipo_falta = ValueNotifier<int>(0);
  ValueNotifier<bool> cansave = ValueNotifier<bool>(false);
  ValueNotifier<bool> error = ValueNotifier<bool>(false);
  ValueNotifier<DateTime> dataselecioanda = ValueNotifier<DateTime>(
    DateTime.now(),
  );

  DateTime return_weekday() {
    List<int> diasSemana = widget.materia.diasaula;
    DateTime diaAtual = DateTime.now();
    DateTime dataModificada = diaAtual;
    for (int i = 0; i < 7; i++) {
      if (diasSemana.contains(dataModificada.weekday)) {
        return dataModificada;
      }
      dataModificada = dataModificada.subtract(Duration(days: 1));
    }
    return dataModificada;
  }

  bool checkcansave() {
    for (Presenca datas in widget.materia.presencas) {
      if (datas.data.day == dataselecioanda.value.day &&
          datas.data.month == dataselecioanda.value.month &&
          datas.data.year == dataselecioanda.value.year) {
        error.value = true;
        return false;
      }
    }
    error.value = false;
    return true;
  }

  @override
  Widget build(BuildContext context) {
    DateTime datapermitidas = return_weekday();
    Materia materia = widget.materia;
    List<int> diasSemana = materia.diasaula;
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

                  ValueListenableBuilder(
                    valueListenable: error,
                    builder: (context, value, child) {
                      return Visibility(
                        visible: error.value,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Text(
                              "Data já foi registrada como falta!",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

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
          if (checkcansave() == true) {
            _session.insert_presenca(
              tipo_falta.value == 0
                  ? PresencaTipo.Falta
                  : PresencaTipo.Falta_Justificada,
              Presenca(
                materia_id: widget.materia.id,
                data: dataselecioanda.value,
                tipo: tipo_falta.value == 0
                    ? PresencaTipo.Falta
                    : PresencaTipo.Falta_Justificada,
              ),
              widget.materia,
            );
            Navigator.pop(context);
          }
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
    int faltas = widget.materia.faltas();
    int limite = widget.materia.limite_falta;
    Materia materia = widget.materia;
    final ratio = materia.limite_falta == 0
        ? 0.0
        : (materia.faltas() / materia.limite_falta).clamp(0.0, 1.0);

    Color corProgressbar;
    if (ratio < 0.5) {
      corProgressbar = Colors.green;
    } else if (ratio < 0.7) {
      corProgressbar = Colors.yellow.shade700;
    } else {
      corProgressbar = Colors.red;
    }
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
                    tipo_falta.value == 0 ? "${faltas + 1}" : "$faltas",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: corProgressbar,
                    ),
                  ),
                  Text("/$limite faltas"),
                ],
              ),
              SizedBox(
                height: 5,
                child: LinearProgressIndicator(
                  borderRadius: BorderRadius.circular(20),
                  value: ratio,
                  color: corProgressbar,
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

  GestureDetector dataselector(DateTime datapermitida) {
    return GestureDetector(
      onTap: () async {
        List<int> diasSemana = widget.materia.diasaula;
        DateTime? data;
        data = await showDatePicker(
          context: context,
          firstDate: DateTime(DateTime.now().year - 6),
          lastDate: DateTime.now(),
          initialEntryMode: DatePickerEntryMode.calendarOnly,
          currentDate: datapermitida,
          selectableDayPredicate: (day) {
            return diasSemana.contains(day.weekday);
          },
        );
        if (data != null) {
          setState(() {
            dataselecioanda.value = data!;
          });
        }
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
                "${dataselecioanda.value.day}/${dataselecioanda.value.month}/${dataselecioanda.value.year}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
