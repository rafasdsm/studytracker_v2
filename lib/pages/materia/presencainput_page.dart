import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class PresencaInputPage extends StatefulWidget {
  PresencaInputPage({super.key});

  @override
  State<PresencaInputPage> createState() => _PresencaInputPageState();
}

class _PresencaInputPageState extends State<PresencaInputPage> {
  final dias_semana = [1, 2];
  late final data_select = ValueNotifier<DateTime>(return_alloweddatas());
  final type_presenca = ValueNotifier<int>(0);

  DateTime return_alloweddatas() {
    DateTime hoje = DateTime.now();
    while (dias_semana.contains(hoje.weekday) == false) {
      hoje = hoje.subtract(Duration(days: 1));
    }
    return hoje;
  }

  String data_to_string(DateTime data) {
    return "${data.day}/${data.month}/${data.year}";
  }

  @override
  Widget build(BuildContext context) {
    print(return_alloweddatas());
    return Scaffold(
      //backgroundColor: Colors.wh,
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(spacing: 20, children: [datapicker(), selectbtns()]),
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
                      "Presença",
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
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
              currentDate: return_alloweddatas(),
              selectableDayPredicate: (day) {
                return dias_semana.contains(day.weekday);
              },
            );
            if (data != null) {
              data_select.value = data;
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
