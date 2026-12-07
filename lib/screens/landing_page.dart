import 'package:material_ui/material_ui.dart';
import '../config/app_config.dart';
import '../data/game_content_th.dart';
import '../theme/market_theme.dart';
import '../widgets/action_buttons.dart';
import '../widgets/image_lightbox.dart';
import '../widgets/navbar.dart';
import '../widgets/roguelite_showcase.dart';
import '../widgets/sak_yant_preview.dart';
import '../widgets/section_header.dart';
import '../widgets/studio_logo.dart';
import '../widgets/trailer_player_section.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  final Map<String, GlobalKey> _sectionKeys = <String, GlobalKey>{
    for (final NavSectionItem item in GameContentTh.sections)
      item.id: GlobalKey(),
  };

  late final AnimationController _lanternController;
  String _activeSectionId = 'hero';

  @override
  void initState() {
    super.initState();
    _lanternController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _scrollController.addListener(_updateActiveSectionOnScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateActiveSectionOnScroll);
    _scrollController.dispose();
    _lanternController.dispose();
    super.dispose();
  }

  void _updateActiveSectionOnScroll() {
    String current = _activeSectionId;
    for (final NavSectionItem item in GameContentTh.sections) {
      final BuildContext? ctx = _sectionKeys[item.id]?.currentContext;
      if (ctx == null) continue;
      final RenderObject? ro = ctx.findRenderObject();
      if (ro is RenderBox && ro.hasSize) {
        final double dy = ro.localToGlobal(Offset.zero).dy;
        if (dy <= 180) {
          current = item.id;
        }
      }
    }
    if (current != _activeSectionId && mounted) {
      setState(() {
        _activeSectionId = current;
      });
    }
  }

  Future<void> _scrollToSection(String id) async {
    final BuildContext? targetCtx = _sectionKeys[id]?.currentContext;
    if (targetCtx == null) return;
    setState(() {
      _activeSectionId = id;
    });
    await Scrollable.ensureVisible(
      targetCtx,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeInOutCubic,
      alignment: 0.04,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: MarketMobileDrawer(
        activeSectionId: _activeSectionId,
        onSelectSection: _scrollToSection,
      ),
      body: Column(
        children: <Widget>[
          MarketNavbar(
            activeSectionId: _activeSectionId,
            onSelectSection: _scrollToSection,
            onOpenMobileMenu: () => _scaffoldKey.currentState?.openEndDrawer(),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  KeyedSubtree(
                    key: _sectionKeys['hero'],
                    child: _buildHeroSection(context),
                  ),
                  _SectionContainer(
                    sectionKey: _sectionKeys['trailer'],
                    child: const TrailerPlayerSection(),
                  ),
                  _SectionContainer(
                    sectionKey: _sectionKeys['market'],
                    alternateBg: true,
                    child: _buildMarketSection(context),
                  ),
                  _SectionContainer(
                    sectionKey: _sectionKeys['heroes'],
                    child: _buildHeroesSection(context),
                  ),
                  _SectionContainer(
                    sectionKey: _sectionKeys['sakyant'],
                    alternateBg: true,
                    child: const SakYantPreviewSection(),
                  ),
                  _SectionContainer(
                    sectionKey: _sectionKeys['bosses'],
                    bossTint: true,
                    child: _buildBossSection(context),
                  ),
                  _SectionContainer(
                    sectionKey: _sectionKeys['roguelite'],
                    alternateBg: true,
                    child: const RogueliteShowcaseSection(),
                  ),
                  _SectionContainer(
                    sectionKey: _sectionKeys['studio'],
                    child: _buildStudioSection(context),
                  ),
                  _buildFooter(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final double minHeroHeight = (size.height - 72).clamp(560.0, 840.0);
    final bool isMobile = size.width < MarketTheme.tabletBreakpoint;
    final bool hasKeyArt = AppConfig.isConfigured(
      AppConfig.heroKeyArtAsset,
      kind: ConfigKind.asset,
    );

    final String releaseText = AppConfig.textOrFallback(
      AppConfig.releaseDateText,
      GameContentTh.releaseFallback,
    );
    final String priceText = AppConfig.textOrFallback(
      AppConfig.priceText,
      GameContentTh.priceFallback,
    );

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: minHeroHeight),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: hasKeyArt
                ? Image.asset(
                    AppConfig.heroKeyArtAsset,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  )
                : Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          Color(0xFF103042),
                          MarketColors.background,
                        ],
                      ),
                    ),
                  ),
          ),
          // ไล่เฉดมืดทับภาพเพื่อให้อ่านข้อความภาษาไทยได้คมชัด
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    MarketColors.background.withValues(alpha: 0.72),
                    MarketColors.background.withValues(alpha: 0.56),
                    MarketColors.background.withValues(alpha: 0.96),
                  ],
                  stops: const <double>[0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),
          // แสงโคมไฟอุ่นขยับนุ่มๆ เหนือฉากตลาด
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _lanternController,
              builder: (BuildContext context, _) {
                final double t = _lanternController.value;
                return IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment(0.0, -0.15 + (t * 0.05)),
                        radius: 0.95,
                        colors: <Color>[
                          MarketColors.primaryAccent
                              .withValues(alpha: 0.14 + (t * 0.08)),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: MarketTheme.maxContentWidth,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 32,
                  vertical: isMobile ? 48 : 72,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const StudioLogoBadge(),
                    const SizedBox(height: 22),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: MarketColors.background.withValues(alpha: 0.78),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: MarketColors.atmosphericAccent
                              .withValues(alpha: 0.65),
                        ),
                      ),
                      child: Text(
                        GameContentTh.openingHook,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: MarketColors.atmosphericAccent,
                            ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      '«${GameContentTh.gameTitleTh}»',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: isMobile ? 42 : 60,
                            color: MarketColors.secondaryHighlight,
                            shadows: <Shadow>[
                              Shadow(
                                color: Colors.black.withValues(alpha: 0.85),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      GameContentTh.gameTitleEn,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: MarketColors.primaryText,
                            letterSpacing: 0.5,
                          ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      '«${GameContentTh.mainTagline}»',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: MarketColors.primaryAccent,
                          ),
                    ),
                    const SizedBox(height: 14),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 700),
                      child: Text(
                        'เกมบริหารตลาดกลางคืนสไตล์ไทย 3D Isometric สยองขวัญปนอารมณ์ขัน: '
                        'หัวค่ำเปิดร้าน 65 แบบสร้างรายได้ ตกดึกจ้างฮีโร่ 8 คนและสักยันต์ 5 สำนัก 50 ลาย '
                        'เพื่อต้านทานกองทัพผีและบอสทศกัณฐ์ทุก 10 คืน',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: MarketColors.primaryText,
                            ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: <Widget>[
                        _HeroMetaTag(
                          icon: Icons.event_available_rounded,
                          label: 'กำหนดการ: $releaseText',
                        ),
                        _HeroMetaTag(
                          icon: Icons.sell_outlined,
                          label: 'ราคา: $priceText',
                        ),
                        const _HeroMetaTag(
                          icon: Icons.desktop_windows_rounded,
                          label: 'Windows 64-bit',
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: <Widget>[
                        FilledButton.icon(
                          onPressed: () => _scrollToSection('trailer'),
                          icon: const Icon(Icons.play_circle_filled_rounded),
                          label: const Text('ชมตัวอย่างเกม'),
                          style: FilledButton.styleFrom(
                            backgroundColor: MarketColors.primaryAccent,
                            foregroundColor: const Color(0xFF1A1205),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SafeExternalLinkButton(
                          label: 'Wishlist บน Steam',
                          value: AppConfig.steamUrl,
                          kind: ConfigKind.url,
                          icon: Icons.favorite_border_rounded,
                        ),
                        const SafeExternalLinkButton(
                          label: 'ดูหน้า itch.io',
                          value: AppConfig.itchUrl,
                          kind: ConfigKind.url,
                          icon: Icons.videogame_asset_outlined,
                        ),
                        const SafeExternalLinkButton(
                          label: 'ดาวน์โหลด Windows 64-bit',
                          value: AppConfig.directDownloadUrl,
                          kind: ConfigKind.url,
                          icon: Icons.download_rounded,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarketSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionHeader(
          eyebrow: 'DAY & DUSK MARKET MANAGEMENT',
          title: GameContentTh.marketHeading,
          subtitle: GameContentTh.marketDescription,
        ),
        const SizedBox(height: 20),

        // ตัวอย่างแถบสถานะตลาดจากในเกม
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: GameContentTh.sampleMarketHud.map((MarketStatChip chip) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: MarketColors.background.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: MarketColors.primaryAccent.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    chip.icon,
                    size: 16,
                    color: MarketColors.secondaryHighlight,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${chip.label}: ',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    chip.value,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: MarketColors.primaryText,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            );
          }).toList(growable: false),
        ),
        const SizedBox(height: 24),

        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool isWide =
                constraints.maxWidth >= MarketTheme.desktopBreakpoint;
            const Widget marketImage = FramedGameImage(
              assetPath: 'assets/images/market.jpg',
              badgeText: 'เปิดร้าน 65 แบบ • 00:14',
              caption:
                  'บรรยากาศตลาดกลางคืน 3D Isometric: ชิงช้าสวรรค์ หอถังน้ำ ซุ้มประตูวัด และแผงร้านค้าลายทาง',
            );
            const Widget molamImage = FramedGameImage(
              assetPath: 'assets/images/molam.jpg',
              badgeText: 'จัดหมอลำ คนแห่มา • 00:19',
              caption:
                  'เวทีคอนเสิร์ตหมอลำพร้อมนักร้อง ลำโพง และโน้ตดนตรีดึงดูดลูกค้าเข้าตลาด',
              accentColor: MarketColors.atmosphericAccent,
            );

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Expanded(child: marketImage),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        molamImage,
                        const SizedBox(height: 14),
                        _buildMolamAndCodeYellowCards(context),
                      ],
                    ),
                  ),
                ],
              );
            }
            return Column(
              children: <Widget>[
                marketImage,
                const SizedBox(height: 16),
                molamImage,
                const SizedBox(height: 14),
                _buildMolamAndCodeYellowCards(context),
              ],
            );
          },
        ),
        const SizedBox(height: 32),

        // ทีมผู้ช่วยประจำตลาด 5 ตัว
        Text(
          '«ทีมผู้ช่วยประจำตลาด» 5 ตัว',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: MarketColors.secondaryHighlight,
              ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool isWide =
                constraints.maxWidth >= MarketTheme.desktopBreakpoint;
            const Widget helperImage = FramedGameImage(
              assetPath: 'assets/images/helpers.jpg',
              badgeText: 'ผู้ช่วย 5 ตัว',
              caption:
                  'ทีมผู้ช่วยประจำตลาด 5 ตัว: สุนัขคาบกระดูก, ไก่โต้ง, ตุ๊กแก, แมวลายตัวอ้วน และลิง/สุนัขขนฟู',
            );
            final Widget helperGrid = _buildHelpersGrid(context);

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Expanded(flex: 5, child: helperImage),
                  const SizedBox(width: 20),
                  Expanded(flex: 6, child: helperGrid),
                ],
              );
            }
            return Column(
              children: <Widget>[
                helperImage,
                const SizedBox(height: 16),
                helperGrid,
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildMolamAndCodeYellowCards(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: MarketColors.background.withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: MarketColors.atmosphericAccent.withValues(alpha: 0.4),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                GameContentTh.molamHeading,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: MarketColors.atmosphericAccent,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                GameContentTh.molamDescription,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: MarketColors.background.withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: MarketColors.secondaryHighlight.withValues(alpha: 0.45),
            ),
          ),
          child: Row(
            children: <Widget>[
              const Icon(
                Icons.warning_amber_rounded,
                color: MarketColors.secondaryHighlight,
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      GameContentTh.codeYellowHeading,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: MarketColors.secondaryHighlight,
                          ),
                    ),
                    Text(
                      GameContentTh.codeYellowQuote,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: MarketColors.primaryText,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHelpersGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final int cols = constraints.maxWidth >= 520 ? 2 : 1;
        final double cardWidth = cols == 1
            ? constraints.maxWidth
            : (constraints.maxWidth - 12) / 2;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: GameContentTh.helpers.map((HelperCharacter helper) {
            return Container(
              width: cardWidth,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: MarketColors.background.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: MarketColors.primaryAccent.withValues(alpha: 0.35),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    helper.accentTag,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: MarketColors.primaryAccent,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    helper.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: MarketColors.primaryText,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    helper.description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            );
          }).toList(growable: false),
        );
      },
    );
  }

  Widget _buildHeroesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionHeader(
          eyebrow: 'NIGHT DEFENSE & HERO ROSTER',
          title: GameContentTh.nightHeading,
          subtitle: GameContentTh.nightAtmosphere,
          accentColor: MarketColors.atmosphericAccent,
        ),
        const SizedBox(height: 22),

        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool isWide =
                constraints.maxWidth >= MarketTheme.desktopBreakpoint;
            const Widget attackImg = FramedGameImage(
              assetPath: 'assets/images/ghost_attack.jpg',
              badgeText: 'ผีบุกตลาด! • 00:53',
              caption:
                  'การปะทะกลางตลาด: ผีมีขอบเรืองแสงและซอมบี้ผิวสีน้ำเงินบุกเข้ามาปะทะทีมฮีโร่',
              accentColor: MarketColors.atmosphericAccent,
            );
            final Widget yantraCard = Column(
              children: <Widget>[
                const FramedGameImage(
                  assetPath: 'assets/images/yantra_glow.jpg',
                  badgeText: 'ลายเรืองแสง ผีเห็นแล้วเผ่น • 00:46',
                  caption:
                      'อักขระยันต์สีทองและม้วนยันต์เรืองแสงหมุนรอบตัวช่วยขับไล่ภูตผี',
                  accentColor: MarketColors.secondaryHighlight,
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: MarketColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color:
                          MarketColors.secondaryHighlight.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        GameContentTh.yantraGlowHeading,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: MarketColors.secondaryHighlight,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        GameContentTh.yantraGlowDescription,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            );

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Expanded(child: attackImg),
                  const SizedBox(width: 20),
                  Expanded(child: yantraCard),
                ],
              );
            }
            return Column(
              children: <Widget>[
                attackImg,
                const SizedBox(height: 16),
                yantraCard,
              ],
            );
          },
        ),
        const SizedBox(height: 30),

        Text(
          'ทำเนียบ «ทีมฮีโร่พร้อมแล้ว จ้างได้เลย» 8 ตัวละคร',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: MarketColors.secondaryHighlight,
              ),
        ),
        const SizedBox(height: 14),
        const FramedGameImage(
          assetPath: 'assets/images/heroes.jpg',
          badgeText: 'ฮีโร่ 8 คน • 00:42',
          caption: 'แถวทีมฮีโร่ทั้ง 8 บทบาทที่พร้อมให้ผู้เล่นจ้างมาปกป้องตลาด',
          accentColor: MarketColors.atmosphericAccent,
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final int cols = constraints.maxWidth >= MarketTheme.desktopBreakpoint
                ? 4
                : (constraints.maxWidth >= MarketTheme.tabletBreakpoint ? 2 : 1);
            final double cardWidth = cols == 1
                ? constraints.maxWidth
                : (constraints.maxWidth - (12 * (cols - 1))) / cols;

            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: GameContentTh.heroes.map((HeroRole hero) {
                return Container(
                  width: cardWidth,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: MarketColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: MarketColors.atmosphericAccent
                          .withValues(alpha: 0.38),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: MarketColors.atmosphericAccent
                              .withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'ฮีโร่ #${hero.index}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: MarketColors.atmosphericAccent,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        hero.roleName,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: MarketColors.primaryText,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        hero.visualNote,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                );
              }).toList(growable: false),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBossSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionHeader(
          eyebrow: 'MILESTONE BOSSES — EVERY 10 NIGHTS',
          title: GameContentTh.bossHeading,
          subtitle: GameContentTh.bossStormDescription,
          accentColor: MarketColors.bossAccent,
        ),
        const SizedBox(height: 22),

        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool isWide =
                constraints.maxWidth >= MarketTheme.desktopBreakpoint;
            const Widget stormCard = FramedGameImage(
              assetPath: 'assets/images/boss_storm.jpg',
              badgeText: 'แขกพิเศษทุก 10 คืน • 00:57',
              caption:
                  'ท้องฟ้าพายุสีแดงฉานพร้อมสายฟ้า: ผีสาวชุดไทยร่างยักษ์และดวงไฟวิญญาณสีเขียว',
              accentColor: MarketColors.bossAccent,
            );
            final Widget thotsakanCard = Column(
              children: <Widget>[
                const FramedGameImage(
                  assetPath: 'assets/images/thotsakan.jpg',
                  badgeText: 'ทศกัณฐ์ 10 หัว (ไม่มีส่วนลด) • 01:02',
                  caption:
                      'บอสใหญ่ทศกัณฐ์ 10 หัวบุกตรงเข้าสู่ถนนตลาดหน้าวัดท่ามกลางพายุสีแดง',
                  accentColor: MarketColors.bossAccent,
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: MarketColors.bossAccent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: MarketColors.bossAccent.withValues(alpha: 0.65),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        GameContentTh.thotsakanTitle,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: const Color(0xFFFCA5A5),
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        GameContentTh.thotsakanDescription,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: MarketColors.primaryText,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            );

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Expanded(child: stormCard),
                  const SizedBox(width: 20),
                  Expanded(child: thotsakanCard),
                ],
              );
            }
            return Column(
              children: <Widget>[
                stormCard,
                const SizedBox(height: 16),
                thotsakanCard,
              ],
            );
          },
        ),
        const SizedBox(height: 28),

        // การ์ดปิดท้ายความหวังยามเช้า (Dawn Transition จาก Section 6 สู่ Section 7)
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: <Color>[
                MarketColors.primaryAccent.withValues(alpha: 0.18),
                MarketColors.surface,
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: MarketColors.secondaryHighlight.withValues(alpha: 0.55),
            ),
          ),
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool isWide =
                  constraints.maxWidth >= MarketTheme.tabletBreakpoint;
              const Widget dawnImage = FramedGameImage(
                assetPath: 'assets/images/dawn.jpg',
                badgeText: 'รอดไปอีกคืน • 01:04',
                caption: 'ไก่โต้งขันรับแสงอาทิตย์ยามเช้าขณะเงาผีสลายไป',
                accentColor: MarketColors.secondaryHighlight,
              );
              final Widget dawnText = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Row(
                    children: <Widget>[
                      Icon(
                        Icons.wb_sunny_rounded,
                        color: MarketColors.secondaryHighlight,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'DAWN TRANSITION',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: MarketColors.secondaryHighlight,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    GameContentTh.dawnTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: MarketColors.secondaryHighlight,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    GameContentTh.dawnDescription,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: MarketColors.primaryText,
                        ),
                  ),
                ],
              );

              if (isWide) {
                return Row(
                  children: <Widget>[
                    const Expanded(flex: 5, child: dawnImage),
                    const SizedBox(width: 24),
                    Expanded(flex: 6, child: dawnText),
                  ],
                );
              }
              return Column(
                children: <Widget>[
                  dawnImage,
                  const SizedBox(height: 16),
                  dawnText,
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStudioSection(BuildContext context) {
    final String releaseText = AppConfig.textOrFallback(
      AppConfig.releaseDateText,
      GameContentTh.releaseFallback,
    );
    final String priceText = AppConfig.textOrFallback(
      AppConfig.priceText,
      GameContentTh.priceFallback,
    );
    final String minSpecsText = AppConfig.textOrFallback(
      AppConfig.minPcSpecsText,
      GameContentTh.minSpecsFallback,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionHeader(
          eyebrow: 'STUDIO, BUILD SPECS & COMMUNITY',
          title: 'ข้อมูลสตูดิโอ บิลด์ Windows 64-bit และช่องทางติดตาม',
          subtitle:
              'รวมรายละเอียดทางเทคนิคที่ตรวจสอบได้ของบิลด์ทดลองบน Windows Desktop พร้อมช่องทางติดตามข่าวสารอย่างเป็นทางการจาก Crooked Lantern Game Studio',
        ),
        const SizedBox(height: 22),

        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool isWide =
                constraints.maxWidth >= MarketTheme.desktopBreakpoint;
            final Widget leftCard = Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: MarketColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: MarketColors.primaryAccent.withValues(alpha: 0.45),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const StudioLogoBadge(),
                  const SizedBox(height: 16),
                  Text(
                    'สถานะเปิดตัว: $releaseText   •   ราคา: $priceText',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: MarketColors.secondaryHighlight,
                        ),
                  ),
                  const SizedBox(height: 16),
                  const Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: <Widget>[
                      SafeExternalLinkButton(
                        label: 'Wishlist บน Steam',
                        value: AppConfig.steamUrl,
                        kind: ConfigKind.url,
                        icon: Icons.favorite_border_rounded,
                        isPrimary: true,
                      ),
                      SafeExternalLinkButton(
                        label: 'ดูหน้า itch.io',
                        value: AppConfig.itchUrl,
                        kind: ConfigKind.url,
                        icon: Icons.videogame_asset_outlined,
                      ),
                      SafeExternalLinkButton(
                        label: 'ดาวน์โหลด Windows 64-bit',
                        value: AppConfig.directDownloadUrl,
                        kind: ConfigKind.url,
                        icon: Icons.download_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    'ข้อมูลทางเทคนิคสาธารณะของบิลด์เกม (Windows Desktop Build)',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: MarketColors.primaryText,
                        ),
                  ),
                  const SizedBox(height: 12),
                  ...GameContentTh.publicBuildSpecs.map(
                    (BuildSpecRow row) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(
                            width: 155,
                            child: Text(
                              row.label,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: MarketColors.secondaryText,
                                  ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              row.value,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: MarketColors.primaryText,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                        width: 155,
                        child: Text(
                          'สเปกขั้นต่ำ (PC)',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          minSpecsText,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: MarketColors.secondaryHighlight,
                              ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );

            const Widget rightCard = FramedGameImage(
              assetPath: 'assets/images/endcard.jpg',
              badgeText: 'ไตเติลปิดท้าย • 01:14',
              caption: 'ตลาดอาถรรพ์ — เร็วๆ นี้ — อย่าอยู่จนถึงเที่ยงคืน',
            );

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(flex: 6, child: leftCard),
                  const SizedBox(width: 24),
                  const Expanded(flex: 5, child: rightCard),
                ],
              );
            }
            return Column(
              children: <Widget>[
                leftCard,
                const SizedBox(height: 20),
                rightCard,
              ],
            );
          },
        ),
        const SizedBox(height: 24),

        // ชุมชน สื่อ และกฎหมาย
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: MarketColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: MarketColors.atmosphericAccent.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'ช่องทางชุมชน สื่อประชาสัมพันธ์ และติดต่อทีมพัฒนา',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 14),
              const Wrap(
                spacing: 10,
                runSpacing: 10,
                children: <Widget>[
                  SafeExternalLinkButton(
                    label: 'Discord',
                    value: AppConfig.discordUrl,
                    kind: ConfigKind.url,
                    icon: Icons.forum_outlined,
                    compact: true,
                  ),
                  SafeExternalLinkButton(
                    label: 'Facebook',
                    value: AppConfig.facebookUrl,
                    kind: ConfigKind.url,
                    icon: Icons.public_rounded,
                    compact: true,
                  ),
                  SafeExternalLinkButton(
                    label: 'YouTube',
                    value: AppConfig.youtubeUrl,
                    kind: ConfigKind.url,
                    icon: Icons.ondemand_video_rounded,
                    compact: true,
                  ),
                  SafeExternalLinkButton(
                    label: 'X (Twitter)',
                    value: AppConfig.xUrl,
                    kind: ConfigKind.url,
                    icon: Icons.alternate_email_rounded,
                    compact: true,
                  ),
                  SafeExternalLinkButton(
                    label: 'TikTok',
                    value: AppConfig.tiktokUrl,
                    kind: ConfigKind.url,
                    icon: Icons.music_note_rounded,
                    compact: true,
                  ),
                  SafeExternalLinkButton(
                    label: 'อีเมลติดต่อ',
                    value: AppConfig.contactEmail,
                    kind: ConfigKind.email,
                    icon: Icons.mail_outline_rounded,
                    compact: true,
                  ),
                  SafeExternalLinkButton(
                    label: 'Press Kit',
                    value: AppConfig.pressKitUrl,
                    kind: ConfigKind.url,
                    icon: Icons.folder_open_rounded,
                    compact: true,
                  ),
                  SafeExternalLinkButton(
                    label: 'นโยบายความเป็นส่วนตัว',
                    value: AppConfig.privacyPolicyUrl,
                    kind: ConfigKind.url,
                    icon: Icons.privacy_tip_outlined,
                    compact: true,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        // แกลเลอรีภาพตัวอย่าง (แสดงเฉพาะภาพและคำกำกับ ภาพที่ __)
        if (AppConfig.galleryAssets.isNotEmpty) ...<Widget>[
          Text(
            'ภาพตัวอย่าง',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: MarketColors.secondaryHighlight,
                ),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final int cols =
                  constraints.maxWidth >= MarketTheme.desktopBreakpoint
                      ? 4
                      : (constraints.maxWidth >= MarketTheme.tabletBreakpoint
                          ? 2
                          : 1);
              final double w = cols == 1
                  ? constraints.maxWidth
                  : (constraints.maxWidth - (12 * (cols - 1))) / cols;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: List<Widget>.generate(
                  AppConfig.galleryAssets.length,
                  (int i) {
                    final String asset = AppConfig.galleryAssets[i];
                    return SizedBox(
                      width: w,
                      child: FramedGameImage(
                        assetPath: asset,
                        caption: 'ภาพที่ ${i + 1}',
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
      decoration: const BoxDecoration(
        color: Color(0xFF07131B),
        border: Border(
          top: BorderSide(color: Color(0x33F5A623)),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: MarketTheme.maxContentWidth,
          ),
          child: Column(
            children: <Widget>[
              Text(
                GameContentTh.footerLine,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: MarketColors.secondaryHighlight,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                '${GameContentTh.studioSubLabel} • ${GameContentTh.gameTitleEn}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionContainer extends StatelessWidget {
  const _SectionContainer({
    required this.sectionKey,
    required this.child,
    this.alternateBg = false,
    this.bossTint = false,
  });

  final GlobalKey? sectionKey;
  final Widget child;
  final bool alternateBg;
  final bool bossTint;

  @override
  Widget build(BuildContext context) {
    final Color bgColor = bossTint
        ? const Color(0xFF1A1016)
        : (alternateBg ? const Color(0xFF0E2130) : MarketColors.background);

    final bool isMobile =
        MediaQuery.sizeOf(context).width < MarketTheme.tabletBreakpoint;

    return Container(
      key: sectionKey,
      color: bgColor,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 32,
        vertical: isMobile ? 44 : 68,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: MarketTheme.maxContentWidth,
          ),
          child: child,
        ),
      ),
    );
  }
}

class _HeroMetaTag extends StatelessWidget {
  const _HeroMetaTag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: MarketColors.surface.withValues(alpha: 0.84),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: MarketColors.primaryAccent.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 16, color: MarketColors.secondaryHighlight),
          const SizedBox(width: 7),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MarketColors.primaryText,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
