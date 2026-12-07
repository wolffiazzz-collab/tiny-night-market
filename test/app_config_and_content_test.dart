import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_night_market_site/config/app_config.dart';
import 'package:tiny_night_market_site/data/game_content_th.dart';
import 'package:tiny_night_market_site/theme/market_theme.dart';
import 'package:tiny_night_market_site/widgets/action_buttons.dart';

void main() {
  group('AppConfig verification', () {
    test('contains all 19 configuration values', () {
      expect(AppConfig.allValues.length, 19);
    });

    test('remaining placeholder fields report not configured', () {
      const List<String> placeholderFields = <String>[
        AppConfig.steamUrl,
        AppConfig.itchUrl,
        AppConfig.directDownloadUrl,
        AppConfig.trailerVideoUrl,
        AppConfig.studioLogoAsset,
        AppConfig.releaseDateText,
        AppConfig.priceText,
        AppConfig.discordUrl,
        AppConfig.facebookUrl,
        AppConfig.youtubeUrl,
        AppConfig.xUrl,
        AppConfig.tiktokUrl,
        AppConfig.contactEmail,
        AppConfig.pressKitUrl,
        AppConfig.minPcSpecsText,
        AppConfig.privacyPolicyUrl,
      ];

      expect(placeholderFields.length, 16);
      for (final String value in placeholderFields) {
        expect(AppConfig.isConfigured(value), isFalse);
      }
    });

    test('real media asset values report configured', () {
      expect(
        AppConfig.isConfigured(
          AppConfig.localTrailerAsset,
          kind: ConfigKind.asset,
        ),
        isTrue,
      );
      expect(
        AppConfig.isConfigured(
          AppConfig.heroKeyArtAsset,
          kind: ConfigKind.asset,
        ),
        isTrue,
      );
      expect(
        AppConfig.isConfigured(
          AppConfig.screenshotGalleryAssets,
          kind: ConfigKind.asset,
        ),
        isTrue,
      );
      expect(AppConfig.galleryAssets.length, 12);
    });

    test('validates URL and email formats properly', () {
      expect(
        AppConfig.isConfigured('[PLACEHOLDER_STEAM_URL]', kind: ConfigKind.url),
        isFalse,
      );
      expect(
        AppConfig.isConfigured('not-a-url', kind: ConfigKind.url),
        isFalse,
      );
      expect(
        AppConfig.isConfigured(
          'https://example.com/game',
          kind: ConfigKind.url,
        ),
        isTrue,
      );

      expect(
        AppConfig.isConfigured(
          '[PLACEHOLDER_CONTACT_EMAIL]',
          kind: ConfigKind.email,
        ),
        isFalse,
      );
      expect(
        AppConfig.isConfigured('invalid-email', kind: ConfigKind.email),
        isFalse,
      );
      expect(
        AppConfig.isConfigured(
          'contact@crookedlantern.example',
          kind: ConfigKind.email,
        ),
        isTrue,
      );
    });
  });

  group('GameContentTh counts and completeness', () {
    test('matches verified counts and helper #3 is ตุ๊กแก', () {
      expect(GameContentTh.heroes.length, 8);
      expect(GameContentTh.helpers.length, 5);
      expect(GameContentTh.helpers[2].title, 'ตุ๊กแก');
      expect(GameContentTh.sections.length, 8);
      expect(GameContentTh.sakYantLevel1Entries.length, 3);
      expect(GameContentTh.trailerSectionTitle, 'ตัวอย่างเกมอย่างเป็นทางการ');
      expect(
        GameContentTh.trailerSectionTitle.contains('promo2_h_th.mp4'),
        isFalse,
      );
    });

    test('preserves key verbatim Thai strings', () {
      expect(GameContentTh.sakYantHeroSelector, '< รปภ.ตอง เลเวล 30 >');
      expect(
        GameContentTh.sampleMarketHud.any(
          (MarketStatChip c) => c.value == 'วันอาสาฬหบูชา ลุกค้า +30%',
        ),
        isTrue,
      );
    });
  });

  group('SafeExternalLinkButton widget behavior', () {
    testWidgets('shows Thai placeholder SnackBar without network/google_fonts',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: MarketTheme.buildTheme(useGoogleFonts: false),
          home: const Scaffold(
            body: Center(
              child: SafeExternalLinkButton(
                label: 'Wishlist บน Steam',
                value: AppConfig.steamUrl,
                kind: ConfigKind.url,
                icon: Icons.favorite_border_rounded,
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Wishlist บน Steam'));
      await tester.pump();

      expect(
        find.textContaining(GameContentTh.placeholderSnackBarMessage),
        findsOneWidget,
      );
    });
  });
}
