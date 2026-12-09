import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/model/models.dart';
import 'package:studytracker_v2/pages/falta.dart';
import 'package:studytracker_v2/pages/nota.dart';

class Materiaspecificpage extends StatefulWidget {
  final Materia materia;
  Materiaspecificpage({required this.materia, super.key});

  @override
  State<Materiaspecificpage> createState() => _MateriaspecificpageState();
}

class _MateriaspecificpageState extends State<Materiaspecificpage> {
  ValueNotifier<bool> _notafilter = ValueNotifier<bool>(true);
  AppSession _session = AppSession();
  List<Widget> presenca = [];
  List<Widget> nota = [];

  List<Widget> build_presenca_cards() {
    Materia _materia = widget.materia;
    List<Widget> presenca = [];
    for (Presenca _presenca in _materia.presencas) {
      presenca.add(
        presencacard(
          "${_presenca.data.day}/${_presenca.data.month}/${_presenca.data.year}",
          _presenca.tipo.name,
        ),
      );
      presenca.add(Divider());
    }
    presenca.add(SizedBox(height: 200));
    return presenca;
  }

  List<Widget> build_notas_cards() {
    List<Widget> nota = [];
    Materia _materia = widget.materia;

    for (Nota _nota in _materia.notas) {
      nota.add(
        notacard(
          _nota.nome,
          _nota.nota.ceilToDouble().toStringAsFixed(1),
          "${_nota.data.day}/${_nota.data.month}/${_nota.data.year}",
          _nota.peso.toString(),
          _nota.tipo,
        ),
      );
    }
    nota.add(SizedBox(height: 200));

    return nota;
  }

  @override
  Widget build(BuildContext context) {
    Materia _materia = widget.materia;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      floatingActionButton: SpeedDial(
        child: Icon(Icons.more_horiz),
        children: [
          SpeedDialChild(
            onTap: () {
              _session.endmateria(_materia);
              SnackBar(content: Text("Matéria Concluida"));
              Navigator.pop(context);
            },
            shape: CircleBorder(),
            backgroundColor: Colors.green,
            child: Icon(Icons.check),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: ListenableBuilder(
          listenable: _session,
          builder: (context, child) {
            return Column(
              spacing: 20,
              children: [
                //cards: falta e faltas
                faltamediacard(_materia),

                //input buttons - nota - falta
                faltanotabtns(context, _materia),
                // filtros
                // a fazer:
                // colocar um listview.builder
                ValueListenableBuilder(
                  valueListenable: _notafilter,
                  builder: (context, value, child) {
                    return Column(
                      children: [
                        filtrocontainer(),
                        // substituir por um listview
                        SizedBox(height: 20),
                        ListenableBuilder(
                          listenable: _session,
                          builder: (context, child) {
                            presenca = build_presenca_cards();
                            nota = build_notas_cards();
                            return SizedBox(
                              height: 500,
                              child: SingleChildScrollView(
                                child: Column(
                                  children: _notafilter.value == false
                                      ? presenca
                                      : nota,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Row faltanotabtns(BuildContext context, Materia _materia) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      spacing: 10,
      children: [
        // nota btn
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) {
                  return NotaInputPage(materia: _materia);
                },
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
              ),
            );
          },
          child: Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Icon(Icons.book, color: Colors.white),
                    Text(
                      "Nova nota",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        // falta btn
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) {
                  return FaltaInputPage(materia: _materia);
                },
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
              ),
            );
          },
          child: Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: BoxBorder.all(color: Colors.black, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Icon(Icons.calendar_month, color: Colors.black),
                    Text(
                      'Registrar Falta',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Row faltamediacard(Materia _materia) {
    final ratio = _materia.limite_falta == 0
        ? 0.0
        : (_materia.faltas() / _materia.limite_falta).clamp(0.0, 1.0);
    Color cor_progressbar = Colors.green;

    if (ratio < 0.5) {
      cor_progressbar = Colors.green;
    } else if (ratio < 0.7) {
      cor_progressbar = Colors.yellow.shade700;
    } else {
      cor_progressbar = Colors.red;
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 30,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 20,
                children: [
                  Column(
                    children: [
                      Text(
                        "Média",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _materia.media().ceilToDouble().toStringAsFixed(1),
                            style: TextStyle(
                              color: Colors.deepPurpleAccent,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("/10"),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 20,
                children: [
                  Column(
                    children: [
                      Text(
                        "Faltas",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _materia.faltas().toString(),
                            style: TextStyle(
                              color: Colors.deepPurpleAccent,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("/${_materia.limite_falta}"),
                        ],
                      ),
                      SizedBox(
                        width: 100,
                        child: LinearProgressIndicator(
                          value: ratio,
                          color: cor_progressbar,
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  SizedBox notacard(
    String nome,
    String nota,
    String data,
    String peso,
    String tipo,
  ) {
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${tipo} - ${nome}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                "${data} - Peso ${peso}",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Text(
            nota,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurpleAccent,
            ),
          ),
        ],
      ),
    );
  }

  Padding presencacard(String data, String tipo) {
    Color cor = Colors.green;
    if (tipo == PresencaTipo.Falta.name) {
      cor = Colors.red;
    } else if (tipo == PresencaTipo.Falta_Justificada.name) {
      cor = Colors.grey;
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              data,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
            Text(
              tipo,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: cor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container filtrocontainer() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 20,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    if (_notafilter.value == false) {
                      _notafilter.value = true;
                    }
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: _notafilter.value == false
                        ? Colors.grey.shade200
                        : Colors.deepPurpleAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 20,
                    ),
                    child: Text(
                      "Notas(${widget.materia.notas.length})",
                      style: TextStyle(
                        color: _notafilter.value == false
                            ? Colors.black
                            : Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    if (_notafilter.value == true) {
                      _notafilter.value = false;
                    }
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: _notafilter.value == true
                        ? Colors.grey.shade200
                        : Colors.deepPurpleAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 20,
                    ),
                    child: Text(
                      "Presenças(${widget.materia.presencas.length})",
                      style: TextStyle(
                        color: _notafilter.value == true
                            ? Colors.black
                            : Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
