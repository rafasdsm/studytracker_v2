import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/pages/home.dart';
import 'package:studytracker_v2/pages/materias/materias.dart';

class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key});
  final AppSession _session = AppSession();

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () {
              if (_session.pageindex != 0) {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        HomePage(),
                    transitionDuration: Duration.zero,
                    reverseTransitionDuration: Duration.zero,
                  ),
                );
                _session.pageindex = 0;
              }
            },
            icon: Icon(
              Icons.home,
              color: _session.pageindex == 0
                  ? Colors.deepPurpleAccent
                  : Colors.grey,
            ),
          ),
          IconButton(
            onPressed: () {
              if (_session.pageindex != 1) {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        MateriasPage(),
                    transitionDuration: Duration.zero,
                    reverseTransitionDuration: Duration.zero,
                  ),
                );
                _session.pageindex = 1;
              }
            },
            icon: Icon(
              Icons.book,
              color: _session.pageindex == 1
                  ? Colors.deepPurpleAccent
                  : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
