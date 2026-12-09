import 'package:material_ui/material_ui.dart';
import 'package:studytracker_v2/model/localbank.dart';
import 'package:studytracker_v2/pages/home.dart';
import 'package:studytracker_v2/pages/materias/materiaHomepage.dart';

BottomAppBar navbar(context, AppSession session) {
  return BottomAppBar(
    child: ListenableBuilder(
      listenable: session,
      builder: (contex, child) {
        return Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  session.change_pageindex(0);
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) {
                        return HomePage();
                      },
                      transitionDuration: Duration.zero,
                      reverseTransitionDuration: Duration.zero,
                    ),
                  );
                },
                icon: Icon(
                  Icons.home,
                  color: session.pageindex == 0
                      ? Colors.deepPurple
                      : Colors.grey.shade500,
                ),
              ),
              IconButton(
                onPressed: () {
                  session.change_pageindex(1);
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) {
                        return MateriaHomePage();
                      },
                      transitionDuration: Duration.zero,
                      reverseTransitionDuration: Duration.zero,
                    ),
                  );
                },
                icon: Icon(
                  Icons.book,
                  color: session.pageindex == 1
                      ? Colors.deepPurple
                      : Colors.grey.shade500,
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
