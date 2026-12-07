enum ConfigKind { url, email, asset, text }

/// ศูนย์รวมค่าตั้งค่าและโทเคน Placeholder สำหรับเว็บไซต์เกม «ตลาดอาถรรพ์ (Tiny night market 3D)»
class AppConfig {
  AppConfig._();

  // ร้านค้าและดาวน์โหลด (ยังไม่เปิดเผย — คง Placeholder ไว้)
  static const String steamUrl = '[PLACEHOLDER_STEAM_URL]';
  static const String itchUrl = '[PLACEHOLDER_ITCH_URL]';
  static const String directDownloadUrl = '[PLACEHOLDER_DIRECT_DOWNLOAD_URL]';

  // สื่อวิดีโอและภาพ
  static const String trailerVideoUrl = '[PLACEHOLDER_TRAILER_VIDEO_URL]';
  static const String localTrailerAsset = 'assets/video/promo2_h_th.mp4';
  static const String heroKeyArtAsset = 'assets/images/hero_keyart.jpg';
  static const String studioLogoAsset = '[PLACEHOLDER_STUDIO_LOGO_ASSET]';
  static const String screenshotGalleryAssets =
      'assets/images/market.jpg,'
      'assets/images/molam.jpg,'
      'assets/images/helpers.jpg,'
      'assets/images/heroes.jpg,'
      'assets/images/yantra_glow.jpg,'
      'assets/images/sakyant_ui.jpg,'
      'assets/images/ghost_attack.jpg,'
      'assets/images/boss_storm.jpg,'
      'assets/images/thotsakan.jpg,'
      'assets/images/dawn.jpg,'
      'assets/images/roguelite.jpg,'
      'assets/images/endcard.jpg';

  // ข้อมูลการเปิดตัวและสเปกเครื่อง
  static const String releaseDateText = '[PLACEHOLDER_RELEASE_DATE]';
  static const String priceText = '[PLACEHOLDER_PRICE_TEXT]';
  static const String minPcSpecsText = '[PLACEHOLDER_MIN_PC_SPECS]';

  // ชุมชน สื่อ และกฎหมาย
  static const String discordUrl = '[PLACEHOLDER_DISCORD_URL]';
  static const String facebookUrl = '[PLACEHOLDER_FACEBOOK_URL]';
  static const String youtubeUrl = '[PLACEHOLDER_YOUTUBE_URL]';
  static const String xUrl = '[PLACEHOLDER_X_URL]';
  static const String tiktokUrl = '[PLACEHOLDER_TIKTOK_URL]';
  static const String contactEmail = '[PLACEHOLDER_CONTACT_EMAIL]';
  static const String pressKitUrl = '[PLACEHOLDER_PRESS_KIT_URL]';
  static const String privacyPolicyUrl = '[PLACEHOLDER_PRIVACY_POLICY_URL]';

  /// รายการค่าตั้งค่าทั้ง 19 ช่องสำหรับตรวจสอบความครบถ้วน
  static const List<String> allValues = <String>[
    steamUrl,
    itchUrl,
    directDownloadUrl,
    trailerVideoUrl,
    localTrailerAsset,
    heroKeyArtAsset,
    studioLogoAsset,
    screenshotGalleryAssets,
    releaseDateText,
    priceText,
    discordUrl,
    facebookUrl,
    youtubeUrl,
    xUrl,
    tiktokUrl,
    contactEmail,
    pressKitUrl,
    minPcSpecsText,
    privacyPolicyUrl,
  ];

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  /// รายการไฟล์ภาพแกลเลอรีที่แยกจาก [screenshotGalleryAssets]
  static List<String> get galleryAssets {
    if (!isConfigured(screenshotGalleryAssets, kind: ConfigKind.asset)) {
      return const <String>[];
    }
    return screenshotGalleryAssets
        .split(',')
        .map((String item) => item.trim())
        .where((String item) => item.isNotEmpty && !item.startsWith('[PLACEHOLDER_'))
        .toList(growable: false);
  }

  /// ตรวจสอบว่าค่าที่ระบุถูกแทนที่ด้วยข้อมูลจริงที่ใช้งานได้แล้วหรือไม่
  static bool isConfigured(
    String value, {
    ConfigKind kind = ConfigKind.text,
  }) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty || trimmed.startsWith('[PLACEHOLDER_')) {
      return false;
    }

    switch (kind) {
      case ConfigKind.url:
        final Uri? uri = Uri.tryParse(trimmed);
        return uri != null &&
            uri.hasScheme &&
            (uri.scheme == 'http' || uri.scheme == 'https') &&
            uri.host.isNotEmpty;
      case ConfigKind.email:
        return _emailRegex.hasMatch(trimmed);
      case ConfigKind.asset:
      case ConfigKind.text:
        return true;
    }
  }

  /// คืนค่าข้อความจริงหากตั้งค่าแล้ว มิฉะนั้นคืนค่าข้อความสำรอง [fallback]
  static String textOrFallback(String value, String fallback) {
    return isConfigured(value, kind: ConfigKind.text) ? value.trim() : fallback;
  }
}
