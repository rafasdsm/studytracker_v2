import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class FaltaInputPage extends StatefulWidget {
  FaltaInputPage({super.key});

  @override
  State<FaltaInputPage> createState() => _FaltaInputPageState();
}

class _FaltaInputPageState extends State<FaltaInputPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
    );
  }
}
