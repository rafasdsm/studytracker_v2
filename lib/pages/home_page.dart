import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/components/bottomnavbar.dart';
import 'package:studytracker_v2/database/localdatabase.dart';
import 'package:studytracker_v2/models/materia.dart';
import 'package:studytracker_v2/pages/presencainput_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AppSession _session = AppSession();

  List<Widget> generate_materia_card() {
    List<Widget> lista = [];
    for (Materia materia in _session.materias) {
      lista.add(
        materialistviewcard(
          materia.nome,
          materia.media(),
          materia.faltas(),
          materia.limitefalta(),
          (materia.percentual_falta * 100).round(),
          materia.percentual_presenca_atual(),
        ),
      );
    }
    return lista;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          // Escuta a sessão para atualizar quando matérias/faltas/notas mudarem
          child: ValueListenableBuilder(
            valueListenable: _session,
            builder: (context, value, child) {
              List<Widget> lista = generate_materia_card();
              return Column(
                spacing: 20,
                children: [
                  //presencahojecard(false, context),
                  mateira_geral_cardcontainers(),
                  Expanded(
                    child: ListView.separated(
                      itemCount: lista.length,
                      itemBuilder: (context, index) {
                        return lista[index];
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 20),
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

  Column materialistviewcard(
    String nome,
    double media,
    int falta,
    int limiteFalta,
    int percentual,
    double percentualPresencaAtual,
  ) {
    return Column(
      spacing: 10,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              nome,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              media.toStringAsFixed(1),
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Faltas: $falta de $limiteFalta"),
            Text("$percentual%"),
          ],
        ),
        LinearProgressIndicator(
          value: percentualPresencaAtual,
          color: Colors.green,
        ),
      ],
    );
  }

  Column mateira_geral_cardcontainers() {
    return Column(
      spacing: 10,
      children: [faltamediacardcontainer(), totalmaterias()],
    );
  }

  Container totalmaterias() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Matérias Registradas",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              _session.materias.length.toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
                fontSize: 50,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row faltamediacardcontainer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 20,
      children: [faltasgerais_card(), media_geral_card()],
    );
  }

  Expanded media_geral_card() {
    return Expanded(
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Média Geral",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              _session.media_geral() > 0
                  ? _session.media_geral().toStringAsFixed(1)
                  : "0",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Expanded faltasgerais_card() {
    return Expanded(
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Faltas gerais",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              _session.faltas_geral().toString(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
