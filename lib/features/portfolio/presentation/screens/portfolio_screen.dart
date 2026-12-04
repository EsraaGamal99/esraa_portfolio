import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/widgets/app_buttons.dart';
import '../../data/models/portfolio_model.dart';
import '../cubit/portfolio_cubit.dart';
import '../widgets/contact_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/footer_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/portfolio_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/tech_section.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  final _controller = ScrollController();
  final _keys = {
    for (final s in PortfolioSection.values) s: GlobalKey(),
  };

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _scrollTo(PortfolioSection section) {
    if (section == PortfolioSection.home) {
      _controller.animateTo(
        0,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
      return;
    }
    final ctx = _keys[section]!.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      alignment: 0.02,
    );
  }

  @override
  Widget build(BuildContext context) {
    context.lang;
    return Scaffold(
      backgroundColor: AppColor.softBlush,
      body: BlocBuilder<PortfolioCubit, PortfolioState>(
        builder: (context, state) {
          if (state is PortfolioLoading || state is PortfolioInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColor.mauvePurple),
            );
          }
          if (state is PortfolioError) {
            return _ErrorView(
              onRetry: () => context.read<PortfolioCubit>().getPortfolio(),
            );
          }
          return _content((state as PortfolioSuccess).portfolio);
        },
      ),
    );
  }

  Widget _content(PortfolioModel p) {
    return SingleChildScrollView(
      controller: _controller,
      child: Column(
        children: [
          KeyedSubtree(
            key: _keys[PortfolioSection.home],
            child: HeroSection(stats: p.stats, onNavigate: _scrollTo),
          ),
          // light sheet with rounded top overlapping the dark hero
          Container(
            color: AppColor.heroDark,
            child: Container(
              decoration: const BoxDecoration(
                color: AppColor.lightGray,
                borderRadius: BorderRadius.vertical(top: Radius.circular(38)),
              ),
              child: Column(
                children: [
                  KeyedSubtree(
                    key: _keys[PortfolioSection.projects],
                    child: ProjectsSection(projects: p.projects),
                  ),
                  const SizedBox(height: 8),
                  KeyedSubtree(
                    key: _keys[PortfolioSection.skills],
                    child: TechSection(groups: p.skillGroups),
                  ),
                  const SizedBox(height: 24),
                  KeyedSubtree(
                    key: _keys[PortfolioSection.experience],
                    child: ExperienceSection(experiences: p.experiences),
                  ),
                  const SizedBox(height: 24),
                  KeyedSubtree(
                    key: _keys[PortfolioSection.contact],
                    child: const ContactSection(),
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 24,
            color: AppColor.lightGray,
          ),
          FooterSection(onBackToTop: () => _scrollTo(PortfolioSection.home)),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(LocaleKeys.loadError.tr(), style: AppTheme.body(size: 15)),
          const SizedBox(height: 16),
          AppButton(label: LocaleKeys.retry.tr(), onTap: onRetry),
        ],
      ),
    );
  }
}
