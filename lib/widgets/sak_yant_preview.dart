import 'package:material_ui/material_ui.dart';
import '../data/game_content_th.dart';
import '../theme/market_theme.dart';
import 'image_lightbox.dart';
import 'section_header.dart';

/// ส่วนแสดงระบบสักยันต์ 5 สำนัก 50 ลาย พร้อมตัวอย่างหน้าจอ UI แบบโต้ตอบได้
class SakYantPreviewSection extends StatefulWidget {
  const SakYantPreviewSection({super.key});

  @override
  State<SakYantPreviewSection> createState() => _SakYantPreviewSectionState();
}

class _SakYantPreviewSectionState extends State<SakYantPreviewSection> {
  int _selectedSlotIndex = 3; // 3 หลังส่วนบน (ค่าที่ไฮไลต์ในวิดีโอ)
  int _selectedTierIndex = 0; // ระดับ 1
  int _selectedYantIndex = 0; // ยันต์ตะกรุดโทน

  void _showUnrevealedSchoolsDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        backgroundColor: MarketColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: MarketColors.primaryAccent),
        ),
        title: const Text('สำนักสักยันต์ทั้งหมด 5 สำนัก'),
        content: const Text(
          'ในวิดีโอตัวอย่างเปิดเผยรายละเอียดของสำนัก «สายเขาใต้» แล้ว\n\n'
          'ส่วนอีก 4 สำนักยังไม่เปิดเผยชื่อในตัวอย่าง — รอติดตามข้อมูลฉบับเต็มเร็วๆ นี้',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('ปิด'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isWide =
        MediaQuery.sizeOf(context).width >= MarketTheme.desktopBreakpoint;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionHeader(
          eyebrow: 'SAK YANT PROGRESSION SYSTEM',
          title: GameContentTh.sakYantHeading,
          subtitle:
              'เสริมพลังให้ฮีโร่ด้วยอักขระยันต์จาก 5 สำนัก 50 ลาย เลือกจุดสักบนร่างกายและระดับยันต์ให้เข้ากับตำแหน่งยืนในตลาด — กดสำรวจตัวอย่าง UI ด้านล่างได้ทันที',
          accentColor: MarketColors.secondaryHighlight,
        ),
        const SizedBox(height: 24),
        if (isWide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(flex: 6, child: _buildInteractiveUiCard(context)),
              const SizedBox(width: 24),
              const Expanded(
                flex: 5,
                child: FramedGameImage(
                  assetPath: 'assets/images/sakyant_ui.jpg',
                  badgeText: 'ภาพจริงจากตัวอย่าง 00:50',
                  caption:
                      'หน้าจอสักยันต์จริงในเกม: สายเขาใต้ — รปภ.ตอง เลเวล 30 — ยันต์ตะกรุดโทน',
                  accentColor: MarketColors.secondaryHighlight,
                ),
              ),
            ],
          )
        else
          Column(
            children: <Widget>[
              _buildInteractiveUiCard(context),
              const SizedBox(height: 20),
              const FramedGameImage(
                assetPath: 'assets/images/sakyant_ui.jpg',
                badgeText: 'ภาพจริงจากตัวอย่าง 00:50',
                caption:
                    'หน้าจอสักยันต์จริงในเกม: สายเขาใต้ — รปภ.ตอง เลเวล 30 — ยันต์ตะกรุดโทน',
                accentColor: MarketColors.secondaryHighlight,
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildInteractiveUiCard(BuildContext context) {
    final SakYantBodySlot activeSlot =
        GameContentTh.sakYantBodySlots[_selectedSlotIndex];
    final SakYantEntry activeYant =
        GameContentTh.sakYantLevel1Entries[_selectedYantIndex];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: MarketColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: MarketColors.secondaryHighlight.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // แถบหัวฮีโร่ตามที่ปรากฏจริงในวิดีโอ
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: MarketColors.background.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: MarketColors.primaryAccent.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              children: <Widget>[
                Text(
                  GameContentTh.sakYantHeroLabel,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: MarketColors.secondaryText,
                      ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    GameContentTh.sakYantHeroSelector,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: MarketColors.secondaryHighlight,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // สำนักสายเขาใต้ + ปุ่มสำนักอื่น
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: MarketColors.elevatedSurface.withValues(alpha: 0.65),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        GameContentTh.sakYantSchoolName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: MarketColors.secondaryHighlight,
                            ),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _showUnrevealedSchoolsDialog(context),
                      icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                      label: const Text('สำนักอื่น'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: MarketColors.primaryText,
                        side: const BorderSide(
                          color: MarketColors.primaryAccent,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  GameContentTh.sakYantSchoolFit,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: MarketColors.primaryText,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'หมายเหตุ: ${GameContentTh.sakYantUnrevealedNote}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: MarketColors.atmosphericAccent,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // แผนภาพจุดสักบนร่างกายแบบกดเลือกได้
          Text(
            'ตำแหน่งจุดสักบนร่างกาย (กดเลือกเพื่อดูรายละเอียด)',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List<Widget>.generate(
              GameContentTh.sakYantBodySlots.length,
              (int index) {
                final SakYantBodySlot slot =
                    GameContentTh.sakYantBodySlots[index];
                final bool selected = index == _selectedSlotIndex;
                return ChoiceChip(
                  selected: selected,
                  onSelected: (_) {
                    setState(() {
                      _selectedSlotIndex = index;
                    });
                  },
                  selectedColor:
                      MarketColors.primaryAccent.withValues(alpha: 0.25),
                  backgroundColor: MarketColors.background,
                  side: BorderSide(
                    color: selected
                        ? MarketColors.secondaryHighlight
                        : MarketColors.secondaryText.withValues(alpha: 0.35),
                  ),
                  label: Text(
                    slot.label,
                    style: TextStyle(
                      color: selected
                          ? MarketColors.secondaryHighlight
                          : MarketColors.primaryText,
                      fontWeight:
                          selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${activeSlot.label}: ${activeSlot.detail}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MarketColors.secondaryText,
                ),
          ),
          const SizedBox(height: 18),

          // แท็บระดับยันต์ 4 ขั้น
          Text(
            'ระดับลายยันต์',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List<Widget>.generate(
              GameContentTh.sakYantTiers.length,
              (int index) {
                final String tierLabel = GameContentTh.sakYantTiers[index];
                final bool selected = index == _selectedTierIndex;
                return ChoiceChip(
                  selected: selected,
                  onSelected: (_) {
                    setState(() {
                      _selectedTierIndex = index;
                    });
                  },
                  selectedColor:
                      MarketColors.secondaryHighlight.withValues(alpha: 0.22),
                  backgroundColor: MarketColors.background,
                  side: BorderSide(
                    color: selected
                        ? MarketColors.secondaryHighlight
                        : MarketColors.secondaryText.withValues(alpha: 0.35),
                  ),
                  label: Text(
                    tierLabel,
                    style: TextStyle(
                      color: selected
                          ? MarketColors.secondaryHighlight
                          : MarketColors.primaryText,
                      fontWeight:
                          selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          if (_selectedTierIndex == 0) ...<Widget>[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List<Widget>.generate(
                GameContentTh.sakYantLevel1Entries.length,
                (int index) {
                  final SakYantEntry entry =
                      GameContentTh.sakYantLevel1Entries[index];
                  final bool selected = index == _selectedYantIndex;
                  return InkWell(
                    onTap: () {
                      setState(() {
                        _selectedYantIndex = index;
                      });
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? MarketColors.primaryAccent.withValues(alpha: 0.2)
                            : MarketColors.background,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? MarketColors.secondaryHighlight
                              : MarketColors.secondaryText
                                  .withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        entry.name,
                        style: TextStyle(
                          color: selected
                              ? MarketColors.secondaryHighlight
                              : MarketColors.primaryText,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: MarketColors.background.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: MarketColors.primaryAccent.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Text(
                        activeYant.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: MarketColors.secondaryHighlight,
                            ),
                      ),
                      _PillBadge(
                        text: activeYant.status,
                        color: MarketColors.spiritAccent,
                      ),
                      _PillBadge(
                        text: 'ค่าสัก ${activeYant.cost}',
                        color: MarketColors.primaryAccent,
                      ),
                      _PillBadge(
                        text: activeYant.powerLevel,
                        color: MarketColors.atmosphericAccent,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    activeYant.loreNote,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ] else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: MarketColors.background.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: MarketColors.secondaryText.withValues(alpha: 0.25),
                ),
              ),
              child: Text(
                'แท็บ «${GameContentTh.sakYantTiers[_selectedTierIndex]}» เป็นส่วนหนึ่งของลายยันต์ 50 ลายจาก 5 สำนัก ซึ่งยังไม่แสดงรายละเอียดรายลายในวิดีโอตัวอย่าง',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
        ],
      ),
    );
  }
}

class _PillBadge extends StatelessWidget {
  const _PillBadge({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
