import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class ProjectCard extends StatelessComponent {
  final String title;
  final String desc;

  const ProjectCard({required this.title, required this.desc});

  @override
  Component build(BuildContext context) {
    // Return a single component instead of yielding an iterable
    return div(classes: 'card', [
      h3([Component.text(title)]),
      p([Component.text(desc)]),
      button([Component.text('View Project')])
    ]);
  }
}