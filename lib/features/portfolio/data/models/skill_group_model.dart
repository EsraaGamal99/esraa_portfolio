class SkillGroupModel {
  final String icon;
  final String titleEn;
  final String titleAr;
  final List<String> items;

  const SkillGroupModel({
    required this.icon,
    required this.titleEn,
    required this.titleAr,
    required this.items,
  });

  String title(String lang) => lang == 'ar' ? titleAr : titleEn;

  factory SkillGroupModel.fromJson(Map<String, dynamic> json) {
    return SkillGroupModel(
      icon: json['icon'] as String,
      titleEn: json['titleEn'] as String,
      titleAr: json['titleAr'] as String,
      items: (json['items'] as List).map((e) => e as String).toList(),
    );
  }
}
