import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../config/app_config.dart';
import '../data/game_content_th.dart';
import '../theme/market_theme.dart';

/// โลโก้สตูดิโอ Crooked Lantern (แสดงรูปจาก AppConfig หากตั้งค่าแล้ว มิฉะนั้นแสดงไอคอนโคมไฟเอียงคู่ชื่อสตูดิโอ)
class StudioLogoBadge extends StatelessWidget {
  const StudioLogoBadge({
    super.key,
    this.compact = false,
    this.showSubLabel = true,
  });

  final bool compact;
  final bool showSubLabel;

  @override
  Widget build(BuildContext context) {
    final bool hasLogoAsset = AppConfig.isConfigured(
      AppConfig.studioLogoAsset,
      kind: ConfigKind.asset,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (hasLogoAsset)
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              AppConfig.studioLogoAsset,
              height: compact ? 32 : 44,
              fit: BoxFit.contain,
            ),
          )
        else
          _CrookedLanternMark(size: compact ? 34 : 44),
        SizedBox(width: compact ? 10 : 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                GameContentTh.studioName,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: MarketColors.secondaryHighlight,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
              ),
              if (showSubLabel)
                Text(
                  GameContentTh.studioSubLabel,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 10.5,
                        color: MarketColors.secondaryText,
                        letterSpacing: 1.1,
                      ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CrookedLanternMark extends StatelessWidget {
  const _CrookedLanternMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: MarketColors.elevatedSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: MarketColors.primaryAccent.withValues(alpha: 0.55),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: MarketColors.primaryAccent.withValues(alpha: 0.25),
            blurRadius: 14,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Center(
        child: Transform.rotate(
          angle: -10 * math.pi / 180,
          child: Icon(
            Icons.lightbulb_outline_rounded,
            size: size * 0.58,
            color: MarketColors.secondaryHighlight,
          ),
        ),
      ),
    );
  }
}
