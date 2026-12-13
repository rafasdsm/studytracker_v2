import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/components/bottomnavbar.dart';
import 'package:studytracker_v2/database/localdatabase.dart';
import 'package:studytracker_v2/models/materia.dart';
import 'package:studytracker_v2/pages/materia/materiainput_page.dart';
import 'package:studytracker_v2/pages/materia/specific_materia.dart';

/*
To do:

materiacard()
-> No progress bar, colocar o valor relativo a quantidade de dias que a pessoa tem que ir e não faltas
-> Linkar as materias com os cards

Filtros
-> Fazer com que o sistema pesquise tanto por texto quanto pelos botões
-> cursando = true -> lista todos os cursnado
-> if cursando = true && text = "rafael" -> lista todos os cursando com rafael tanto como professor quanto matéria

*/

class MateriaPage extends StatefulWidget {
  const MateriaPage({super.key});

  @override
  State<MateriaPage> createState() => _MateriaPageState();
}

class _MateriaPageState extends State<MateriaPage> {
  final _session = AppSession();
  final filtro = ValueNotifier<Map<String, bool>>({
    "todos": true,
    "cursando": false,
    "concluido": false,
  });
  final busca = ValueNotifier<String>("");

  @override
  void dispose() {
    filtro.dispose();
    busca.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    void toggle_filtrobtn(String target) {
      filtro.value = {
        "todos": target == "todos",
        "cursando": target == "cursando",
        "concluido": target == "concluido",
      };
    }

    List<Container> build_cardlist() {
      List<Container> _cardlist = [];
      final texto = busca.value.trim().toLowerCase();
      for (Materia materia in _session.materias) {
        // pesquisa por nome da matéria ou do professor, combinada com o filtro
        if (texto.isNotEmpty &&
            !materia.nome.toLowerCase().contains(texto) &&
            !materia.professor.toLowerCase().contains(texto)) {
          continue;
        }
        if (filtro.value["todos"]!) {
          _cardlist.add(materiacard(materia));
        } else if (filtro.value["cursando"]! &&
            materia.status == StatusMateria.Cursando) {
          _cardlist.add(materiacard(materia));
        } else if (filtro.value["concluido"]! &&
            (materia.status == StatusMateria.Aprovado ||
                materia.status == StatusMateria.Reprovado)) {
          _cardlist.add(materiacard(materia));
        }
      }

      return _cardlist;
    }

    return Scaffold(
      bottomNavigationBar: BottomNavBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  MateriaInputPage(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 10),
          child: ValueListenableBuilder(
            valueListenable: _session,
            builder: (context, value, child) {
              return Column(
                spacing: 15,
                children: [
                  // para pesquisar
                  TextField(
                    onChanged: (texto) => busca.value = texto,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: "Pesquisar matéria por nome ou professor",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  // filtros
                  ValueListenableBuilder(
                    valueListenable: filtro,
                    builder: (context, value, child) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        spacing: 10,
                        children: [
                          GestureDetector(
                            onTap: () => toggle_filtrobtn("todos"),
                            child: Container(
                              decoration: BoxDecoration(
                                color: value["todos"]!
                                    ? Colors.deepPurpleAccent
                                    : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                child: Text(
                                  'Todos',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: value["todos"]!
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => toggle_filtrobtn("cursando"),
                            child: Container(
                              decoration: BoxDecoration(
                                color: value["cursando"]!
                                    ? Colors.deepPurpleAccent
                                    : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                child: Text(
                                  'Cursando',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: value["cursando"]!
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => toggle_filtrobtn("concluido"),
                            child: Container(
                              decoration: BoxDecoration(
                                color: value["concluido"]!
                                    ? Colors.deepPurpleAccent
                                    : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                child: Text(
                                  'Concluido',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: value["concluido"]!
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  // list de cards de matéiras
                  ListenableBuilder(
                    listenable: Listenable.merge([filtro, busca]),
                    builder: (context, child) {
                      List<Container> Cardlist = build_cardlist();
                      return Expanded(
                        child: ListView.separated(
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 20),
                          itemCount: Cardlist.length,
                          itemBuilder: (context, index) {
                            // se for o último item da lista adicionar um sizedbox
                            return Cardlist.length - 1 == index
                                ? Column(
                                    children: [
                                      Cardlist[index],
                                      SizedBox(height: 50),
                                    ],
                                  )
                                : Cardlist[index];
                          },
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Container materiacard(Materia _materia) {
    String nome = _materia.nome;
    String professor = _materia.professor;
    int cargatotal = _materia.cargatotal;
    double media = _materia.media();
    int falta = _materia.faltas();
    int limitefalta = _materia.limitefalta();
    double porcentage_presenca_atual = _materia.percentual_presenca_atual();
    double mediaminima = _materia.media_minima;
    Color media_color = media >= mediaminima ? Colors.green : Colors.red;
    Color falta_color = falta <= limitefalta ? Colors.green : Colors.red;
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  nome,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            SpecificMateriaPage(materia: _materia),
                        transitionDuration: Duration.zero,
                        reverseTransitionDuration: Duration.zero,
                      ),
                    );
                  },
                  icon: Icon(Icons.arrow_right_rounded, color: Colors.black),
                ),
              ],
            ),
            Text(
              "Professor(a) $professor | $cargatotal",
              style: TextStyle(fontSize: 15),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text(
                      "Média",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          media > 0 ? media.toStringAsFixed(1) : "0",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: media_color,
                          ),
                        ),
                        Text("/10"),
                      ],
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "Faltas",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          falta.toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: falta_color,
                          ),
                        ),
                        Text("/$limitefalta"),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 10,
              child: LinearProgressIndicator(
                value: porcentage_presenca_atual,
                color: Colors.deepPurpleAccent,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
