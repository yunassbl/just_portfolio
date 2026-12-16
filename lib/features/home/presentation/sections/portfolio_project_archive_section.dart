import 'package:flutter/material.dart';
import 'package:just_portfolio/app/theme/app_theme.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';
import 'package:just_portfolio/features/home/presentation/widgets/korean_text.dart';
import 'package:just_portfolio/features/home/presentation/widgets/portfolio_primitives.dart';
import 'package:just_portfolio/features/home/presentation/widgets/scroll_reveal.dart';

class PortfolioProjectArchiveSection extends StatefulWidget {
  const PortfolioProjectArchiveSection({
    super.key,
    required this.controller,
    required this.labels,
    required this.projects,
  });

  final ScrollController controller;
  final PortfolioLabels labels;
  final List<ProjectItem> projects;

  @override
  State<PortfolioProjectArchiveSection> createState() =>
      _PortfolioProjectArchiveSectionState();
}

class _PortfolioProjectArchiveSectionState
    extends State<PortfolioProjectArchiveSection> {
  ProjectCategory _category = ProjectCategory.all;
  String? _selectedId;

  List<ProjectItem> get _filteredProjects {
    if (_category == ProjectCategory.all) return widget.projects;
    return widget.projects
        .where((project) => project.category == _category)
        .toList();
  }

  void _selectCategory(ProjectCategory category) {
    setState(() {
      _category = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final labels = widget.labels;
    final projects = _filteredProjects;
    final selected = projects.isEmpty
        ? null
        : projects.firstWhere(
            (project) => project.id == _selectedId,
            orElse: () => projects.first,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScrollReveal(
          controller: widget.controller,
          delay: const Duration(milliseconds: 120),
          child: _FilterBar(
            labels: labels,
            selected: _category,
            onChanged: _selectCategory,
          ),
        ),
        const SizedBox(height: 28),
        if (selected == null)
          KoreanText(
            widget.projects.isEmpty
                ? labels.noProjects
                : labels.noCategoryProjects,
            style: Theme.of(context).textTheme.bodyLarge,
          )
        else
          ScrollReveal(
            controller: widget.controller,
            delay: const Duration(milliseconds: 200),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 860;

                if (!wide) {
                  return Column(
                    children: [
                      for (final project in projects)
                        _MobileProjectTile(
                          key: ValueKey(project.id),
                          project: project,
                          labels: labels,
                        ),
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: projects.indexed
                            .map(
                              (entry) => _ProjectListRow(
                                number: (entry.$1 + 1).toString().padLeft(
                                  2,
                                  '0',
                                ),
                                project: entry.$2,
                                summary: _projectSummary(entry.$2, labels),
                                selected: entry.$2.id == selected.id,
                                onTap: () =>
                                    setState(() => _selectedId = entry.$2.id),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(width: 36),
                    Expanded(
                      flex: 6,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeOutCubic,
                        child: ThinPanel(
                          key: ValueKey(selected.id),
                          child: _ProjectDetails(
                            project: selected,
                            labels: labels,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
      ],
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.labels,
    required this.selected,
    required this.onChanged,
  });

  final PortfolioLabels labels;
  final ProjectCategory selected;
  final ValueChanged<ProjectCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: ProjectCategory.values
          .map(
            (category) => Semantics(
              button: true,
              selected: selected == category,
              child: InkWell(
                onTap: () => onChanged(category),
                borderRadius: BorderRadius.circular(999),
                child: TextPill(
                  label: labels.categoryName(category),
                  selected: selected == category,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

String _projectSummary(ProjectItem project, PortfolioLabels labels) => [
  labels.categoryName(project.category),
  project.year,
  project.status,
].where((value) => value.trim().isNotEmpty).join(' / ');

class _ProjectListRow extends StatelessWidget {
  const _ProjectListRow({
    required this.project,
    required this.summary,
    required this.number,
    required this.selected,
    required this.onTap,
  });

  final ProjectItem project;
  final String summary;
  final String number;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppTheme.primary : AppTheme.text;

    return InkWell(
      onTap: onTap,
      onHover: (hovered) {
        if (hovered) onTap();
      },
      child: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppTheme.border)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Row(
            children: [
              SizedBox(
                width: 38,
                child: KoreanText(
                  number,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: color,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    KoreanText(
                      project.title,
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(color: color),
                    ),
                    const SizedBox(height: 4),
                    KoreanText(
                      summary,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectDetails extends StatelessWidget {
  const _ProjectDetails({
    required this.project,
    required this.labels,
    this.compact = false,
  });

  final ProjectItem project;
  final PortfolioLabels labels;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final tech = project.techStack
        .where((item) => item.trim().isNotEmpty)
        .join(' / ');
    final gap = compact ? 14.0 : 20.0;
    final image = project.image.trim();
    final hasHeader = !compact || image.isNotEmpty;
    final hasSubtitle = project.subtitle.trim().isNotEmpty;
    final hasDescription = project.description.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (image.isNotEmpty)
          PortfolioImage(
            asset: image,
            semanticLabel: project.title,
            fallbackLabel: labels.projectPlaceholder,
            semanticsSuffix: labels.placeholderSuffix,
            height: compact ? 150 : 220,
            // Keep the upper-left of project screenshots in view when cropped.
            alignment: const Alignment(-0.6, -0.7),
          ),
        // The mobile header already contains the title.
        if (!compact) ...[
          if (image.isNotEmpty) const SizedBox(height: 22),
          KoreanText(project.title, style: theme.headlineMedium),
        ],
        if (hasSubtitle) ...[
          if (hasHeader) SizedBox(height: compact ? 16 : 8),
          KoreanText(project.subtitle, style: theme.bodyMedium),
        ],
        if (hasDescription) ...[
          if (hasHeader || hasSubtitle) SizedBox(height: gap),
          KoreanText(
            project.description,
            style: compact ? theme.bodyMedium : theme.bodyLarge,
          ),
        ],
        if (hasHeader || hasSubtitle || hasDescription) SizedBox(height: gap),
        if (project.role.trim().isNotEmpty)
          MetaBlock(label: labels.projectRole, value: project.role),
        if (tech.isNotEmpty) MetaBlock(label: labels.projectTech, value: tech),
        if (!compact) const SizedBox(height: 8),
        for (final item in project.highlights)
          if (item.trim().isNotEmpty) BulletLine(text: item),
        if (!compact) const SizedBox(height: 14),
        _ProjectLinks(project: project, labels: labels),
      ],
    );
  }
}

class _MobileProjectTile extends StatelessWidget {
  const _MobileProjectTile({
    super.key,
    required this.project,
    required this.labels,
  });

  final ProjectItem project;
  final PortfolioLabels labels;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ThinPanel(
        padding: 0,
        child: Material(
          type: MaterialType.transparency,
          borderRadius: BorderRadius.circular(8),
          clipBehavior: Clip.antiAlias,
          child: ExpansionTile(
            expansionAnimationStyle: MediaQuery.disableAnimationsOf(context)
                ? AnimationStyle.noAnimation
                : const AnimationStyle(
                    duration: Duration(milliseconds: 320),
                    curve: Curves.easeInOut,
                  ),
            expandedAlignment: AlignmentDirectional.centerStart,
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
            title: KoreanText(project.title),
            subtitle: KoreanText(_projectSummary(project, labels)),
            children: [
              RepaintBoundary(
                child: _ProjectDetails(
                  project: project,
                  labels: labels,
                  compact: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectLinks extends StatelessWidget {
  const _ProjectLinks({required this.project, required this.labels});

  final ProjectItem project;
  final PortfolioLabels labels;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14,
      runSpacing: 10,
      children: [
        if (portfolioLinkUri(project.githubUrl) != null)
          _LinkText(label: labels.githubLink, value: project.githubUrl),
        if (portfolioLinkUri(project.demoUrl) != null)
          _LinkText(label: labels.demoLink, value: project.demoUrl),
        if (portfolioLinkUri(project.storeUrl) != null)
          _LinkText(label: labels.storeLink, value: project.storeUrl),
      ],
    );
  }
}

class _LinkText extends StatelessWidget {
  const _LinkText({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ExternalLinkText(label: label, value: value);
  }
}
