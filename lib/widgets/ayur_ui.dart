import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Section heading with a leaf badge, serif title and optional subtitle.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.icon = Icons.spa,
  });

  @override
  Widget build(BuildContext context) {
    final headingStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
          color: AppColors.primaryDark,
          fontSize: 20,
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: AppColors.saffronLight,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: AppColors.saffron),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(title, style: headingStyle)),
          ],
        ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(left: 40, top: 2),
            child: Text(
              subtitle!,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
            ),
          ),
        const Padding(
          padding: EdgeInsets.only(left: 40, top: 8),
          child: OrnamentDivider(width: 80),
        ),
      ],
    );
  }
}

/// A thin saffron line that fades out, with a small leaf in front.
class OrnamentDivider extends StatelessWidget {
  final double width;

  const OrnamentDivider({super.key, this.width = 120});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Row(
        children: [
          const Icon(Icons.eco, size: 12, color: AppColors.saffron),
          const SizedBox(width: 4),
          Expanded(
            child: Container(
              height: 2,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                gradient: LinearGradient(
                  colors: [
                    AppColors.saffron,
                    AppColors.saffron.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Parchment card with a sand border and a soft shadow.
class AyurCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final VoidCallback? onTap;

  const AyurCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = AppColors.surface,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.sand),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
