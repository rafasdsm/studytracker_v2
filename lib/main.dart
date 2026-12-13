import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/database/localdatabase.dart';
import 'package:studytracker_v2/models/materia.dart';
import 'package:studytracker_v2/pages/home_page.dart';

void main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  AppSession session = AppSession();
  session.insert_materia(
    Materia(
      nome: "Flutter",
      diassemana: [1],
      professor: "Rafael",
      cargadiaria: 3,
      cargatotal: 60,
      percentual_falta: 0.25,
      media_minima: 7.0,
    ),
  );
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('pt', 'BR')],
      locale: const Locale('pt', 'BR'),
      home: HomePage(),
    );
  }
}
