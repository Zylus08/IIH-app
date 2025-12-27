class ProblemStatement {
  final String title;
  final String subtitle;
  final String description;
  bool isExpanded;

  ProblemStatement({
    required this.title,
    required this.subtitle,
    required this.description,
    this.isExpanded = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'subtitle': subtitle,
      'description': description,
    };
  }
}
