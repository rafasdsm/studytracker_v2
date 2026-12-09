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
        child: Padding(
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
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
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
                  List<Materia> materiasfiltradas = [];

                  for (Materia materia in _session.materias) {
                    if (selected_index.value == "todas") {
                      materiasfiltradas.add(materia);
                    } else if (selected_index.value == "cursando" &&
                        materia.status == "Cursando") {
                      materiasfiltradas.add(materia);
                    } else if (selected_index.value == "concluidas" &&
                        materia.status == "Aprovado") {
                      materiasfiltradas.add(materia);
                    }
                  }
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
        ),
      ),
    );
  }

  GestureDetector materiacard(Materia materia) {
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
                    value: (materia.faltas() / materia.limite_falta).clamp(
                      0.0,
                      1.0,
                    ),
                    color: Colors.green,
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
