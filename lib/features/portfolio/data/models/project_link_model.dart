class ProjectLinkModel {
  final String label;
  final String url;

  const ProjectLinkModel({required this.label, required this.url});

  factory ProjectLinkModel.fromJson(Map<String, dynamic> json) {
    return ProjectLinkModel(
      label: json['label'] as String,
      url: json['url'] as String,
    );
  }
}
