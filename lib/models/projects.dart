class Project {
  final String title;
  final String description;
  final String? link;
  final List<String> tags;

  const Project({
    required this.title,
    required this.description,
    this.link,
    this.tags = const [],
  });
}