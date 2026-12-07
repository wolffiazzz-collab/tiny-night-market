import 'package:material_ui/material_ui.dart';
import '../theme/market_theme.dart';

/// ส่วนหัวมาตรฐานของแต่ละ Section บนหน้า Landing Page
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.accentColor = MarketColors.primaryAccent,
    this.centered = false,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final Color accentColor;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final CrossAxisAlignment alignment =
        centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final TextAlign textAlign = centered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: alignment,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: accentColor.withValues(alpha: 0.45)),
          ),
          child: Text(
            eyebrow,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          textAlign: textAlign,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: MarketColors.primaryText,
              ),
        ),
        if (subtitle != null) ...<Widget>[
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Text(
              subtitle!,
              textAlign: textAlign,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: MarketColors.secondaryText,
                  ),
            ),
          ),
        ],
      ],
    );
  }
}
