import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/model/models.dart';

class MateriasInput extends StatefulWidget {
  const MateriasInput({super.key});

  @override
  State<MateriasInput> createState() => _MateriasInputState();
}

class _MateriasInputState extends State<MateriasInput> {
  final AppSession _session = AppSession();
  final TextEditingController _materiaController = TextEditingController();
  final TextEditingController _professorController = TextEditingController();
  final TextEditingController _cargadiariaController = TextEditingController();
  final TextEditingController _cargatotalController = TextEditingController();
  final TextEditingController _mediaMinimaController = TextEditingController();
  final Map<String, bool> _selectedDays = {
    "Segunda": false,
    "Terça": false,
    "Quarta": false,
    "Quinta": false,
    "Sexta": false,
    "Sábado": false,
    "Domingo": false,
  };
  bool save = false;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _materiaController.dispose();
    _professorController.dispose();
    _cargadiariaController.dispose();
    _cargatotalController.dispose();
    _mediaMinimaController.dispose();
  }

  void _toggleday(String day) {
    setState(() {
      _selectedDays[day] = !_selectedDays[day]!;
    });
  }

  void _checksave() {
    String professor = _professorController.text;
    String materia = _materiaController.text;
    int cargatotal = int.tryParse(_cargatotalController.text) ?? 0;
    int cargaDiaria = int.tryParse(_cargadiariaController.text) ?? 0;
    double mediaMinima = double.tryParse(_mediaMinimaController.text) ?? 0.0;

    setState(() {
      if (cargaDiaria < cargatotal &&
          _selectedDays.containsValue(true) &&
          professor.isNotEmpty &&
          materia.isNotEmpty &&
          cargatotal > 0 &&
          cargaDiaria > 0 &&
          mediaMinima > 0) {
        save = true;
      } else {
        save = false;
      }
    });
  }

  void _salvar() {
    if (save) {
      String professor = _professorController.text;
      String materia = _materiaController.text;
      double media = double.tryParse(_mediaMinimaController.text) ?? 0;
      int cargatotal = int.tryParse(_cargatotalController.text) ?? 0;
      int cargadiaria = int.tryParse(_cargadiariaController.text) ?? 0;
      Materia _materia = Materia(
        nome: materia,
        professor: professor,
        cargadiaria: cargadiaria,
        cargatotal: cargatotal,
        mediaminima: media,
      );
      _session.insert_materia(_materia);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 1,
        shadowColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            children: [
              ctextfield(
                "Nome da matéria",
                "Ex: Flutter",
                _materiaController,
                TextInputType.text,
              ),
              ctextfield(
                "Nome do professor",
                "Ex: Rafael",
                _professorController,
                TextInputType.name,
              ),
              gridcontainer([
                gridinput(
                  "Carga Horaria (H)",
                  "Ex: 60H",
                  _cargatotalController,
                ),
                gridinput(
                  "Carga Horária Diária (H)",
                  "Ex: 3H",
                  _cargadiariaController,
                ),
              ]),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 0, bottom: 10),
                      child: Text(
                        "Média mínima para aprovação",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    SizedBox(
                      child: TextField(
                        controller: _mediaMinimaController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "Ex: 7.0",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Wrap(
                direction: Axis.horizontal,
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  daybtn(Colors.pink, "Segunda"),
                  daybtn(Colors.blue, "Terça"),
                  daybtn(Colors.green, "Quarta"),
                  daybtn(Colors.orange, "Quinta"),
                  daybtn(Colors.purple, "Sexta"),
                  daybtn(Colors.deepOrangeAccent, "Sábado"),
                  daybtn(Colors.deepPurpleAccent, "Domingo"),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
                child: GestureDetector(
                  onTap: () {
                    if (save) {
                      _salvar();
                    }
                  },
                  child: Container(
                    width: 300,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: save == true ? Colors.blue : Colors.grey,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "Salvar",
                      style: TextStyle(color: Colors.white, fontSize: 17),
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

  GestureDetector daybtn(Color _cor, String _dia) {
    return GestureDetector(
      onTap: () {
        _toggleday(_dia);
        _checksave();
      },
      child: Container(
        decoration: BoxDecoration(
          color: _selectedDays[_dia] == true ? _cor : Colors.grey,
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Text(
          _dia,
          style: const TextStyle(color: Colors.white, fontSize: 17),
        ),
      ),
    );
  }

  Row gridcontainer(List<Widget> children) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 50,
      children: children,
    );
  }

  Padding gridinput(
    String label,
    String hint,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 0, bottom: 10),
            child: Text(
              label,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
          ),
          SizedBox(
            width: 150,
            child: TextField(
              onChanged: (value) => _checksave(),
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: hint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Column ctextfield(
    String label,
    String hint,
    TextEditingController controller,
    TextInputType type,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 25, bottom: 10),
          child: Text(
            label,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: SizedBox(
            child: TextField(
              onChanged: (value) => _checksave(),
              controller: controller,
              keyboardType: type,
              decoration: InputDecoration(
                hintText: hint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
