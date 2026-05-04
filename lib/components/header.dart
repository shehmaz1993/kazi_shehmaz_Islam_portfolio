import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

class Header extends StatelessComponent {
  const Header({super.key});

  @override
  Component build(BuildContext context) {
    return header([
      nav([
        // Branding/Name
        /*div(classes: 'logo', [
          // Use the named 'child' or 'children' argument depending on your version
          Link(
            to: '/',
            child: Component.text('Kazi Shehmaz Islam'),
          )
        ]),*/
        // Navigation Links
        ul([
          li([
            Link(
              to: '/',
              child: Component.text('Home'),
            )
          ]),
          li([
            Link(
              to: '/about',
              child: Component.text('About'),
            )
          ]),
        ]),
      ]),
    ]);
  }
}