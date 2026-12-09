import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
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

  @override
  Widget build(BuildContext context) {
    Materia _materia = widget.materia;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          spacing: 20,
          children: [
            //cards: falta e faltas
            Row(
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
                                    "8.2",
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
                                    "3",
                                    style: TextStyle(
                                      color: Colors.deepPurpleAccent,
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text("/10"),
                                ],
                              ),
                              SizedBox(
                                width: 100,
                                child: LinearProgressIndicator(
                                  value: 0.2,
                                  color: Colors.green,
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
            ),

            //input buttons - nota - falta
            Row(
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
                          return NotaInputPage();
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
                          return FaltaInputPage();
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
            ),
            // filtros
            // a fazer:
            // colocar um listview.builder
            ValueListenableBuilder(
              valueListenable: _notafilter,
              builder: (context, value, child) {
                List<Widget> presenca = [
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                  presencacard("20/10/2026", "Falta"),
                  Divider(),
                ];
                List<Widget> nota = [
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                  notacard("Np1", "8.5", "20/10/2026", "1"),
                  Divider(),
                ];
                presenca.add(SizedBox(height: 200));
                nota.add(SizedBox(height: 200));
                return Column(
                  children: [
                    filtrocontainer(),
                    // substituir por um listview
                    SizedBox(height: 20),
                    SizedBox(
                      height: 500,
                      child: SingleChildScrollView(
                        child: Column(
                          children: _notafilter.value == false
                              ? presenca
                              : nota,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  SizedBox notacard(String nome, String nota, String data, String peso) {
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
                nome,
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
                color: Colors.red,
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
                    _notafilter.value = _notafilter.value ? false : true;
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
                      "Notas(3)",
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
                    _notafilter.value = _notafilter.value ? false : true;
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
                      "Presenças(5)",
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
