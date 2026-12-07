import 'package:material_ui/material_ui.dart';
import '../data/game_content_th.dart';
import '../theme/market_theme.dart';
import 'image_lightbox.dart';
import 'section_header.dart';

/// ส่วนแสดงระบบ Roguelite ทั้ง 3 เสาหลัก: จั่วไพ่ของคืนนี้, ต้นบารมี, และระบบกรรม
class RogueliteShowcaseSection extends StatefulWidget {
  const RogueliteShowcaseSection({super.key});

  @override
  State<RogueliteShowcaseSection> createState() =>
      _RogueliteShowcaseSectionState();
}

class _RogueliteShowcaseSectionState extends State<RogueliteShowcaseSection> {
  int _selectedPillarIndex = 0;
  int _selectedMeritCatIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionHeader(
          eyebrow: 'ROGUELITE PROGRESSION',
          title: GameContentTh.rogueliteHeading,
          subtitle:
              'ทุกรอบการเล่นเต็มไปด้วยการตัดสินใจ: จั่วไพ่กำหนดโชคชะตาของคืนนี้ สะสมแต้มบารมีปลดล็อกพลังถาวร และท้าทายระดับกรรมที่ไต่ระดับความโหดขึ้นเรื่อยๆ',
          accentColor: MarketColors.spiritAccent,
        ),
        const SizedBox(height: 22),

        // แถบเลือกดู 3 เสาหลัก (บนหน้าจอแคบกดสลับแท็บได้สะดวก)
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: <Widget>[
            _PillarChip(
              index: 0,
              selected: _selectedPillarIndex == 0,
              icon: Icons.style_rounded,
              label: '1. ${GameContentTh.fateHeader}',
              onTap: () => setState(() => _selectedPillarIndex = 0),
            ),
            _PillarChip(
              index: 1,
              selected: _selectedPillarIndex == 1,
              icon: Icons.account_tree_rounded,
              label: '2. ${GameContentTh.meritHeader}',
              onTap: () => setState(() => _selectedPillarIndex = 1),
            ),
            _PillarChip(
              index: 2,
              selected: _selectedPillarIndex == 2,
              icon: Icons.whatshot_rounded,
              label: '3. ${GameContentTh.karmaHeader}',
              onTap: () => setState(() => _selectedPillarIndex = 2),
            ),
          ],
        ),
        const SizedBox(height: 20),

        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool isWide =
                constraints.maxWidth >= MarketTheme.desktopBreakpoint;
            final Widget activeDetail = switch (_selectedPillarIndex) {
              0 => _buildFateCardsPanel(context),
              1 => _buildMeritTreePanel(context),
              _ => _buildKarmaPanel(context),
            };

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(flex: 6, child: activeDetail),
                  const SizedBox(width: 24),
                  const Expanded(
                    flex: 5,
                    child: FramedGameImage(
                      assetPath: 'assets/images/roguelite.jpg',
                      badgeText: 'ภาพจริงจากตัวอย่าง 01:08',
                      caption:
                          'หน้าจอ «จั่วไพ่ของคืนนี้» (เลือกแล้ว 2 จาก 2): ไพ่ «ไฟกะพริบ» และ «พ่อค้าส่งใจดี»',
                      accentColor: MarketColors.spiritAccent,
                    ),
                  ),
                ],
              );
            }
            return Column(
              children: <Widget>[
                activeDetail,
                const SizedBox(height: 20),
                const FramedGameImage(
                  assetPath: 'assets/images/roguelite.jpg',
                  badgeText: 'ภาพจริงจากตัวอย่าง 01:08',
                  caption:
                      'หน้าจอ «จั่วไพ่ของคืนนี้» (เลือกแล้ว 2 จาก 2): ไพ่ «ไฟกะพริบ» และ «พ่อค้าส่งใจดี»',
                  accentColor: MarketColors.spiritAccent,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),

        // สรุป 3 เสาหลักแบบ 3 คอลัมน์ด้านล่างเพื่อให้เห็นภาพรวมพร้อมกันทุกเสา
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final int cols = constraints.maxWidth >= MarketTheme.desktopBreakpoint
                ? 3
                : (constraints.maxWidth >= MarketTheme.tabletBreakpoint ? 2 : 1);
            final double cardWidth = cols == 1
                ? constraints.maxWidth
                : (constraints.maxWidth - (16 * (cols - 1))) / cols;

            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: <Widget>[
                SizedBox(
                  width: cardWidth,
                  child: _SummaryPillarCard(
                    title: GameContentTh.fateHeader,
                    subtitle: GameContentTh.fateSubtitle,
                    bullets: const <String>[
                      'ไฟกะพริบ (ลางร้ายเบา - คืนนี้ ความกล้าของลูกค้า -10%)',
                      'พ่อค้าส่งใจดี (หายาก - ตลอดรอบนี้ ยอดขายร้านค้า +10%)',
                    ],
                    accent: MarketColors.secondaryHighlight,
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _SummaryPillarCard(
                    title: GameContentTh.meritHeader,
                    subtitle: GameContentTh.meritPointsLabel,
                    bullets: const <String>[
                      'หมวดหมู่: พื้นฐาน • กลุ่ม ก • กลุ่ม ข • กลุ่ม ค',
                      'ตัวอย่างโหนด: หีบมรดกใหญ่ (ตลาด | ขั้น 2 จาก 2)',
                    ],
                    accent: MarketColors.spiritAccent,
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _SummaryPillarCard(
                    title: GameContentTh.karmaHeader,
                    subtitle: GameContentTh.karmaGoal,
                    bullets: GameContentTh.karmaModifiers,
                    accent: MarketColors.bossAccent,
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildFateCardsPanel(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: MarketColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: MarketColors.secondaryHighlight.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(
                Icons.style_rounded,
                color: MarketColors.secondaryHighlight,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  GameContentTh.fateHeader,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: MarketColors.secondaryHighlight,
                      ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: MarketColors.primaryAccent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  GameContentTh.fateSubtitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: MarketColors.secondaryHighlight,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final int cols = constraints.maxWidth >= 520 ? 3 : 2;
              final double itemW =
                  (constraints.maxWidth - (10 * (cols - 1))) / cols;
              return Wrap(
                spacing: 10,
                runSpacing: 10,
                children: GameContentTh.fateCards.map((FateCardItem card) {
                  final Color borderColor = card.revealed
                      ? (card.isPositive
                          ? MarketColors.spiritAccent
                          : MarketColors.bossAccent)
                      : MarketColors.secondaryText.withValues(alpha: 0.25);

                  return Container(
                    width: itemW,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: card.revealed
                          ? MarketColors.background.withValues(alpha: 0.85)
                          : MarketColors.elevatedSurface.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Text(
                              '#${card.slotNumber}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: card.revealed
                                    ? MarketColors.secondaryHighlight
                                    : MarketColors.secondaryText,
                              ),
                            ),
                            const Spacer(),
                            Icon(
                              card.revealed
                                  ? Icons.visibility_rounded
                                  : Icons.help_outline_rounded,
                              size: 16,
                              color: card.revealed
                                  ? borderColor
                                  : MarketColors.secondaryText,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          card.title,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: card.revealed
                                        ? MarketColors.primaryText
                                        : MarketColors.secondaryText,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          card.effectLine,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: card.revealed
                                        ? (card.isPositive
                                            ? MarketColors.spiritAccent
                                            : const Color(0xFFFCA5A5))
                                        : MarketColors.secondaryText,
                                  ),
                        ),
                      ],
                    ),
                  );
                }).toList(growable: false),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMeritTreePanel(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: MarketColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: MarketColors.spiritAccent.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(
                Icons.account_tree_rounded,
                color: MarketColors.spiritAccent,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  GameContentTh.meritHeader,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: MarketColors.spiritAccent,
                      ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: MarketColors.spiritAccent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  GameContentTh.meritPointsLabel,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: MarketColors.spiritAccent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List<Widget>.generate(
              GameContentTh.meritCategories.length,
              (int index) {
                final bool selected = index == _selectedMeritCatIndex;
                return ChoiceChip(
                  selected: selected,
                  onSelected: (_) =>
                      setState(() => _selectedMeritCatIndex = index),
                  selectedColor:
                      MarketColors.spiritAccent.withValues(alpha: 0.2),
                  backgroundColor: MarketColors.background,
                  side: BorderSide(
                    color: selected
                        ? MarketColors.spiritAccent
                        : MarketColors.secondaryText.withValues(alpha: 0.3),
                  ),
                  label: Text(
                    GameContentTh.meritCategories[index],
                    style: TextStyle(
                      color: selected
                          ? MarketColors.spiritAccent
                          : MarketColors.primaryText,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: MarketColors.background.withValues(alpha: 0.78),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: MarketColors.spiritAccent.withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'ตัวอย่างโหนดอัปเกรดถาวรในหมวด «${GameContentTh.meritCategories[_selectedMeritCatIndex]}»',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: MarketColors.secondaryText,
                      ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.inventory_2_rounded,
                      color: MarketColors.secondaryHighlight,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        GameContentTh.meritSampleNodeTitle,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: MarketColors.secondaryHighlight,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  GameContentTh.meritSampleNodeMeta,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: MarketColors.spiritAccent,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKarmaPanel(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: MarketColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: MarketColors.bossAccent.withValues(alpha: 0.55),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(
                Icons.whatshot_rounded,
                color: MarketColors.bossAccent,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  GameContentTh.karmaHeader,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: const Color(0xFFFCA5A5),
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: MarketColors.bossAccent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: MarketColors.bossAccent.withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.flag_rounded,
                  color: MarketColors.secondaryHighlight,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'เป้าหมาย: ${GameContentTh.karmaGoal}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: MarketColors.primaryText,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...GameContentTh.karmaModifiers.map(
            (String mod) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Icon(
                    Icons.arrow_right_rounded,
                    color: MarketColors.bossAccent,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      mod,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: MarketColors.primaryText,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PillarChip extends StatelessWidget {
  const _PillarChip({
    required this.index,
    required this.selected,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final int index;
  final bool selected;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => onTap(),
      avatar: Icon(
        icon,
        size: 18,
        color: selected
            ? MarketColors.secondaryHighlight
            : MarketColors.secondaryText,
      ),
      selectedColor: MarketColors.spiritAccent.withValues(alpha: 0.2),
      backgroundColor: MarketColors.surface,
      side: BorderSide(
        color: selected
            ? MarketColors.spiritAccent
            : MarketColors.secondaryText.withValues(alpha: 0.3),
      ),
      label: Text(
        label,
        style: TextStyle(
          color: selected
              ? MarketColors.secondaryHighlight
              : MarketColors.primaryText,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}

class _SummaryPillarCard extends StatelessWidget {
  const _SummaryPillarCard({
    required this.title,
    required this.subtitle,
    required this.bullets,
    required this.accent,
  });

  final String title;
  final String subtitle;
  final List<String> bullets;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: MarketColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withValues(alpha: 0.38)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: accent,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MarketColors.secondaryHighlight,
                ),
          ),
          const SizedBox(height: 10),
          ...bullets.map(
            (String item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('• ', style: TextStyle(color: accent)),
                  Expanded(
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: MarketColors.primaryText,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
