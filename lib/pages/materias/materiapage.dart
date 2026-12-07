import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/models.dart';
import 'package:studytracker_v2/pages/materias/nota.dart';

class MateriaPage extends StatefulWidget {
  final Materia selectedmateria;
  const MateriaPage({super.key, required this.selectedmateria});

  @override
  State<MateriaPage> createState() => _MateriaPageState();
}

class _MateriaPageState extends State<MateriaPage> {
  final ValueNotifier<int> selected = ValueNotifier(0);
  final List<Color> _daycolors = [
    Colors.pink,
    Colors.deepPurple,
    Colors.orange,
    Colors.green,
    Colors.blue,
    Colors.brown,
    Colors.black,
  ];

  @override
  Widget build(BuildContext context) {
    Materia materia = widget.selectedmateria;
    return Scaffold(
      floatingActionButton: SpeedDial(
        children: [
          SpeedDialChild(
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      NotaFaltaInputPage(materia: materia),
                  transitionDuration: Duration.zero,
                  reverseTransitionDuration: Duration.zero,
                ),
              );
            },
            child: Icon(Icons.add, color: Colors.white),
            shape: CircleBorder(),
            backgroundColor: Colors.green,
          ),
          SpeedDialChild(
            child: Icon(Icons.remove, color: Colors.white),
            shape: CircleBorder(),
            backgroundColor: Colors.red,
          ),
          SpeedDialChild(
            child: Icon(Icons.check, color: Colors.black),
            shape: CircleBorder(),
            backgroundColor: Colors.yellow,
          ),
        ],
        child: Icon(Icons.more_vert),
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(materia.nome),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            notapresencacards(materia),
            SizedBox(height: 20),
            Text(
              "Dias de aula",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Visibility(
              visible: materia.diasaula.containsValue(true) == true
                  ? true
                  : false,
              child: diascontainer(materia),
            ),
            SizedBox(height: 20),
            selectcontainer(materia),
            ValueListenableBuilder<int>(
              valueListenable: selected,
              builder: (context, value, child) {
                List<Padding> addNotas() {
                  List<Padding> notas = [];
                  for (Nota i in materia.notas) {
                    String data =
                        "${i.data.day}/${i.data.month}/${i.data.year}";
                    notas.add(notalistcard(i.tipo, data, i.peso, i.nota));
                  }
                  return notas;
                }

                List<Padding> addFaltas() {
                  List<Padding> faltas = [];
                  for (Presenca i in materia.presencas) {
                    if (i.tipo == PresencaTipo.Falta ||
                        i.tipo == PresencaTipo.Falta_Justificada) {
                      String data =
                          "${i.data.day}/${i.data.month}/${i.data.year}";
                      faltas.add(faltalistcard(data));
                    }
                  }
                  return faltas;
                }

                return SizedBox(
                  height: 500,
                  child: SingleChildScrollView(
                    child: Column(
                      children: value == 0 ? addNotas() : addFaltas(),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Padding faltalistcard(String data, {bool justificado = false}) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Column(
            children: [
              Text(
                data,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                justificado == false
                    ? "Sem justificativa"
                    : "Falta justificada",
              ),
            ],
          ),
          Text(
            "2 aulas",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Padding notalistcard(String titulo, String data, int peso, double nota) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text("$data - Peso $peso"),
            ],
          ),
          Text(
            nota.toString(),
            style: TextStyle(
              fontSize: 30,
              color: Colors.purple,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Row notapresencacards(Materia materia) {
    return Row(
      children: [
        SizedBox(width: 10),
        notacard(materia),
        SizedBox(width: 10),
        presencacard(materia),
      ],
    );
  }

  SingleChildScrollView diascontainer(Materia materia) {
    int cont = 0;
    List<Container> diaslist = [];
    for (var i in materia.diasaula.keys) {
      if (materia.diasaula[i] == true) {
        diaslist.add(dayscard(i, _daycolors[cont]));
      }
      cont++;
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(spacing: 5, children: diaslist),
    );
  }

  Row registrarcontainer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          child: Container(
            width: 170,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.deepPurpleAccent,
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: Row(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.my_library_books_rounded, color: Colors.white),
                Text(
                  "Nova nota",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          child: Container(
            width: 170,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: BoxBorder.all(color: Colors.black, width: 1),
            ),
            alignment: Alignment.center,
            child: Row(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.calendar_month_rounded, color: Colors.black),
                Text(
                  "Registrar Falta",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Padding selectcontainer(Materia materia) {
    int notas = materia.notas.length;
    int faltas = materia.faltas();
    Color grey = Colors.grey.shade300;
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    selected.value = 0;
                  });
                },
                child: Container(
                  width: 180,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: selected.value == 0 ? Colors.white : grey,
                  ),
                  alignment: Alignment.center,
                  child: Text("Notas($notas)", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(width: 5),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selected.value = 1;
                  });
                },
                child: Container(
                  width: 180,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: selected.value == 1 ? Colors.white : grey,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "Faltas($faltas)",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container dayscard(String day, Color cor) {
    return Container(
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(30),
      ),
      width: 100,
      height: 50,
      alignment: Alignment.center,
      child: Text(day, style: TextStyle(color: Colors.white, fontSize: 15)),
    );
  }

  Container presencacard(Materia materia) {
    double percentual = (materia.faltas() / materia.limite_falta);
    Color status = Colors.green;
    // se o percentual for maior que 50% e menor ou igual a 60%
    // status amarelo
    // se for maior que 60% fica vermelho
    if ((percentual * 100) >= 50 && (percentual * 100) <= 60) {
      status = Colors.yellow;
    } else if ((percentual * 100) > 60) {
      status = Colors.red;
    }
    return Container(
      height: 120,
      width: 170,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.grey.shade200,
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Text(
              "Faltas",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  materia.faltas().toString(),
                  style: TextStyle(
                    fontSize: 30,
                    color: status,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "/${materia.limite_falta}",
                  style: TextStyle(fontSize: 15),
                ),
              ],
            ),
            SizedBox(
              height: 10,
              child: LinearProgressIndicator(
                borderRadius: BorderRadius.circular(30),
                value: percentual,
                color: status,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container notacard(Materia materia) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Média",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${materia.media().ceil()}",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.deepPurpleAccent,
                  ),
                ),
                Text("/${materia.mediamaxima}"),
              ],
            ),
            Text(
              "Média mínima: ${materia.mediaminima}",
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
