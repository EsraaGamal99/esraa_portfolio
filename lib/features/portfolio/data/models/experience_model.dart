import 'dart:ui';

class ExperienceModel {
  final String company;
  final String icon;
  final Color color;
  final String roleEn;
  final String roleAr;
  final String locationEn;
  final String locationAr;
  final String periodEn;
  final String periodAr;
  final List<String> pointsEn;
  final List<String> pointsAr;

  const ExperienceModel({
    required this.company,
    required this.icon,
    required this.color,
    required this.roleEn,
    required this.roleAr,
    required this.locationEn,
    required this.locationAr,
    required this.periodEn,
    required this.periodAr,
    required this.pointsEn,
    required this.pointsAr,
  });

  String role(String lang) => lang == 'ar' ? roleAr : roleEn;
  String location(String lang) => lang == 'ar' ? locationAr : locationEn;
  String period(String lang) => lang == 'ar' ? periodAr : periodEn;
  List<String> points(String lang) => lang == 'ar' ? pointsAr : pointsEn;

  factory ExperienceModel.fromJson(Map<String, dynamic> json) {
    List<String> strings(String key) =>
        (json[key] as List).map((e) => e as String).toList();

    return ExperienceModel(
      company: json['company'] as String,
      icon: json['icon'] as String,
      color: Color(
        int.parse((json['color'] as String).replaceFirst('#', 'FF'), radix: 16),
      ),
      roleEn: json['roleEn'] as String,
      roleAr: json['roleAr'] as String,
      locationEn: json['locationEn'] as String,
      locationAr: json['locationAr'] as String,
      periodEn: json['periodEn'] as String,
      periodAr: json['periodAr'] as String,
      pointsEn: strings('pointsEn'),
      pointsAr: strings('pointsAr'),
    );
  }
}
