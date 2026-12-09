import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/components/bottomnav.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/model/models.dart';
import 'package:studytracker_v2/pages/materias/materiaHomepage.dart';
import 'package:studytracker_v2/pages/materias/materiaspecificpage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AppSession _session = AppSession();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: navbar(context, _session),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 5, right: 5),
          child: homeui(_session),
        ),
      ),
    );
  }

  Column homeui(AppSession session) {
    int faltasgerais = 0;
    double mediageral = 0;
    for (Materia materia in session.materias) {
      faltasgerais += materia.faltas() - materia.limite_falta;
      mediageral += materia.media();
    }
    mediageral = mediageral / session.materias.length;
    return Column(
      children: [
        SizedBox(height: 20),
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Média Geral",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            mediageral.toStringAsFixed(1) != "NaN"
                                ? mediageral.toStringAsFixed(1)
                                : "0",
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.deepPurpleAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            mediageral.toStringAsFixed(1) != "NaN" ? "/10" : "",
                            style: TextStyle(fontSize: 18),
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
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Falta Gerais",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            (faltasgerais * -1) >= 100
                                ? "+99"
                                : (faltasgerais * -1).toString(),
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.deepPurpleAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("livres", style: TextStyle(fontSize: 18)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Disciplinas",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        session.materias.length.toString(),
                        style: TextStyle(
                          fontSize: 30,
                          color: Colors.deepPurpleAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Padding(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Visão por matéria",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
              ),
              GestureDetector(
                onTap: () {
                  session.pageindex = 1;
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) {
                        return MateriaHomePage();
                      },
                      transitionDuration: Duration.zero,
                      reverseTransitionDuration: Duration.zero,
                    ),
                  );
                },
                child: Text(
                  "Ver todas >",
                  style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Visibility(
          visible: session.materias.isNotEmpty ? true : false,
          child: SizedBox(
            height: 500,
            child: ListView.builder(
              itemCount: session.materias.length,
              itemBuilder: (context, index) {
                return materiacard(session.materias[index]);
              },
            ),
          ),
        ),
      ],
    );
  }

  GestureDetector materiacard(Materia materia) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              return Materiaspecificpage(materia: materia);
            },
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
          ),
        );
      },
      child: SizedBox(
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: Column(
            spacing: 10,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    materia.nome,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    materia.media().ceilToDouble().toString(),
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Faltas: ${materia.faltas()}/${materia.limite_falta}",
                    style: TextStyle(fontSize: 16),
                  ),
                  Text(
                    "${materia.limite_falta == 0 ? 0.0 : (materia.faltas() / materia.limite_falta).clamp(0.0, 1.0).toStringAsFixed(1)}%",
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              SizedBox(
                child: LinearProgressIndicator(
                  value: materia.limite_falta == 0
                      ? 0.0
                      : (materia.faltas() / materia.limite_falta).clamp(
                          0.0,
                          1.0,
                        ),
                  color: Colors.green,
                ),
              ),
              Divider(),
            ],
          ),
        ),
      ),
    );
  }
}
