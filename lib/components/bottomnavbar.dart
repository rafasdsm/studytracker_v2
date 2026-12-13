import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/database/page_controller.dart';
import 'package:studytracker_v2/pages/home_page.dart';
import 'package:studytracker_v2/pages/materia/materia_page.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  final pageindexcontroller = PageIndexController();
  @override
  Widget build(BuildContext context) {
    int pageindex = pageindexcontroller.pageindex;
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 20,
        children: [
          IconButton(
            onPressed: () {
              setState(() {
                pageindexcontroller.toggle_page(0);
              });
              if (pageindex != 0) {

                Navigator.pushReplacement(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        HomePage(),
                    transitionDuration: Duration.zero,
                    reverseTransitionDuration: Duration.zero,
                  ),
                );
              }
            },
            icon: Icon(
              Icons.home,
              color: pageindex == 1 ? Colors.grey : Colors.deepPurple,
            ),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                pageindexcontroller.toggle_page(1);
              });
              if (pageindex != 1) {

                Navigator.pushReplacement(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        MateriaPage(),
                    transitionDuration: Duration.zero,
                    reverseTransitionDuration: Duration.zero,
                  ),
                );
              }
            },
            icon: Icon(
              Icons.book,
              color: pageindex == 0 ? Colors.grey : Colors.deepPurple,
            ),
          ),
        ],
      ),
    );
  }
}
