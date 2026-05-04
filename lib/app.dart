import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/header.dart';
import 'pages/about.dart';
import 'pages/home.dart';

class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'main', [
      // 1. Persistent Navigation Header
      const Header(),

      // 2. Main Content Area using Semantic HTML
      main_([
        Router(routes: [
          Route(
              path: '/',
              title: 'Kazi Shehmaz Islam | Portfolio',
              builder: (context, state) => const Home()
          ),
          Route(
              path: '/about',
              title: 'About | Experience & Career Goals',
              builder: (context, state) => const About()
          ),
        ]),
      ]),
    ]);
  }

  // Change this to a static getter with the @css annotation
  @css
  static List<StyleRule> get styles => [
    // Imports your external CSS from the web/ folder
    StyleRule.import('styles.css'),

    // Core structural layout
    css('.main').styles(
      display: Display.flex,
      minHeight: 100.vh,
      flexDirection: FlexDirection.column,
    ),

    css('main').styles(
      flex: Flex(grow: 1),
      padding: Padding.symmetric(vertical: 2.rem, horizontal: 1.rem),
      maxWidth: 1200.px,
      margin: Margin.only(left: Unit.auto, right: Unit.auto),
    ),
  ];
}