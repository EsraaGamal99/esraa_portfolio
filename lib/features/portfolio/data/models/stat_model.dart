class StatModel {
  final String icon;
  final String valueEn;
  final String valueAr;
  final String labelEn;
  final String labelAr;

  const StatModel({
    required this.icon,
    required this.valueEn,
    required this.valueAr,
    required this.labelEn,
    required this.labelAr,
  });

  String value(String lang) => lang == 'ar' ? valueAr : valueEn;
  String label(String lang) => lang == 'ar' ? labelAr : labelEn;

  factory StatModel.fromJson(Map<String, dynamic> json) {
    return StatModel(
      icon: json['icon'] as String,
      valueEn: json['valueEn'] as String,
      valueAr: json['valueAr'] as String,
      labelEn: json['labelEn'] as String,
      labelAr: json['labelAr'] as String,
    );
  }
}
