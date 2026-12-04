import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/pages/materias.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MateriasPage());
  }
}
