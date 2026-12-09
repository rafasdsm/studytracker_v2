import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/components/bottomnav.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/model/models.dart';
import 'package:studytracker_v2/pages/materias/materiainput.dart';
import 'package:studytracker_v2/pages/materias/materiaspecificpage.dart';

class MateriaHomePage extends StatefulWidget {
  const MateriaHomePage({super.key});

  @override
  State<MateriaHomePage> createState() => _MateriaHomePageState();
}

class _MateriaHomePageState extends State<MateriaHomePage> {
  final AppSession _session = AppSession();
  Map<String, bool> selectedmap = {
    "todas": true,
    "cursando": false,
    "concluidas": false,
  };

  ValueNotifier<String> selected_index = ValueNotifier<String>("todas");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: navbar(context, _session),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _session,
          builder: (context, child) {
            return Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Column(
                spacing: 20,
                children: [
                  // header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Minhas matérias",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                      // nova materia botão
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder:
                                  (context, animation, secondaryAnimation) {
                                    return Materiainput();
                                  },
                              transitionDuration: Duration.zero,
                              reverseTransitionDuration: Duration.zero,
                            ),
                          );
                        },
                        child: Container(
                          width: 150,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.deepPurpleAccent,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(Icons.add, color: Colors.white),
                              Text(
                                "Nova Matéria",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  // search box
                  /*
              SizedBox(
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: "Procure por nome da matéria ou professor",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),*/
                  // filtros
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      filterbtn("Todas", "todas"),
                      filterbtn("Cursando", "cursando"),
                      filterbtn("Concluidas", "concluidas"),
                    ],
                  ),
                  ValueListenableBuilder(
                    valueListenable: selected_index,
                    builder: (context, value, child) {
                      final filtro = selected_index.value;

                      final materiasfiltradas = _session.materias.where((m) {
                        switch (filtro) {
                          case "cursando":
                            return m.status == StatusMateria.Cursando.name;
                          case "concluidas":
                            return m.status == StatusMateria.Aprovado.name ||
                                m.status == StatusMateria.Reprovado.name;
                          default:
                            return true; // "todas"
                        }
                      }).toList();
                      print(materiasfiltradas);
                      return SizedBox(
                        height: 600,
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            return materiacard(materiasfiltradas[index]);
                          },
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 20),
                          itemCount: materiasfiltradas.length,
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  GestureDetector materiacard(Materia materia) {
    Color statuscolor = Colors.green;
    Icon statusicon = Icon(Icons.check_circle, color: Colors.white);

    if (materia.status == StatusMateria.Reprovado.name) {
      statusicon = Icon(Icons.cancel, color: Colors.white);
      statuscolor = Colors.red;
    } else if (materia.status == StatusMateria.Perigo.name) {
      statusicon = Icon(Icons.warning, color: Colors.yellow);
      statuscolor = Colors.white;
    }

    final ratio = materia.limite_falta == 0
        ? 0.0
        : (materia.faltas() / materia.limite_falta).clamp(0.0, 1.0);

    Color cor_progressbar;
    if (ratio < 0.5) {
      cor_progressbar = Colors.green;
    } else if (ratio < 0.7) {
      cor_progressbar = Colors.yellow.shade700;
    } else {
      cor_progressbar = Colors.red;
    }
    return GestureDetector(
      onTap: () {
        // colocar o contexto da materia especifica
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              // Materiaspecificpage(_materia);
              return Materiaspecificpage(materia: materia);
            },
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        materia.nome,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Professor(a): ${materia.professor}",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.arrow_circle_right_rounded),
                ],
              ),
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: statuscolor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 20,
                    children: [
                      statusicon,
                      Text(
                        materia.status,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Spacer(),
                  Column(
                    children: [
                      Text(
                        "Média",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            materia.media().ceil().toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurpleAccent,
                            ),
                          ),
                          Text(
                            "/10",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(width: 50),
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
                        children: [
                          Text(
                            materia.faltas().toString(),
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.deepPurpleAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "/${materia.limite_falta}",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                ],
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: SizedBox(
                  height: 6,
                  child: LinearProgressIndicator(
                    value: ratio,
                    color: cor_progressbar,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  GestureDetector filterbtn(String text, String index) {
    bool? selected = selectedmap[index];
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedmap[index] = selectedmap[index]! ? false : true;
          selected_index.value = index;
          for (String nomes in selectedmap.keys) {
            if (nomes != index) {
              selectedmap[nomes] = false;
            }
          }
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: selected == false
              ? Colors.grey.shade200
              : Colors.deepPurpleAccent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 15,
            right: 15,
            bottom: 5,
            top: 5,
          ),
          child: Text(
            text,
            style: TextStyle(
              color: selected == false ? Colors.black : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
