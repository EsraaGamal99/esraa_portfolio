import 'experience_model.dart';
import 'project_model.dart';
import 'skill_group_model.dart';
import 'stat_model.dart';

class PortfolioModel {
  final List<StatModel> stats;
  final List<ProjectModel> projects;
  final List<SkillGroupModel> skillGroups;
  final List<ExperienceModel> experiences;

  const PortfolioModel({
    required this.stats,
    required this.projects,
    required this.skillGroups,
    required this.experiences,
  });

  ProjectModel? projectById(String id) {
    for (final p in projects) {
      if (p.id == id) return p;
    }
    return null;
  }

  factory PortfolioModel.fromJson(Map<String, dynamic> json) {
    return PortfolioModel(
      stats: (json['stats'] as List)
          .map((e) => StatModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      projects: (json['projects'] as List)
          .map((e) => ProjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      skillGroups: (json['skillGroups'] as List)
          .map((e) => SkillGroupModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      experiences: (json['experiences'] as List)
          .map((e) => ExperienceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
