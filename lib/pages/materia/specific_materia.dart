import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/database/localdatabase.dart';
import 'package:studytracker_v2/models/materia.dart';
import 'package:studytracker_v2/models/notas.dart';
import 'package:studytracker_v2/models/presenca.dart';
import 'package:studytracker_v2/pages/presencainput_page.dart';
import 'package:studytracker_v2/pages/notainput_page.dart';
import 'package:intl/intl.dart';

class SpecificMateriaPage extends StatefulWidget {
  final Materia materia;
  const SpecificMateriaPage({required this.materia, super.key});

  @override
  State<SpecificMateriaPage> createState() => _SpecificMateriaPageState();
}

class _SpecificMateriaPageState extends State<SpecificMateriaPage> {
  ValueNotifier<int> swich_index = ValueNotifier<int>(0);
  final _session = AppSession();

  @override
  Widget build(BuildContext context) {
    final Materia _materia = widget.materia;
    List<Widget> build_notacard() {
      List<Widget> lista = [];

      // mais recentes primeiro
      final ordenadas = List<Nota>.from(_materia.notas)
        ..sort((a, b) => b.data.compareTo(a.data));
      for (Nota nota in ordenadas) {
        lista.add(notacard(nota));
      }

      return lista;
    }

    List<Widget> build_faltacard() {
      List<Widget> lista = [];

      // mais recentes primeiro
      final ordenadas = List<Presenca>.from(_materia.presencas)
        ..sort((a, b) => b.data.compareTo(a.data));
      for (Presenca presenca in ordenadas) {
        if (presenca.tipo == PresencaTipo.Falta ||
            presenca.tipo == PresencaTipo.FaltaJustificada) {
          lista.add(falta_card(presenca));
        }
      }

      return lista;
    }

    return Scaffold(
      appBar: AppBar(),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        NotaInputPage(materia: _materia),
                    transitionDuration: Duration.zero,
                    reverseTransitionDuration: Duration.zero,
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Row(
                    spacing: 10,
                    children: [
                      Icon(Icons.star, color: Colors.yellow),
                      Text(
                        "+ Avaliação",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        PresencaInputPage(materia: _materia),
                    transitionDuration: Duration.zero,
                    reverseTransitionDuration: Duration.zero,
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Row(
                    spacing: 10,
                    children: [
                      Icon(Icons.calendar_month),
                      Text(
                        "+ Presenca",
                        style: TextStyle(
                          fontSize: 15,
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
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: ValueListenableBuilder(
            valueListenable: _session,
            builder: (context, value, child) {
              return Column(
                spacing: 20,
                children: [
                  Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [mediacard(_materia), faltacard(_materia)],
                  ),

                  Expanded(
                    child: ValueListenableBuilder(
                      valueListenable: swich_index,
                      builder: (context, value, child) {
                        // dá para adicionar a lista que vai ser renderizada aqui
                        // fazer com que coloque uma sizedbox no final

                        List<Widget> faltas = build_faltacard();
                        List<Widget> notas = build_notacard();

                        List<Widget> selectedList = swich_index.value == 0
                            ? notas
                            : faltas;

                        return Column(
                          children: [
                            filtercontainer(),
                            SizedBox(height: 20),
                            Expanded(
                              child: ListView.separated(
                                itemBuilder: (context, index) {
                                  return selectedList[index];
                                },
                                separatorBuilder: (context, index) {
                                  return SizedBox(height: 10);
                                },
                                itemCount: selectedList.length,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Container falta_card(Presenca _presenca) {
    String data = DateFormat('dd/MM/yyyy').format(_presenca.data);
    String tipo = _presenca.tipo.name;
    Color cor = _presenca.tipo == PresencaTipo.Falta
        ? Colors.red
        : Colors.redAccent.shade200;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey.shade200,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              data,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              tipo,
              style: TextStyle(
                fontSize: 20,
                color: cor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container notacard(Nota nota) {
    String nome = nota.nome;
    String data = DateFormat('dd/MM/yyyy').format(nota.data);
    int peso = nota.peso;
    double notavalor = nota.nota;
    String notatipo = nota.tipo.name;
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$notatipo | $nome",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text("$data | Peso $peso", style: TextStyle(fontSize: 16)),
              ],
            ),
            Text(
              notavalor.toStringAsFixed(1),
              style: TextStyle(
                fontSize: 25,
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container filtercontainer() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          spacing: 20,
          children: [filterbtn("Notas", 0), filterbtn("Faltas", 1)],
        ),
      ),
    );
  }

  Expanded filterbtn(String nome, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          swich_index.value = index;
        },
        child: Container(
          decoration: BoxDecoration(
            color: swich_index.value == index
                ? Colors.white
                : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              nome,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Expanded faltacard(Materia _materia) {
    Color cor = _materia.faltas() <= _materia.limitefalta()
        ? Colors.green
        : Colors.red.shade200;
    String limite_falta = _materia.limitefalta().toString();
    String falta = _materia.faltas().toString();
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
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
                    falta,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: cor,
                    ),
                  ),
                  Text(
                    "/$limite_falta",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Expanded mediacard(Materia _materia) {
    Color cor = _materia.media() >= _materia.media_minima
        ? Colors.green
        : Colors.redAccent.shade200;
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Média",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _materia.media() > 0
                        ? _materia.media().toStringAsFixed(1)
                        : "0",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: cor,
                    ),
                  ),
                  Text(
                    "/10",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
