import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class NotaInputPage extends StatefulWidget {
  NotaInputPage({super.key});

  @override
  State<NotaInputPage> createState() => _NotaInputPageState();
}

class _NotaInputPageState extends State<NotaInputPage> {
  ValueNotifier<bool> prova = ValueNotifier<bool>(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Matéria: Calculo II"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          spacing: 20,
          children: [
            Text(
              "Tipo de avaliação",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            // tipo de prova btn
            ValueListenableBuilder(
              valueListenable: prova,
              builder: (context, value, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 20,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          prova.value = prova.value ? false : true;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: prova.value
                              ? Colors.deepPurpleAccent
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 20,
                          ),
                          child: Text(
                            "Prova",
                            style: TextStyle(
                              color: prova.value ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          prova.value = prova.value ? false : true;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: prova.value == false
                              ? Colors.deepPurpleAccent
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 20,
                          ),
                          child: Text(
                            "Trabalho",
                            style: TextStyle(
                              color: prova.value == false
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            // nome
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                labelText: "Nome da Prova",
              ),
              keyboardType: TextInputType.text,
            ),
            // nota e peso
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 20,
              children: [
                Expanded(
                  child: SizedBox(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        labelText: "Nota da prova",
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        labelText: "Peso",
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ),
              ],
            ),
            // selecioanar dia da avaliação
            // não vai precisar ser seletivo aos dias de aula
            GestureDetector(
              onTap: () async {
                await showDatePicker(
                  initialDate: DateTime.now(),
                  currentDate: DateTime.now(),
                  context: context,
                  firstDate: DateTime(DateTime.now().year - 6),
                  lastDate: DateTime(DateTime.now().year + 2),
                  helpText: "Dia da avaliação",
                  confirmText: "Ok",
                  cancelText: "Cancelar",
                  initialEntryMode: DatePickerEntryMode.calendarOnly,
                );
              },
              child: Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Icon(Icons.calendar_month),
                        Text("20/10/2026", style: TextStyle(fontSize: 15)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // quanto vai ficar de média com a nota
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  spacing: 10,
                  children: [
                    Icon(
                      Icons.arrow_upward_sharp,
                      size: 50,
                      color: Colors.green,
                    ),
                    Text(
                      "Média com a nota da availiação: 8.8",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                      softWrap: true,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
