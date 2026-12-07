# เว็บไซต์เปิดตัวเกม «ตลาดอาถรรพ์ (Tiny night market 3D)» — Flutter Web

โปรเจกต์เว็บไซต์หน้าเดียว (Single-Page Landing Page) ภาษาไทย สำหรับเกม **«ตลาดอาถรรพ์ (Tiny night market 3D)»** โดย **Crooked Lantern Game Studio** สร้างด้วย **Flutter Web (Material 3)**

---

## 1. คำสั่งสำหรับรัน ทดสอบ และบิลด์

```powershell
# ดาวน์โหลดแพ็กเกจ
flutter pub get

# ตรวจสอบคุณภาพโค้ด
flutter analyze

# รันชุดทดสอบยูนิตและวิดเจ็ต
flutter test

# รันโหมดพัฒนาบน Chrome
flutter run -d chrome

# บิลด์สำหรับนำไปโฮสต์จริง (Build Output อยู่ที่ build/web)
flutter build web --release
```

---

## 2. สถานะค่าตั้งค่าใน `lib/config/app_config.dart`

### รายการที่ใส่สื่อจริงเรียบร้อยแล้ว (3 รายการ)
1. `localTrailerAsset` → `'assets/video/promo2_h_th.mp4'` (ไฟล์วิดีโอโปรโมตปรับแต่งสำหรับเว็บแล้ว)
2. `heroKeyArtAsset` → `'assets/images/hero_keyart.jpg'` (ภาพคีย์อาร์ตจากวิดีโอโปรโมต)
3. `screenshotGalleryAssets` → รายการภาพนิ่ง 12 เฟรมจากวิดีโอโปรโมตใน `assets/images/`

### รายการที่ยังเป็น Placeholder รอคุณมาแทนที่ค่าจริง (16 รายการ)
ปุ่มที่ยังเป็น `[PLACEHOLDER_...]` จะอยู่ในสถานะปิดใช้งานอย่างสุภาพและแสดงข้อความแจ้งเตือน **«ช่องทางนี้กำลังเตรียมอัปเดตเร็วๆ นี้»** เมื่อกด โดยไม่เกิดลิงก์เสียหรือข้อผิดพลาด:

- **ร้านค้าและดาวน์โหลด:** `steamUrl` (`[PLACEHOLDER_STEAM_URL]`), `itchUrl` (`[PLACEHOLDER_ITCH_URL]`), `directDownloadUrl` (`[PLACEHOLDER_DIRECT_DOWNLOAD_URL]`)
- **สื่อออนไลน์/โลโก้สตูดิโอ:** `trailerVideoUrl` (`[PLACEHOLDER_TRAILER_VIDEO_URL]`), `studioLogoAsset` (`[PLACEHOLDER_STUDIO_LOGO_ASSET]`)
- **ข้อมูลการเปิดตัวและสเปก:** `releaseDateText` (`[PLACEHOLDER_RELEASE_DATE]`), `priceText` (`[PLACEHOLDER_PRICE_TEXT]`), `minPcSpecsText` (`[PLACEHOLDER_MIN_PC_SPECS]`)
- **ชุมชน ติดต่อ และกฎหมาย:** `discordUrl` (`[PLACEHOLDER_DISCORD_URL]`), `facebookUrl` (`[PLACEHOLDER_FACEBOOK_URL]`), `youtubeUrl` (`[PLACEHOLDER_YOUTUBE_URL]`), `xUrl` (`[PLACEHOLDER_X_URL]`), `tiktokUrl` (`[PLACEHOLDER_TIKTOK_URL]`), `contactEmail` (`[PLACEHOLDER_CONTACT_EMAIL]`), `pressKitUrl` (`[PLACEHOLDER_PRESS_KIT_URL]`), `privacyPolicyUrl` (`[PLACEHOLDER_PRIVACY_POLICY_URL]`)

---

## 3. วิธีแทนที่ค่า Placeholder ก่อนเผยแพร่จริง

1. เปิดไฟล์ `lib/config/app_config.dart`
2. แก้ไขค่า `[PLACEHOLDER_...]` ที่พร้อมใช้งานแล้วให้เป็นลิงก์จริง (เช่น ลิงก์หน้าร้านค้า Steam/itch.io, ช่องทางโซเชียล, อีเมลติดต่อ, วันวางจำหน่าย, ราคา และสเปก PC ขั้นต่ำ)
3. หากต้องการใช้ไฟล์โลโก้สตูดิโอแยกต่างหาก ให้วางไฟล์ภาพไว้ใน `assets/images/` แล้วเปลี่ยนค่า `studioLogoAsset` ให้ตรงกับพาธไฟล์
4. รัน `flutter analyze`, `flutter test` และ `flutter build web --release` ใหม่อีกครั้งก่อนนำโฟลเดอร์ `build/web` ขึ้นเซิร์ฟเวอร์
