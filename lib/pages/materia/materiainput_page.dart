import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/database/localdatabase.dart';
import 'package:studytracker_v2/models/materia.dart';

class MateriaInputPage extends StatefulWidget {
  const MateriaInputPage({super.key});

  @override
  State<MateriaInputPage> createState() => _MateriaInputPageState();
}

class _MateriaInputPageState extends State<MateriaInputPage> {
  final _session = AppSession();
  final _materianome = TextEditingController();
  final _professor = TextEditingController();
  final _cargatotal = TextEditingController();
  final _cargadiaria = TextEditingController();
  final _mediaminima = TextEditingController();
  final _percentual = TextEditingController();
  final cansave = ValueNotifier<bool>(false);
  late final _diassemana = ValueNotifier<List<bool>>(dias_semana());
  List<String> dias = ["Seg", "Ter", "Qua", "Qui", "Sex", "Sab", "Dom"];

  List<bool> dias_semana() {
    List<bool> diassemana = [];
    for (int i = 0; i < 7; i++) {
      diassemana.add(false);
    }
    return diassemana;
  }

  List<int> normalize_weekday() {
    List<int> diassemana = [];
    int cont = 1;
    for (bool dia in _diassemana.value) {
      if (dia) {
        diassemana.add(cont);
      }
      cont++;
    }
    return diassemana;
  }

  // aceita vírgula como separador decimal (teclado pt-BR)
  double? _toDouble(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.'));

  void check_cansave() {
    setState(() {
      final cargatotal = int.tryParse(_cargatotal.text.trim());
      final cargadiaria = int.tryParse(_cargadiaria.text.trim());
      final mediaminima = _toDouble(_mediaminima.text);
      final percentual = _toDouble(_percentual.text);

      cansave.value =
          _materianome.text.trim().isNotEmpty &&
          _professor.text.trim().isNotEmpty &&
          _diassemana.value.contains(true) &&
          cargatotal != null &&
          cargadiaria != null &&
          mediaminima != null &&
          percentual != null &&
          cargadiaria > 0 && // evita divisão por zero
          cargatotal >= cargadiaria &&
          mediaminima > 0 &&
          mediaminima <= 10 &&
          percentual >= 0 &&
          percentual <= 100;
    });
  }

  void save_materia(context) async {
    if (cansave.value) {
      // desabilita o botão para um segundo toque não duplicar a matéria
      cansave.value = false;
      _session.insert_materia(
        Materia(
          nome: _materianome.text.trim(),
          diassemana: normalize_weekday(),
          professor: _professor.text.trim(),
          cargadiaria: int.parse(_cargadiaria.text.trim()),
          cargatotal: int.parse(_cargatotal.text.trim()),
          percentual_falta: (_toDouble(_percentual.text)! / 100),
          media_minima: _toDouble(_mediaminima.text)!,
        ),
      );
      // fazer um snac bar aparecendo que criou adicionou a materia
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Matéria adicionada com sucesso!"),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
      // esperar um tempo para fazer o pop
      await Future.delayed(Duration(seconds: 1));

      if (!context.mounted) return;
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
          child: Column(
            spacing: 20,
            children: [formfield(), diasbtncontainer(), savebtn()],
          ),
        ),
      ),
    );
  }

  Column formfield() {
    return Column(
      spacing: 20,
      children: [
        TextField(
          onChanged: (value) => check_cansave(),
          controller: _materianome,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            hintText: "EX: Cálculo II",
            labelText: "Nome da matéria",
          ),
        ),
        TextField(
          onChanged: (value) => check_cansave(),
          controller: _professor,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            hintText: "EX: Carlos",
            labelText: "Nome do professor",
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children: [
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                onChanged: (value) => check_cansave(),
                controller: _cargatotal,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  hintText: "EX: 60",
                  labelText: "Carga horária total do curso (H)",
                ),
              ),
            ),
            Expanded(
              child: TextField(
                onChanged: (value) => check_cansave(),
                keyboardType: TextInputType.number,
                controller: _cargadiaria,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  hintText: "EX: 3",
                  labelText: "Carga horária diária (H)",
                ),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children: [
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                onChanged: (value) => check_cansave(),
                controller: _mediaminima,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  hintText: "EX: 7.5",
                  labelText: "Média mínima para passar",
                ),
              ),
            ),
            Expanded(
              child: TextField(
                onChanged: (value) => check_cansave(),
                keyboardType: TextInputType.number,
                controller: _percentual,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  hintText: "EX: 25",
                  labelText: "Percentual máximo de faltas (%)",
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  ValueListenableBuilder<List<bool>> diasbtncontainer() {
    return ValueListenableBuilder(
      valueListenable: _diassemana,
      builder: (context, value, child) {
        List<Widget> diasbtn = [];
        int cont = 0;
        for (String _dia in dias) {
          diasbtn.add(daybtn(_dia, value[cont], cont));
          cont++;
        }
        return Wrap(
          spacing: 5,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: diasbtn,
        );
      },
    );
  }

  ValueListenableBuilder<bool> savebtn() {
    return ValueListenableBuilder(
      valueListenable: cansave,
      builder: (context, value, child) {
        return GestureDetector(
          onTap: () => save_materia(context),
          child: Container(
            decoration: BoxDecoration(
              color: value ? Colors.deepPurple : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 100,
                vertical: 15,
              ),
              child: Text(
                "Salvar",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: value ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  GestureDetector daybtn(String dia, bool selected, int index) {
    int diasstringIndex = dias.indexOf(dia);
    return GestureDetector(
      onTap: () {
        setState(() {
          // cópia: alterar a mesma lista não dispara o ValueNotifier
          List<bool> listcopy = List<bool>.from(_diassemana.value);
          listcopy[diasstringIndex] = listcopy[diasstringIndex] == false
              ? true
              : false;
          _diassemana.value = listcopy;
        });
        check_cansave();
      },
      child: Container(
        decoration: BoxDecoration(
          color: selected == false
              ? Colors.grey.shade200
              : Colors.deepPurpleAccent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          child: Text(
            dia,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: selected == false ? Colors.black : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
