import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class NotaInputPage extends StatefulWidget {
  NotaInputPage({super.key});

  @override
  State<NotaInputPage> createState() => _NotaInputPageState();
}

class _NotaInputPageState extends State<NotaInputPage> {
  ValueNotifier<bool> prova = ValueNotifier<bool>(true);
  TextEditingController nome_prova = TextEditingController();
  TextEditingController nota_prova = TextEditingController();
  TextEditingController peso_prova = TextEditingController();
  ValueNotifier<String> tipo_nota = ValueNotifier<String>("prova");
  ValueNotifier<DateTime> dataselecionada = ValueNotifier(DateTime.now());
  ValueNotifier<bool> cansave = ValueNotifier<bool>(false);

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nome_prova.dispose();
    nota_prova.dispose();
    peso_prova.dispose();
  }

  void check_cansave() {
    setState(() {
      if (nome_prova.text.isNotEmpty &&
          nota_prova.text.isNotEmpty &&
          peso_prova.text.isNotEmpty) {
        cansave.value = true;
        print(
          "Avaliação: ${nome_prova.text}\nNota: ${nota_prova.text}\nPeso: ${peso_prova.text}\nTipo: ${tipo_nota.value}",
        );
      } else {
        cansave.value = false;
      }
    });
  }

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
                          tipo_nota.value = "prova";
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
                          tipo_nota.value = "trabalho";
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
              onChanged: (value) => check_cansave(),
              controller: nome_prova,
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
                      onChanged: (value) => check_cansave(),
                      controller: nota_prova,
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
                      onChanged: (value) => check_cansave(),
                      controller: peso_prova,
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
            datainput(context),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: cansave.value
                      ? Colors.deepPurpleAccent
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 30,
                  ),
                  child: Text(
                    "Salvar",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: cansave.value ? Colors.white : Colors.black,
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
                        fontSize: 14,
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

  ValueListenableBuilder datainput(BuildContext context) {
    ValueNotifier<bool> selected = ValueNotifier<bool>(false);
    DateTime? data;
    return ValueListenableBuilder(
      valueListenable: selected,
      builder: (context, value, child) {
        return GestureDetector(
          onTap: () async {
            data = await showDatePicker(
              initialDate: DateTime.now(),
              currentDate: DateTime.now(),
              context: context,
              firstDate: DateTime(DateTime.now().year - 6),
              lastDate: DateTime.now(),
              helpText: "Dia da avaliação",
              confirmText: "Ok",
              cancelText: "Cancelar",
              initialEntryMode: DatePickerEntryMode.calendarOnly,
            );
            if (data != null) {
              selected.value = true;
              dataselecionada.value = data!;
            }
          },
          child: Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: selected.value == false
                    ? Colors.grey.shade200
                    : Colors.deepPurpleAccent,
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
                    Icon(
                      Icons.calendar_month,
                      color: selected.value == false
                          ? Colors.black
                          : Colors.white,
                    ),
                    Text(
                      selected.value == false
                          ? "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}"
                          : "${data!.day}/${data!.month}/${data!.year}",
                      style: TextStyle(
                        fontSize: 15,
                        color: selected.value == false
                            ? Colors.black
                            : Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
