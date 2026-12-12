import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:studytracker_v2/components/bottomnavbar.dart';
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
  MateriaPage({super.key});

  @override
  State<MateriaPage> createState() => _MateriaPageState();
}

class _MateriaPageState extends State<MateriaPage> {
  @override
  Widget build(BuildContext context) {
    double screenheight = MediaQuery.sizeOf(context).height;
    List<Container> materia_card = [
      materiacard(),
      materiacard(),
      materiacard(),
      materiacard(),
      materiacard(),
    ];

    return Scaffold(
      bottomNavigationBar: BottomNavBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 10),
          child: Column(
            spacing: 15,
            children: [
              // para pesquisar
              TextField(
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  hintText: "Pesquisar matéria por nome ou professor",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              // filtros
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                spacing: 10,
                children: [
                  ElevatedButton(onPressed: null, child: Text("Todos")),
                  ElevatedButton(onPressed: null, child: Text("Cursando")),
                  ElevatedButton(onPressed: null, child: Text("Concluido")),
                ],
              ),

              // list de cards de matéiras
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(height: 20),
                  itemCount: materia_card.length,
                  itemBuilder: (context, index) {
                    // se for o último item da lista adicionar um sizedbox
                    return materia_card.length - 1 == index
                        ? Column(
                            children: [
                              materia_card[index],
                              SizedBox(height: 50),
                            ],
                          )
                        : materia_card[index];
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container materiacard() {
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
                  "Cálculo II",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SpecificMateriaPage(),
                      ),
                    );
                  },
                  icon: Icon(Icons.arrow_right_rounded, color: Colors.black),
                ),
              ],
            ),
            Text("Professor Marcos | 60H", style: TextStyle(fontSize: 15)),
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
                          "9.5",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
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
                          "5",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        Text("/10"),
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
                value: 0.3,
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
