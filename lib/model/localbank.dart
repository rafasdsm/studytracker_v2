import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/models.dart';

class AppSession extends ChangeNotifier {
  static AppSession? _instance;
  AppSession._();

  factory AppSession() {
    _instance ??= AppSession._();
    return _instance!;
  }

  List<Materia> materias = [];
  int pageindex = 0;
  DateTime data_atual = DateTime.now();
  List<String> alertas = [];

  void change_pageindex(int index){
    if(pageindex != index){
      pageindex = index;
      notifyListeners();
    }
  }

  void update_status() {
    for (Materia materia in materias) {
      materia.update_status();
    }
    notifyListeners();
  }

  void seek_alerts() {
    for (Materia materia in materias) {
      if (materia.media() < materia.mediaminima && materia.notas.length >= 2) {
        alertas.add("${materia.nome}: Risco de reprovar por nota");
      } else if (materia.faltas() >= materia.limite_falta - 2) {
        alertas.add("${materia.nome}: Risco de reprovar por falta");
      }
    }
    notifyListeners();
  }

  void update_materia(Materia materia) {
    try {
      materias[materias.indexOf(materia)] = materia;
    } catch (e) {
      print(e);
    }
  }

  void insert_nota(Materia materia, Nota nota) {
    materias[materias.indexOf(materia)].insert_nota(nota);
    notifyListeners();
  }

  void insert_presenca(PresencaTipo tipo, Presenca presenca, Materia materia) {
    materias[materias.indexOf(materia)].insert_presenca(presenca);
    notifyListeners();
  }

  void insert_materia(Materia materia) {
    materia.id = materias.length + 1;
    materias.add(materia);
    notifyListeners();
  }

  void insert_fakedata() {
    final rand = Random(42); // seed fixa: dados reproduzíveis

    int proximoIdNota = 1;
    int proximoIdPresenca = 1;

    Map<String, bool> dias(List<String> ativos) => {
      for (final d in ["Segunda", "Terça", "Quarta", "Quinta", "Sexta"])
        d: ativos.contains(d),
    };

    void addNota(Materia m, String tipo, double valor) {
      // Cada nota é lançada 15 dias depois da anterior, começando 90 dias atrás
      final data = DateTime.now()
          .subtract(const Duration(days: 90))
          .add(Duration(days: m.notas.length * 15));

      m.insert_nota(
        Nota(
          id: proximoIdNota++,
          materia_id: m.id,
          peso: NotaTipo[tipo]!.toInt(),
          nota: valor,
          tipo: tipo,
          data: data,
        ),
      );
    }

    void addPresencas(
      Materia m, {
      required int presencas,
      required int faltas,
      int justificadas = 0,
    }) {
      final tipos = <PresencaTipo>[
        ...List.filled(presencas, PresencaTipo.Presenca),
        ...List.filled(faltas, PresencaTipo.Falta),
        ...List.filled(justificadas, PresencaTipo.Falta_Justificada),
      ]..shuffle(rand);

      final inicio = DateTime.now().subtract(Duration(days: tipos.length * 2));
      for (int i = 0; i < tipos.length; i++) {
        m.insert_presenca(
          Presenca(
            id: proximoIdPresenca++,
            materia_id: m.id,
            data: inicio.add(Duration(days: i * 2)),
            tipo: tipos[i],
          ),
        );
      }
    }

    Materia criar({
      required String nome,
      required String professor,
      required int cargadiaria,
      required int cargatotal,
      required double mediaminima,
      required List<String> diasaula,
      required StatusIcon status,
    }) {
      final m = Materia(
        nome: nome,
        professor: professor,
        cargadiaria: cargadiaria,
        cargatotal: cargatotal,
        mediaminima: mediaminima,
        diasaula: dias(diasaula),
      );
      m.status = status.name;
      insert_materia(m); // define o id antes de criar notas/presenças
      return m;
    }

    // ───────── CONCLUÍDAS ─────────

    // 1. Aprovado: média alta, poucas faltas
    final calculo = criar(
      nome: "Cálculo I",
      professor: "Prof. Almeida",
      cargadiaria: 2,
      cargatotal: 80,
      mediaminima: 6,
      diasaula: ["Segunda", "Quarta"],
      status: StatusIcon.Aprovado,
    );
    addNota(calculo, "Prova", 8);
    addNota(calculo, "Prova", 7.5);
    addNota(calculo, "Trabalho", 9);
    addNota(calculo, "Trabalho", 8.5);
    addPresencas(calculo, presencas: 37, faltas: 3); // limite 10

    // 2. Reprovado por NOTA: frequência boa, média baixa
    final fisica = criar(
      nome: "Física II",
      professor: "Prof. Beatriz",
      cargadiaria: 3,
      cargatotal: 60,
      mediaminima: 7,
      diasaula: ["Terça"],
      status: StatusIcon.Reprovado,
    );
    addNota(fisica, "Prova", 3);
    addNota(fisica, "Prova", 4.5);
    addNota(fisica, "Trabalho", 5);
    addNota(fisica, "Trabalho", 4);
    addPresencas(fisica, presencas: 18, faltas: 2); // limite 5

    // 3. Reprovado por FALTA: notas ótimas, faltas acima do limite
    final historia = criar(
      nome: "História Contemporânea",
      professor: "Prof. Carlos",
      cargadiaria: 2,
      cargatotal: 40,
      mediaminima: 6,
      diasaula: ["Quinta"],
      status: StatusIcon.Reprovado,
    );
    addNota(historia, "Prova", 8);
    addNota(historia, "Prova", 9);
    addNota(historia, "Trabalho", 9);
    addNota(historia, "Trabalho", 10);
    addPresencas(historia, presencas: 12, faltas: 8); // limite 5

    // 4. Reprovado por NOTA e FALTA
    final quimica = criar(
      nome: "Química Orgânica",
      professor: "Prof. Daniela",
      cargadiaria: 3,
      cargatotal: 60,
      mediaminima: 6,
      diasaula: ["Sexta"],
      status: StatusIcon.Reprovado,
    );
    addNota(quimica, "Prova", 4);
    addNota(quimica, "Prova", 3);
    addNota(quimica, "Trabalho", 5);
    addNota(quimica, "Trabalho", 4);
    addPresencas(quimica, presencas: 13, faltas: 7); // limite 5

    // 5. Aprovado raspando, com muitas faltas JUSTIFICADAS (não contam)
    final algoritmos = criar(
      nome: "Algoritmos",
      professor: "Prof. Eduardo",
      cargadiaria: 2,
      cargatotal: 80,
      mediaminima: 6,
      diasaula: ["Segunda", "Quinta"],
      status: StatusIcon.Aprovado,
    );
    addNota(algoritmos, "Prova", 6);
    addNota(algoritmos, "Prova", 6.5);
    addNota(algoritmos, "Trabalho", 7);
    addPresencas(
      algoritmos,
      presencas: 32,
      faltas: 2,
      justificadas: 6,
    ); // limite 10

    // ───────── CURSANDO ─────────

    // 6. Tudo tranquilo
    final programacao = criar(
      nome: "Programação Mobile",
      professor: "Prof. Fernanda",
      cargadiaria: 4,
      cargatotal: 80,
      mediaminima: 6,
      diasaula: ["Quarta"],
      status: StatusIcon.Cursando,
    );
    addNota(programacao, "Prova", 7);
    addNota(programacao, "Trabalho", 8);
    addPresencas(programacao, presencas: 10, faltas: 1); // limite 5

    // 7. Perigo de NOTA
    final ingles = criar(
      nome: "Inglês Técnico",
      professor: "Prof. Gabriel",
      cargadiaria: 2,
      cargatotal: 60,
      mediaminima: 7,
      diasaula: ["Terça", "Sexta"],
      status: StatusIcon.PerigoNota,
    );
    addNota(ingles, "Prova", 4);
    addNota(ingles, "Prova", 3.5);
    addNota(ingles, "Trabalho", 5);
    addPresencas(ingles, presencas: 14, faltas: 1); // limite 7

    // 8. Perigo de FALTA (a 1 falta do limite)
    final bd = criar(
      nome: "Banco de Dados",
      professor: "Prof. Helena",
      cargadiaria: 3,
      cargatotal: 60,
      mediaminima: 6,
      diasaula: ["Segunda"],
      status: StatusIcon.PerigoFalta,
    );
    addNota(bd, "Prova", 8);
    addNota(bd, "Trabalho", 7);
    addPresencas(bd, presencas: 9, faltas: 4); // limite 5

    // 9. Perigo de FALTA (exatamente no limite)
    final redes = criar(
      nome: "Redes de Computadores",
      professor: "Prof. Igor",
      cargadiaria: 2,
      cargatotal: 80,
      mediaminima: 6,
      diasaula: ["Quarta", "Sexta"],
      status: StatusIcon.PerigoFalta,
    );
    addNota(redes, "Prova", 6.5);
    addPresencas(redes, presencas: 20, faltas: 10); // limite 10

    // 10. Recém-iniciada: sem notas e sem presenças
    criar(
      nome: "Estatística",
      professor: "Prof. Juliana",
      cargadiaria: 3,
      cargatotal: 60,
      mediaminima: 6,
      diasaula: ["Quinta"],
      status: StatusIcon.Cursando,
    );

    seek_alerts();
  }
}
