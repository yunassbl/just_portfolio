import 'package:flutter/material.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';
import 'package:just_portfolio/features/home/presentation/widgets/korean_text.dart';
import 'package:just_portfolio/features/home/presentation/widgets/portfolio_primitives.dart';
import 'package:just_portfolio/features/home/presentation/widgets/scroll_reveal.dart';

class PortfolioAboutSection extends StatelessWidget {
  const PortfolioAboutSection({
    super.key,
    required this.controller,
    required this.content,
  });

  final ScrollController controller;
  final PortfolioData content;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScrollReveal(
          controller: controller,
          delay: const Duration(milliseconds: 120),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final body = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final paragraph in content.aboutParagraphs) ...[
                    KoreanText(
                      paragraph,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 14),
                  ],
                ],
              );

              final path = content.profileImage.trim();
              if (path.isEmpty) return body;

              final profile = PortfolioImage(
                asset: path,
                semanticLabel: content.name,
                fallbackLabel: content.labels.profilePlaceholder,
                semanticsSuffix: content.labels.placeholderSuffix,
                width: 180,
                height: 220,
              );
              if (constraints.maxWidth < 760) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [profile, const SizedBox(height: 28), body],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  profile,
                  const SizedBox(width: 56),
                  Expanded(child: body),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
