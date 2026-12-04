import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/pages/materias_input.dart';

class MateriasPage extends StatefulWidget {
  const MateriasPage({super.key});

  @override
  State<MateriasPage> createState() => _MateriasPageState();
}

class _MateriasPageState extends State<MateriasPage> {
  final AppSession _session = AppSession();

  List<Padding> generate_materia_card() {
    List<Padding> containers = [];
    for (var materia in _session.materias) {
      print('a');
      containers.add(
        materiacontainer(
          materia.nome,
          materia.mediamaxima,
          materia.media(),
          materia.faltas(),
          materia.limite_falta,
          materia.status,
        ),
      );
    }
    return containers;
  }

  @override
  Widget build(BuildContext context) {
    List<Padding> materiacontainerlist = generate_materia_card();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MateriasInput()),
          );
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: materiacontainerlist,
        ),
      ),
    );
  }

  Padding materiacontainer(
    String materianome,
    double notaMaxima,
    double nota,
    int faltas,
    int limitefalta,
    String status,
  ) {
    Map<String, Icon> statusIcon = {
      "cursando": Icon(Icons.check_circle, color: Colors.green),
      "reprovado": Icon(Icons.close_rounded, color: Colors.red),
      "perigo": Icon(Icons.warning_rounded, color: Colors.orange),
    };
    Icon? statusSelected = statusIcon[status.toLowerCase()];
    return Padding(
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
                      Text("${nota}/${notaMaxima}"),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "Faltas",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("${faltas}/${limitefalta}"),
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
    );
  }
}
