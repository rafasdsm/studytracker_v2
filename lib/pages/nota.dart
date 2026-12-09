import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/model/models.dart';

class NotaInputPage extends StatefulWidget {
  final Materia materia;
  const NotaInputPage({required this.materia, super.key});

  @override
  State<NotaInputPage> createState() => _NotaInputPageState();
}

class _NotaInputPageState extends State<NotaInputPage> {
  ValueNotifier<bool> prova = ValueNotifier<bool>(true);
  TextEditingController nome_prova = TextEditingController();
  TextEditingController nota_prova = TextEditingController();
  TextEditingController peso_prova = TextEditingController();
  ValueNotifier<String> tipo_nota = ValueNotifier<String>("Prova");
  ValueNotifier<DateTime> dataselecionada = ValueNotifier(DateTime.now());
  ValueNotifier<bool> cansave = ValueNotifier<bool>(false);
  ValueNotifier<bool> data_selected = ValueNotifier<bool>(false);
  ValueNotifier<bool> showwarning = ValueNotifier<bool>(false);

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
      if (nota_prova.text.isNotEmpty && peso_prova.text.isNotEmpty) {
        double nota = double.tryParse(nota_prova.text) ?? 0;
        int peso = int.tryParse(peso_prova.text) ?? 0;
        if (peso > 0 && nota > 0) {
          showwarning.value = true;
        } else {
          showwarning.value = false;
        }
      } else {
        showwarning.value = false;
      }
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
      print(showwarning.value);
    });
  }

  double mediacomnota(double novanota, int novopeso) {
    double somanota = 0;
    double somapeso = 0;
    List<Nota> notas = widget.materia.notas;
    for (final n in notas) {
      somanota += n.nota * n.peso;
      somapeso += n.peso;
    }
    somanota += novanota * novopeso;
    somapeso += novopeso;

    return somanota / somapeso;
  }

  final AppSession _session = AppSession();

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
            tipoprovabtns(),
            // nome
            nomeprovatextfield(),
            // nota e peso
            notapesoprovatextfield(),
            // selecioanar dia da avaliação
            // não vai precisar ser seletivo aos dias de aula
            datainput(context),
            savebtn(context),
            // quanto vai ficar de média com a nota
            warningcontainer(),
          ],
        ),
      ),
    );
  }

  ValueListenableBuilder warningcontainer() {
    double novanota = double.tryParse(nota_prova.text) ?? 0;
    int novopeso = int.tryParse(peso_prova.text) ?? 0;
    double novamedia = mediacomnota(novanota, novopeso).ceilToDouble();
    Icon arrow = novamedia < widget.materia.media()
        ? Icon(Icons.arrow_downward_sharp, size: 50, color: Colors.red)
        : Icon(Icons.arrow_upward_sharp, size: 50, color: Colors.green);
    return ValueListenableBuilder(
      valueListenable: showwarning,
      builder: (context, value, child) {
        return Visibility(
          visible: showwarning.value,
          child: Container(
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
                  arrow,
                  Text(
                    "Média com a nota da availiação: $novamedia",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  GestureDetector savebtn(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (cansave.value) {
          double valorNota = double.tryParse(nota_prova.text) ?? 0;
          String _nome_prova = nome_prova.text;
          String tiponota = tipo_nota.value;
          int peso = int.tryParse(peso_prova.text) ?? 0;
          DateTime data = dataselecionada.value;
          Nota nota = Nota(
            nome: _nome_prova,
            materia_id: widget.materia.id,
            peso: peso,
            nota: valorNota,
            tipo: tiponota,
            data: data,
          );
          _session.insert_nota(widget.materia, nota);
          print(nota);
          Navigator.pop(context);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: cansave.value ? Colors.deepPurpleAccent : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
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
    );
  }

  Row notapesoprovatextfield() {
    return Row(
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
    );
  }

  TextField nomeprovatextfield() {
    return TextField(
      onChanged: (value) => check_cansave(),
      controller: nome_prova,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        labelText: "Nome da Prova",
      ),
      keyboardType: TextInputType.text,
    );
  }

  ValueListenableBuilder<bool> tipoprovabtns() {
    return ValueListenableBuilder(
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
                  tipo_nota.value = "Prova";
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
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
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
                  tipo_nota.value = "Trabalho";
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
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                  child: Text(
                    "Trabalho",
                    style: TextStyle(
                      color: prova.value == false ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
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

  ValueListenableBuilder datainput(BuildContext context) {
    DateTime? data;
    return ValueListenableBuilder(
      valueListenable: data_selected,
      builder: (context, value, child) {
        return Expanded(
          child: GestureDetector(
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

              setState(() {
                data_selected.value = true;
                dataselecionada.value = data!;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                color: data_selected.value == false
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
                      color: data_selected.value == false
                          ? Colors.black
                          : Colors.white,
                    ),
                    Text(
                      data_selected.value == false
                          ? "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}"
                          : "${dataselecionada.value.day}/${dataselecionada.value.month}/${dataselecionada.value.year}",
                      style: TextStyle(
                        fontSize: 15,
                        color: data_selected.value == false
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
