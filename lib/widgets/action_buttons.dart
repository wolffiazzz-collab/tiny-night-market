import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/app_config.dart';
import '../data/game_content_th.dart';
import '../theme/market_theme.dart';

/// ปุ่มลิงก์ภายนอกที่มีตัวป้องกัน Placeholder (ไม่เรียก launchUrl เมื่อยังไม่ตั้งค่าลิงก์จริง)
class SafeExternalLinkButton extends StatelessWidget {
  const SafeExternalLinkButton({
    super.key,
    required this.label,
    required this.value,
    required this.kind,
    required this.icon,
    this.isPrimary = false,
    this.compact = false,
  });

  final String label;
  final String value;
  final ConfigKind kind;
  final IconData icon;
  final bool isPrimary;
  final bool compact;

  bool get _isConfigured => AppConfig.isConfigured(value, kind: kind);

  Future<void> _handlePressed(BuildContext context) async {
    if (!_isConfigured) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Row(
              children: <Widget>[
                const Icon(
                  Icons.info_outline_rounded,
                  color: MarketColors.secondaryHighlight,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    '$label: ${GameContentTh.placeholderSnackBarMessage}',
                  ),
                ),
              ],
            ),
          ),
        );
      return;
    }

    final Uri? uri = kind == ConfigKind.email
        ? Uri(scheme: 'mailto', path: value.trim())
        : Uri.tryParse(value.trim());

    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  }

  @override
  Widget build(BuildContext context) {
    final String tooltipText = _isConfigured
        ? label
        : '$label (${GameContentTh.releaseFallback} — ยังไม่เปิดลิงก์)';

    final EdgeInsets padding = compact
        ? const EdgeInsets.symmetric(horizontal: 14, vertical: 11)
        : const EdgeInsets.symmetric(horizontal: 18, vertical: 14);

    if (isPrimary) {
      return Tooltip(
        message: tooltipText,
        child: FilledButton.icon(
          onPressed: () => _handlePressed(context),
          icon: Icon(icon, size: 18),
          label: Text(label),
          style: FilledButton.styleFrom(
            backgroundColor: _isConfigured
                ? MarketColors.primaryAccent
                : MarketColors.elevatedSurface,
            foregroundColor: _isConfigured
                ? const Color(0xFF1A1205)
                : MarketColors.secondaryText,
            padding: padding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: _isConfigured
                    ? MarketColors.secondaryHighlight
                    : MarketColors.secondaryText.withValues(alpha: 0.35),
              ),
            ),
          ),
        ),
      );
    }

    return Tooltip(
      message: tooltipText,
      child: OutlinedButton.icon(
        onPressed: () => _handlePressed(context),
        icon: Icon(
          icon,
          size: 18,
          color: _isConfigured
              ? MarketColors.secondaryHighlight
              : MarketColors.secondaryText.withValues(alpha: 0.8),
        ),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _isConfigured
                      ? MarketColors.primaryText
                      : MarketColors.secondaryText,
                ),
              ),
            ),
            if (!_isConfigured) ...<Widget>[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: MarketColors.background.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: MarketColors.primaryAccent.withValues(alpha: 0.3),
                  ),
                ),
                child: const Text(
                  'เร็วๆ นี้',
                  style: TextStyle(
                    fontSize: 10.5,
                    color: MarketColors.secondaryHighlight,
                  ),
                ),
              ),
            ],
          ],
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: _isConfigured
              ? MarketColors.surface
              : MarketColors.surface.withValues(alpha: 0.55),
          padding: padding,
          side: BorderSide(
            color: _isConfigured
                ? MarketColors.primaryAccent.withValues(alpha: 0.7)
                : MarketColors.secondaryText.withValues(alpha: 0.28),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
