import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/model/models.dart';

class Materiainput extends StatefulWidget {
  const Materiainput({super.key});

  @override
  State<Materiainput> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Materiainput> {
  final AppSession _session = AppSession();
  ValueNotifier<Map<String, bool>> dias = ValueNotifier<Map<String, bool>>({});
  ValueNotifier<bool> cansave_partial = ValueNotifier<bool>(false);
  ValueNotifier<bool> cansave = ValueNotifier(false);
  TextEditingController nome_materia = TextEditingController();
  TextEditingController professor_materia = TextEditingController();
  TextEditingController horas_total = TextEditingController();
  TextEditingController horas_diaria = TextEditingController();
  TextEditingController media_minima = TextEditingController(text: "7");
  TextEditingController porcentagem_presenca = TextEditingController(
    text: "25",
  );
  List<int> diaspermitidos = [];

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
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nome_materia.dispose();
    professor_materia.dispose();
    horas_diaria.dispose();
    horas_total.dispose();
    media_minima.dispose();
    porcentagem_presenca.dispose();
  }

  void check_cansave() {
    setState(() {
      if (horas_diaria.text.isNotEmpty && horas_total.text.isNotEmpty) {
        cansave_partial.value = true;
      } else {
        cansave_partial.value = false;
      }
      print(cansave_partial.value);
      if (nome_materia.text.isNotEmpty &&
          professor_materia.text.isNotEmpty &&
          horas_total.text.isNotEmpty &&
          horas_diaria.text.isNotEmpty &&
          media_minima.text.isNotEmpty &&
          porcentagem_presenca.text.isNotEmpty &&
          dias.value.containsValue(true)) {
        int horas = int.tryParse(horas_total.text) ?? 0;
        int horaD = int.tryParse(horas_diaria.text) ?? 0;
        double mediaminima = double.tryParse(media_minima.text) ?? 0;
        int porcentagem = int.tryParse(porcentagem_presenca.text) ?? 0;
        if (horas > 0 &&
            horaD > 0 &&
            mediaminima > 0 &&
            porcentagem > 0 &&
            porcentagem <= 100 &&
            horaD < horas) {
          cansave.value = true;
        } else {
          cansave.value = false;
        }
      } else {
        cansave.value = false;
      }
    });
  }

  void save_materia() {
    String nome = nome_materia.text;
    String professor = professor_materia.text;
    int horasTotais = int.parse(horas_total.text);
    int horaDiaria = int.parse(horas_diaria.text);
    double media = double.parse(media_minima.text);
    int porcentual = int.parse(porcentagem_presenca.text);
    List<int> diasmateria = [];
    int cont = 0;
    for (bool i in dias.value.values) {
      if (i == true) {
        diasmateria.add(cont + 1);
      }
      cont++;
    }
    _session.insert_materia(
      Materia(
        cargadiaria: horaDiaria,
        cargatotal: horasTotais,
        mediaminima: media,
        nome: nome,
        professor: professor,
        diasaula: diasmateria,
        percentual_falta: (porcentual / 100).toDouble(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<GestureDetector> dayslist = [];
    for (String day in dias.value.keys) {
      dayslist.add(daysbtn(day));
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
                controller: nome_materia,
                onChanged: (value) => check_cansave(),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Ex: Arquiteutura de Computadores",
                  labelText: "Nome da matéria",
                ),
                keyboardType: TextInputType.name,
              ),
              TextField(
                controller: professor_materia,
                onChanged: (value) => check_cansave(),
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
                      controller: horas_total,
                      onChanged: (value) => check_cansave(),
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
                      controller: horas_diaria,
                      onChanged: (value) => check_cansave(),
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
                      controller: media_minima,
                      onChanged: (value) => check_cansave(),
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
                      controller: porcentagem_presenca,
                      onChanged: (value) => check_cansave(),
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
                  children: dayslist,
                ),
              ),
              SizedBox(height: 20),

              // futuramente colocar para salvar
              savebtn(context),

              SizedBox(height: 20),

              // informações
              // futuramente colocar em um valuelistenablebuilder
              warningcard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget warningcard() {
    return ValueListenableBuilder<bool>(
      valueListenable: cansave_partial,
      builder: (context, value, child) {
        final cargaTotal = int.tryParse(horas_total.text) ?? 0;
        final cargaDiaria = int.tryParse(horas_diaria.text) ?? 0;

        final porcentagemPresenca =
            double.tryParse(porcentagem_presenca.text) ?? 0;

        final dadosValidos =
            cargaTotal > 0 &&
            cargaDiaria > 0 &&
            cargaTotal >= cargaDiaria &&
            porcentagemPresenca > 0 &&
            porcentagemPresenca <= 100;

        final faltasPermitidas = dadosValidos
            ? (cargaTotal * ((100 - porcentagemPresenca) / 100)) ~/ cargaDiaria
            : 0;

        return Visibility(
          visible: value,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.deepPurpleAccent),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      dadosValidos
                          ? "Com ${cargaTotal}H de carga horária e $porcentagemPresenca% de presença mínima, você poderá ter até $faltasPermitidas faltas."
                          : "Verifique as cargas horárias informadas.",
                      softWrap: true,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  ValueListenableBuilder savebtn(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: cansave,
      builder: (context, value, child) {
        return GestureDetector(
          onTap: () {
            // salvar
            if (cansave.value) {
              save_materia();
              Navigator.pop(context);
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: cansave.value
                  ? Colors.deepPurpleAccent
                  : Colors.grey.shade200,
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
                  color: cansave.value ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  GestureDetector daysbtn(String day) {
    return GestureDetector(
      onTap: () {
        setState(() {
          dias.value = {...dias.value, day: !(dias.value[day] ?? false)};
          check_cansave();
        });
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
