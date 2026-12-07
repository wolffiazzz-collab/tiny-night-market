import 'package:material_ui/material_ui.dart';
import '../data/game_content_th.dart';
import '../theme/market_theme.dart';
import 'studio_logo.dart';

/// แถบนำทางติดด้านบน (Sticky Top Navigation Bar) พร้อมปุ่ม Hamburger บนมือถือ
class MarketNavbar extends StatelessWidget {
  const MarketNavbar({
    super.key,
    required this.activeSectionId,
    required this.onSelectSection,
    required this.onOpenMobileMenu,
  });

  final String activeSectionId;
  final ValueChanged<String> onSelectSection;
  final VoidCallback onOpenMobileMenu;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool isMobile = width < MarketTheme.tabletBreakpoint;
    final bool isCompactDesktop = width < MarketTheme.desktopBreakpoint;

    return Container(
      decoration: BoxDecoration(
        color: MarketColors.background.withValues(alpha: 0.92),
        border: const Border(
          bottom: BorderSide(color: Color(0x33F5A623)),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.38),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: MarketTheme.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: <Widget>[
                  InkWell(
                    onTap: () => onSelectSection('hero'),
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const StudioLogoBadge(
                            compact: true,
                            showSubLabel: false,
                          ),
                          if (!isMobile) ...<Widget>[
                            const SizedBox(width: 10),
                            Container(
                              height: 18,
                              width: 1,
                              color: MarketColors.secondaryText
                                  .withValues(alpha: 0.3),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              GameContentTh.gameTitleTh,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: MarketColors.primaryText,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (isMobile) ...<Widget>[
                    const Spacer(),
                    IconButton(
                      tooltip: 'เปิดเมนูนำทาง',
                      onPressed: onOpenMobileMenu,
                      icon: const Icon(
                        Icons.menu_rounded,
                        color: MarketColors.secondaryHighlight,
                      ),
                    ),
                  ] else ...<Widget>[
                    const SizedBox(width: 16),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: GameContentTh.sections
                                .map((NavSectionItem item) {
                              final bool isActive = item.id == activeSectionId;
                              return Padding(
                                padding: const EdgeInsets.only(left: 2),
                                child: TextButton(
                                  onPressed: () => onSelectSection(item.id),
                                  style: TextButton.styleFrom(
                                    foregroundColor: isActive
                                        ? MarketColors.secondaryHighlight
                                        : MarketColors.primaryText,
                                    backgroundColor: isActive
                                        ? MarketColors.primaryAccent
                                            .withValues(alpha: 0.16)
                                        : Colors.transparent,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: isCompactDesktop ? 8 : 10,
                                      vertical: 8,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      side: BorderSide(
                                        color: isActive
                                            ? MarketColors.primaryAccent
                                                .withValues(alpha: 0.6)
                                            : Colors.transparent,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    isCompactDesktop
                                        ? item.shortLabel
                                        : item.label,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: isActive
                                              ? MarketColors.secondaryHighlight
                                              : MarketColors.primaryText,
                                          fontWeight: isActive
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                        ),
                                  ),
                                ),
                              );
                            }).toList(growable: false),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// เมนู Drawer สำหรับหน้าจอมือถือ (< 600px)
class MarketMobileDrawer extends StatelessWidget {
  const MarketMobileDrawer({
    super.key,
    required this.activeSectionId,
    required this.onSelectSection,
  });

  final String activeSectionId;
  final ValueChanged<String> onSelectSection;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: MarketColors.background,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: MarketColors.surface,
                border: Border(
                  bottom: BorderSide(color: Color(0x33F5A623)),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const StudioLogoBadge(compact: true),
                  const SizedBox(height: 12),
                  Text(
                    '${GameContentTh.gameTitleTh} (${GameContentTh.gameTitleEn})',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: MarketColors.primaryText,
                        ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 12),
                itemCount: GameContentTh.sections.length,
                itemBuilder: (BuildContext context, int index) {
                  final NavSectionItem item = GameContentTh.sections[index];
                  final bool isActive = item.id == activeSectionId;
                  return ListTile(
                    selected: isActive,
                    selectedTileColor:
                        MarketColors.primaryAccent.withValues(alpha: 0.14),
                    leading: CircleAvatar(
                      radius: 14,
                      backgroundColor: isActive
                          ? MarketColors.primaryAccent
                          : MarketColors.elevatedSurface,
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: isActive
                              ? const Color(0xFF1A1205)
                              : MarketColors.secondaryText,
                        ),
                      ),
                    ),
                    title: Text(
                      item.label,
                      style: TextStyle(
                        color: isActive
                            ? MarketColors.secondaryHighlight
                            : MarketColors.primaryText,
                        fontWeight:
                            isActive ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      onSelectSection(item.id);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
