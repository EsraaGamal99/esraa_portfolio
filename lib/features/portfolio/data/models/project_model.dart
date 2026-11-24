import 'dart:ui';

import 'project_link_model.dart';

class ProjectModel {
  final String id;
  final bool isDesktop;
  final bool isWeb;
  final String kind; // 'project' | 'more'
  final String titleEn;
  final String titleAr;
  final String typeEn;
  final String typeAr;
  final String platformEn;
  final String platformAr;
  final String descriptionEn;
  final String descriptionAr;
  final List<String> highlightsEn;
  final List<String> highlightsAr;
  final List<String> tags;
  final List<String> images;
  final bool framedScreens;
  final List<Color> gradient;
  final bool onDark;
  final Map<String, String> stores;
  final List<ProjectLinkModel> links;

  const ProjectModel({
    required this.id,
    this.isDesktop = false,
    this.isWeb = false,
    required this.kind,
    required this.titleEn,
    required this.titleAr,
    required this.typeEn,
    required this.typeAr,
    required this.platformEn,
    required this.platformAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.highlightsEn,
    required this.highlightsAr,
    required this.tags,
    required this.images,
    required this.framedScreens,
    required this.gradient,
    required this.onDark,
    required this.stores,
    required this.links,
  });

  bool get isMore => kind == 'more';
  bool get isDesktopProject => isDesktop && !isMore;
  bool get isWebProject => isWeb && !isMore;

  String title(String lang) => lang == 'ar' ? titleAr : titleEn;
  String type(String lang) => lang == 'ar' ? typeAr : typeEn;
  String platform(String lang) => lang == 'ar' ? platformAr : platformEn;
  String description(String lang) => lang == 'ar' ? descriptionAr : descriptionEn;
  List<String> highlights(String lang) =>
      lang == 'ar' ? highlightsAr : highlightsEn;

  static Color _hex(String hex) =>
      Color(int.parse(hex.replaceFirst('#', 'FF'), radix: 16));

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    List<String> strings(String key) =>
        ((json[key] as List?) ?? const []).map((e) => e as String).toList();

    return ProjectModel(
      id: json['id'] as String,
      isDesktop: (json['isDesktop'] as bool?) ?? false,
      isWeb: (json['isWeb'] as bool?) ?? false,
      kind: json['kind'] as String? ?? 'project',
      titleEn: json['titleEn'] as String,
      titleAr: json['titleAr'] as String,
      typeEn: json['typeEn'] as String,
      typeAr: json['typeAr'] as String,
      platformEn: json['platformEn'] as String,
      platformAr: json['platformAr'] as String,
      descriptionEn: json['descriptionEn'] as String,
      descriptionAr: json['descriptionAr'] as String,
      highlightsEn: strings('highlightsEn'),
      highlightsAr: strings('highlightsAr'),
      tags: strings('tags'),
      images: strings('images'),
      framedScreens: json['framedScreens'] as bool,
      gradient: strings('gradient').map(_hex).toList(),
      onDark: json['onDark'] as bool,
      stores: (json['stores'] as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as String)),
      links: (json['links'] as List)
          .map((e) => ProjectLinkModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
