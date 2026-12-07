import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/components/bottomnavigator.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/model/models.dart';
import 'package:studytracker_v2/pages/materias/materiapage.dart';
import 'package:studytracker_v2/pages/materias/materias.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AppSession _session = AppSession();
  ValueNotifier<List<Nota>> eventosproximos = ValueNotifier([]);

  void seek_alert() {
    // não sei se funciona, mas ainda tenho que fazer a tela para adicionar nota/falta
    if (_session.materias.isNotEmpty) {
      for (Materia materia in _session.materias) {
        for (Nota nota in materia.notas) {
          if (nota.data.year == _session.data_atual.year &&
              nota.data.month == _session.data_atual.month) {
            if (nota.data.day > _session.data_atual.day) {
              eventosproximos.value.add(nota);
            }
          }
        }
      }
    }
  }

  double media_geral() {
    double notas = 0;
    for (Materia materia in _session.materias) {
      notas += materia.media();
    }
    return _session.materias.isNotEmpty
        ? notas / _session.materias.length
        : notas = 0;
  }

  String faltas_livres() {
    int faltas = 0;
    int limite = 0;
    int faltalimite = 0;
    String text = "";
    for (Materia materia in _session.materias) {
      faltas += materia.faltas();
      limite += materia.limite_falta;
    }
    faltalimite = limite - faltas;
    if (faltalimite >= 100) {
      text = "+99";
    } else {
      text = faltalimite.toString();
    }
    return text;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ainda falta implementação
              // obs: o texto transbordoa para fora do container no meu celular
              warningcard(),
              SizedBox(height: 20),
              gridmaincontainer(),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 14, right: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Visão por matéria",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        _session.pageindex = 1;
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (
                              context,
                              animation,
                              secondaryAnimation,
                            ) => MateriasPage(),
                            transitionDuration: Duration.zero,
                            reverseTransitionDuration: Duration.zero,
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          Text(
                            "Saiba Mais",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurpleAccent,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          Icon(
                            Icons.arrow_right_alt_outlined,
                            size: 20,
                            color: Colors.deepPurpleAccent,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 500,
                child: ListView.builder(
                  itemCount: _session.materias.length,
                  itemBuilder: (context, index) {
                    List<GestureDetector> materiacards = [];
                    for (Materia materia in _session.materias) {
                      materiacards.add(materiacard(materia));
                    }
                    return Column(children: materiacards);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding gridmaincontainer() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: gridcard(
                  "Média geral",
                  media_geral().ceilToDouble().toString(),
                  "",
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: gridcard(
                  "Faltas gerais",
                  faltas_livres(),
                  "livres",
                  expand: true,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          // Ocupa a largura total automaticamente
          gridcard(
            "Disciplinas",
            _session.materias.length.toString(),
            "",
            custom_width: double.infinity,
          ),
        ],
      ),
    );
  }

  Padding nextevent() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Container(
        height: 80,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.orange.shade100,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Próxima prova: Cálculo",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              "20/12/2026",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }

  GestureDetector materiacard(Materia materia) {
    String materianome = materia.nome;
    double media = materia.media();
    int faltas = materia.faltas();
    int limitefalta = materia.limite_falta;
    double porcentagem = ((faltas / limitefalta) * 100).floorToDouble();
    List<Color> status = [Colors.green, Colors.yellow, Colors.red];
    Color _status = status[0];

    // manter coerência com a pagina de cada matéria
    if (porcentagem >= 50 && porcentagem <= 60) {
      _status = status[1];
    } else if (porcentagem > 60) {
      _status = status[2];
    }

    /*
    antigo modo de definir o status
    posso até manter esse, só que tenho que mudar o "materiapage.dart" também
    if (porcentagem <= 40) {
      _status = status[0];
    } else if (porcentagem <= 60) {
      _status = status[1];
    } else {
      _status = status[2];
    }
    */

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
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  materianome,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  media.ceilToDouble().toString(),
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Faltas: $faltas de $limitefalta"),
                Text("$porcentagem%"),
              ],
            ),
            SizedBox(height: 10),
            LinearProgressIndicator(value: (porcentagem / 100), color: _status),
          ],
        ),
      ),
    );
  }

  Container gridcard(
    String title,
    String uppertext,
    String lowertext, {
    bool expand = false,
    double custom_width = 200,
  }) {
    return Container(
      width: custom_width,
      height: 100,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(fontSize: 15)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: expand == false ? 0 : 5,
            children: [
              Text(
                uppertext,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Text(lowertext),
            ],
          ),
        ],
      ),
    );
  }

  Padding warningcard() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Color.fromARGB(100, 245, 222, 179),
        ),
        alignment: Alignment.center,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 30),
            Icon(Icons.warning, color: Colors.orange),
            SizedBox(width: 20),
            Text("Algoritimos:", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(width: 10),
            Text("8 de 12 faltas usadas (75%)"),
          ],
        ),
      ),
    );
  }
}
