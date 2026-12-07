import 'package:material_ui/material_ui.dart';
import 'screens/landing_page.dart';
import 'theme/market_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TinyNightMarketApp());
}

class TinyNightMarketApp extends StatelessWidget {
  const TinyNightMarketApp({
    super.key,
    this.useGoogleFonts = true,
  });

  final bool useGoogleFonts;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ตลาดอาถรรพ์ (Tiny night market 3D) — Crooked Lantern',
      debugShowCheckedModeBanner: false,
      locale: const Locale('th', 'TH'),
      supportedLocales: const <Locale>[
        Locale('th', 'TH'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: MarketTheme.buildTheme(useGoogleFonts: useGoogleFonts),
      home: const LandingPage(),
    );
  }
}
