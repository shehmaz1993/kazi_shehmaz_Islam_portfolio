import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../constants/strings.dart';
import '../components/project_card.dart';

class Home extends StatelessComponent {
  const Home();

  @override
  Component build(BuildContext context) {
    // Wrapping everything in a single div to satisfy the 'Component' return type
    return div(classes: 'home-page', [
      section(classes: 'hero', [
        h1([Component.text(Strings.name)]),
        h2([Component.text(Strings.role)]),
        p([Component.text(Strings.bio)]),
      ]),

      section(classes: 'projects', [
        h3([Component.text('Featured Work')]),
        div(classes: 'project-grid', [
          ProjectCard(title: Strings.quranTitle, desc: Strings.quranDesc),
          ProjectCard(title: Strings.chatbotTitle, desc: Strings.chatbotDesc),
          ProjectCard(title: Strings.leadManagerTitle, desc: Strings.leadManagerDesc),
        ]),
      ]),
    ]);
  }
}