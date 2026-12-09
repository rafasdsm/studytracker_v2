import 'package:material_ui/material_ui.dart';

class Materiainput extends StatefulWidget {
  const Materiainput({super.key});

  @override
  State<Materiainput> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Materiainput> {
  ValueNotifier<Map<String, bool>> dias = ValueNotifier<Map<String, bool>>({});

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dias.value = {
      "Seg": false,
      "Ter": false,
      "Qua": false,
      "Qui": false,
      "Sex": false,
      "Sab": false,
      "Dom": false,
    };
  }

  @override
  Widget build(BuildContext context) {
    List<GestureDetector> _dayslist = [];
    for (String day in dias.value.keys) {
      _dayslist.add(daysbtn(day));
    }
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 1),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            spacing: 10,
            children: [
              // text inputs
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Ex: Arquiteutura de Computadores",
                  labelText: "Nome da matéria",
                ),
                keyboardType: TextInputType.name,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Ex: Rafael",
                  labelText: "Nome do professor",
                ),
                keyboardType: TextInputType.name,
              ),
              // horas input
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 20,
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Ex: 60 [Carga horária total do curso]",
                        labelText: "Horas Total (H)",
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Ex: 3 [3 horas por dia]",
                        labelText: "Horas Diárias (H)",
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              // notas e percentual minimo de falta
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 20,
                children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: "7",
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Média mínima",
                        hintText: "Ex: 7",
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      initialValue: "25",
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Porcentagem de presença",
                        hintText: "Ex: 25%",
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),

              // dias da semana
              Text(
                "Dias de aula",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              ValueListenableBuilder(
                valueListenable: dias,
                builder: (context, value, child) => Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  direction: Axis.horizontal,
                  alignment: WrapAlignment.center,
                  children: _dayslist,
                ),
              ),
              SizedBox(height: 20),

              // futuramente colocar para salvar
              GestureDetector(
                onTap: () {
                  // salvar
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 100.0,
                      vertical: 15,
                    ),
                    child: Text(
                      "Salvar Matéria",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // informações
              // futuramente colocar em um valuelistenablebuilder
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.info, color: Colors.deepPurpleAccent),
                        Text(
                          "Com 60H de carga horária, 25%\nequivalem a até 15 faltas permitidas.",
                          softWrap: true,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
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
      ),
    );
  }

  GestureDetector daysbtn(String day) {
    return GestureDetector(
      onTap: () {
        setState(() {
          dias.value[day] = dias.value[day]! ? false : true;
        });
        print(dias.value);
      },
      child: Container(
        decoration: BoxDecoration(
          color: dias.value[day] == true
              ? Colors.deepPurpleAccent
              : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            day,
            style: TextStyle(
              color: dias.value[day] == true ? Colors.white : Colors.black,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
