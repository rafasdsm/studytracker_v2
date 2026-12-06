import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/components/bottomnavigator.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/model/models.dart';
import 'package:studytracker_v2/pages/materias/materiapage.dart';
import 'package:studytracker_v2/pages/materias/materias_input.dart';

class MateriasPage extends StatefulWidget {
  const MateriasPage({super.key});

  @override
  State<MateriasPage> createState() => _MateriasPageState();
}

class _MateriasPageState extends State<MateriasPage> {
  final AppSession _session = AppSession();

  List<GestureDetector> generate_materia_card() {
    List<GestureDetector> containers = [];
    for (Materia materia in _session.materias) {
      containers.add(materiacontainer(materia));
    }
    return containers;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MateriasInput()),
          );
        },
        child: Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: _session,
        builder: (context, child) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                spacing: 20,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: generate_materia_card(),
              ),
            ),
          );
        },
      ),
    );
  }

  GestureDetector materiacontainer(Materia materia) {
    String materianome = materia.nome;
    double notaMaxima = materia.mediamaxima;
    double nota = materia.media();
    int faltas = materia.faltas();
    int limitefalta = materia.limite_falta;
    String status = materia.status;
    if (status == "PerigoFalta") {
      status = "Perigo Falta";
    } else if (status == "PerigoNota") {
      status = "Perigo Nota";
    }
    Map<String, Icon> statusIcon = {
      "cursando": Icon(Icons.check_circle, color: Colors.green),
      "aprovado": Icon(Icons.check_circle, color: Colors.green),
      "reprovado": Icon(Icons.close_rounded, color: Colors.red),
      "perigo": Icon(Icons.warning_rounded, color: Colors.orange),
    };
    Icon? statusSelected =
        statusIcon[status.contains("Perigo") ? "perigo" : status.toLowerCase()];
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                MateriaPage(selectedmateria: materia),
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 30, right: 30),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              spacing: 20,
              children: [
                Text(
                  materianome,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 50,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                          "Notas",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("${nota.ceil()}/$notaMaxima"),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          "Faltas",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("$faltas/$limitefalta"),
                      ],
                    ),
                  ],
                ),
                Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [?statusSelected, Text(status)],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
