import 'package:flutter/material.dart';
import 'package:just_portfolio/app/theme/app_theme.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';
import 'package:just_portfolio/features/home/presentation/widgets/korean_text.dart';
import 'package:just_portfolio/features/home/presentation/widgets/portfolio_primitives.dart';
import 'package:just_portfolio/features/home/presentation/widgets/scroll_reveal.dart';

class PortfolioCaseStudiesSection extends StatelessWidget {
  const PortfolioCaseStudiesSection({
    super.key,
    required this.controller,
    required this.labels,
    required this.caseStudies,
  });

  final ScrollController controller;
  final PortfolioLabels labels;
  final List<CaseStudy> caseStudies;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, study) in caseStudies.indexed)
          ScrollReveal(
            controller: controller,
            delay: Duration(milliseconds: 110 + (index * 80)),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: _CaseFile(study: study, labels: labels),
            ),
          ),
      ],
    );
  }
}

class _CaseFile extends StatelessWidget {
  const _CaseFile({required this.study, required this.labels});

  final CaseStudy study;
  final PortfolioLabels labels;

  @override
  Widget build(BuildContext context) {
    return ThinPanel(
      padding: 26,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 760;
          final meta = _CaseMeta(study: study, labels: labels);
          final body = _CaseBody(study: study, labels: labels);

          if (!wide) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [meta, const SizedBox(height: 28), body],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 260, child: meta),
              const SizedBox(width: 42),
              Expanded(child: body),
            ],
          );
        },
      ),
    );
  }
}

class _CaseMeta extends StatelessWidget {
  const _CaseMeta({required this.study, required this.labels});

  final CaseStudy study;
  final PortfolioLabels labels;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        KoreanText(
          study.number,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        KoreanText(
          study.title,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 10),
        KoreanText(
          study.summary,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 28),
        MetaBlock(label: labels.caseStatus, value: study.status),
        MetaBlock(label: labels.casePlatform, value: study.platform),
        MetaBlock(label: labels.caseRole, value: study.role),
      ],
    );
  }
}

class _CaseBody extends StatelessWidget {
  const _CaseBody({required this.study, required this.labels});

  final CaseStudy study;
  final PortfolioLabels labels;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CaseDetail(label: labels.caseProblem, text: study.problem),
        _CaseDetail(label: labels.caseAnalysis, text: study.analysis),
        _CaseDetail(label: labels.caseDecision, text: study.decision),
        _CaseDetail(
          label: labels.caseImplementation,
          text: study.implementation,
        ),
        _CaseDetail(label: labels.caseValidation, text: study.validation),
        _CaseDetail(label: labels.caseResult, text: study.result),
      ],
    );
  }
}

class _CaseDetail extends StatelessWidget {
  const _CaseDetail({required this.label, required this.text});

  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KoreanText(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          KoreanText(text, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
