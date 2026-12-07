import 'package:material_ui/material_ui.dart';

class NavSectionItem {
  const NavSectionItem({
    required this.id,
    required this.label,
    required this.shortLabel,
  });

  final String id;
  final String label;
  final String shortLabel;
}

class MarketStatChip {
  const MarketStatChip({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;
}

class HelperCharacter {
  const HelperCharacter({
    required this.index,
    required this.title,
    required this.description,
    required this.accentTag,
  });

  final int index;
  final String title;
  final String description;
  final String accentTag;
}

class HeroRole {
  const HeroRole({
    required this.index,
    required this.roleName,
    required this.visualNote,
  });

  final int index;
  final String roleName;
  final String visualNote;
}

class SakYantBodySlot {
  const SakYantBodySlot({
    required this.code,
    required this.label,
    required this.detail,
  });

  final String code;
  final String label;
  final String detail;
}

class SakYantEntry {
  const SakYantEntry({
    required this.name,
    required this.status,
    required this.cost,
    required this.powerLevel,
    required this.loreNote,
  });

  final String name;
  final String status;
  final String cost;
  final String powerLevel;
  final String loreNote;
}

class FateCardItem {
  const FateCardItem({
    required this.slotNumber,
    required this.revealed,
    required this.title,
    required this.effectLine,
    required this.isPositive,
  });

  final int slotNumber;
  final bool revealed;
  final String title;
  final String effectLine;
  final bool isPositive;
}

class BuildSpecRow {
  const BuildSpecRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;
}

/// คลังเนื้อหาภาษาไทยสำหรับหน้าเว็บไซต์เกม «ตลาดอาถรรพ์ (Tiny night market 3D)»
/// ข้อมูลทั้งหมดอ้างอิงจากวิดีโอ promo2_h_th.mp4 และข้อมูลบิลด์สาธารณะเท่านั้น
class GameContentTh {
  GameContentTh._();

  // ข้อมูลระบุตัวตนหลักของเกมและสตูดิโอ
  static const String studioName = 'Crooked Lantern';
  static const String studioSubLabel = 'CROOKED LANTERN — GAME STUDIO';
  static const String gameTitleTh = 'ตลาดอาถรรพ์';
  static const String gameTitleEn = 'Tiny night market 3D';
  static const String openingHook = '«ห้องน้ำนี้... ไม่ว่าง»';
  static const String mainTagline = 'อย่าอยู่จนถึงเที่ยงคืน';
  static const String releaseFallback = 'เร็วๆ นี้';
  static const String priceFallback = 'ยังไม่ประกาศราคา';
  static const String minSpecsFallback =
      'สเปก CPU / RAM / GPU ขั้นต่ำรอประกาศอย่างเป็นทางการ';
  static const String placeholderSnackBarMessage =
      'ช่องทางนี้กำลังเตรียมอัปเดตเร็วๆ นี้';

  // เมนูนำทางทั้ง 8 ส่วนหลักของหน้า Landing Page
  static const List<NavSectionItem> sections = <NavSectionItem>[
    NavSectionItem(id: 'hero', label: 'หน้าแรก', shortLabel: 'หน้าแรก'),
    NavSectionItem(id: 'trailer', label: 'ตัวอย่างเกม', shortLabel: 'วิดีโอ'),
    NavSectionItem(id: 'market', label: 'บริหารตลาด', shortLabel: 'ตลาด'),
    NavSectionItem(id: 'heroes', label: 'ทีมฮีโร่', shortLabel: 'ฮีโร่'),
    NavSectionItem(id: 'sakyant', label: 'สักยันต์', shortLabel: 'สักยันต์'),
    NavSectionItem(id: 'bosses', label: 'บอส 10 คืน', shortLabel: 'บอส'),
    NavSectionItem(id: 'roguelite', label: 'ระบบเกิดใหม่', shortLabel: 'Roguelite'),
    NavSectionItem(id: 'studio', label: 'สตูดิโอ & ดาวน์โหลด', shortLabel: 'สตูดิโอ'),
  ];

  // Section 2: ตัวอย่างเกมอย่างเป็นทางการ
  static const String trailerSectionTitle = 'ตัวอย่างเกมอย่างเป็นทางการ';

  // Section 3: ตลาดหัวค่ำ & ทีมผู้ช่วย
  static const String marketHeading = '«...ตอนหัวค่ำ — เปิดร้าน 65 แบบ ขายให้รวย»';
  static const String marketDescription =
      'บริหารตลาดกลางคืนในมุมมอง 3D Isometric สไตล์ Cel-shaded / ลายเส้นการ์ตูน '
      'ท่ามกลางชิงช้าสวรรค์ หอถังน้ำ กำแพงและซุ้มประตูวัดไทย ต้นกล้วย แผงร้านค้าลายทาง '
      'และสายไฟประดับ สร้างแผงค้าได้ถึง 65 แบบเพื่อเก็บเหรียญก่อนความมืดจะมาเยือน';
  static const String molamHeading = 'จัดหมอลำ คนแห่มา';
  static const String molamDescription =
      'ตั้งเวทีคอนเสิร์ตหมอลำพร้อมนักร้อง ลำโพง ไฟหลากสี และโน้ตดนตรีดึงดูดฝูงชนให้คึกคักทั้งตลาด';
  static const String codeYellowHeading = 'โค้ดเหลือง!';
  static const String codeYellowQuote = '«ฮีโร่วิ่งเข้าป่า... ไปทำอะไรนะ?»';

  static const List<MarketStatChip> sampleMarketHud = <MarketStatChip>[
    MarketStatChip(label: 'วัน', value: 'วันที่ 5', icon: Icons.calendar_today_rounded),
    MarketStatChip(label: 'เงินทุน', value: '฿6,840', icon: Icons.monetization_on_rounded),
    MarketStatChip(label: 'ความนิยม', value: '92 / 100', icon: Icons.favorite_rounded),
    MarketStatChip(label: 'ระดับตลาด', value: 'ระดับ 1', icon: Icons.storefront_rounded),
    MarketStatChip(label: 'สภาพอากาศ', value: 'ฝนปรอย', icon: Icons.cloudy_snowing),
    MarketStatChip(
      label: 'อีเวนต์พิเศษ',
      value: 'วันอาสาฬหบูชา ลุกค้า +30%',
      icon: Icons.auto_awesome_rounded,
    ),
  ];

  static const List<HelperCharacter> helpers = <HelperCharacter>[
    HelperCharacter(
      index: 1,
      title: 'สุนัขสีน้ำตาลคาบกระดูก',
      description: 'เจ้าตูบประจำตลาดพร้อมกระดูกคู่ใจ',
      accentTag: 'ผู้ช่วย #1',
    ),
    HelperCharacter(
      index: 2,
      title: 'ไก่โต้งขนปีกน้ำตาล',
      description: 'ไก่โต้งสายขันรับรุ่งอรุณและช่วยวิ่งทั่วลาน',
      accentTag: 'ผู้ช่วย #2',
    ),
    HelperCharacter(
      index: 3,
      title: 'ตุ๊กแก',
      description: 'ตุ๊กแกสีฟ้าอมเทาตาเหลือง โดดเด่นกลางแถวผู้ช่วยประจำตลาด',
      accentTag: 'ผู้ช่วย #3',
    ),
    HelperCharacter(
      index: 4,
      title: 'แมวลายตัวอ้วน',
      description: 'เหมียวหน้าตึงประจำแผงค้า',
      accentTag: 'ผู้ช่วย #4',
    ),
    HelperCharacter(
      index: 5,
      title: 'ลิง/สุนัขขนฟูสีน้ำตาล',
      description: 'สมาชิกจอมป่วนปิดท้ายขบวนผู้ช่วย 5 ตัว',
      accentTag: 'ผู้ช่วย #5',
    ),
  ];

  // Section 4: ป้องกันตลาดตอนกลางคืน & ทำเนียบฮีโร่ 8 คน
  static const String nightHeading = '«กลางคืนเป็นเวลาของคนตาย — จ้างฮีโร่ปกป้องตลาด»';
  static const String nightAtmosphere =
      'หลังกำแพงวัดไทยที่มีซุ้มประตู ทวารบาล เจดีย์ขาว วิหาร และตู้ไปรษณีย์สีแดง '
      'ดวงวิญญาณเรืองแสงสีเขียวและซอมบี้ผิวสีน้ำเงินจะบุกเข้ามาในตลาด («ผีบุกตลาด!»)';
  static const String yantraGlowHeading = 'ลายเรืองแสง ผีเห็นแล้วเผ่น';
  static const String yantraGlowDescription =
      'อักขระยันต์สีทองและม้วนยันต์หมุนรอบตัวช่วยขับไล่และปราบภูตผีระหว่างการปะทะกลางตรอกร้านค้า';

  static const List<HeroRole> heroes = <HeroRole>[
    HeroRole(
      index: 1,
      roleName: 'นักพรต / พระผู้พิทักษ์',
      visualNote: 'สายอาคมประจำขบวนยืนตำแหน่งซ้ายสุด',
    ),
    HeroRole(
      index: 2,
      roleName: 'นักบวช/ผู้มีอาคมศีรษะโล้นในชุดคลุมม่วงเทาถือขันทอง',
      visualNote: 'ถือขัน/บาตรสีทองพร้อมรับมืออาถรรพ์',
    ),
    HeroRole(
      index: 3,
      roleName: 'นักสู้ชายเปลือยอกมีรอยสัก',
      visualNote: 'แนวหน้านักมวย/สายประชิดเต็มตัว',
    ),
    HeroRole(
      index: 4,
      roleName: 'ฮีโร่หญิงผมบ๊อบถือกระบอง',
      visualNote: 'คล่องตัว พร้อมกระบองคู่กายไล่หวดผี',
    ),
    HeroRole(
      index: 5,
      roleName: 'ตำรวจ / รปภ. ถือโล่ปราบจลาจล',
      visualNote: 'ยืนชนแนวหน้าด้วยโล่ปราบจลาจลขนาดใหญ่',
    ),
    HeroRole(
      index: 6,
      roleName: 'หมอผี / นักเวทสายแสงเขียว',
      visualNote: 'จอมอาคมโทนเขียวปราบวิญญาณ',
    ),
    HeroRole(
      index: 7,
      roleName: 'เด็กสาวชุดนักเรียน / เนตรนารี',
      visualNote: 'ฮีโร่สายลุยในชุดนักเรียน/เนตรนารี',
    ),
    HeroRole(
      index: 8,
      roleName: 'นักสู้มีเครา',
      visualNote: 'นักรบมีเคราปิดท้ายทำเนียบ 8 ฮีโร่',
    ),
  ];

  // Section 5: ระบบสักยันต์ 5 สำนัก 50 ลาย
  static const String sakYantHeading = '«สักยันต์ 5 สำนัก 50 ลาย»';
  static const String sakYantHeroLabel = 'ฮีโร่';
  static const String sakYantHeroSelector = '< รปภ.ตอง เลเวล 30 >';
  static const String sakYantSchoolName = 'สายเขาใต้';
  static const String sakYantSchoolFit =
      'เหมาะกับฮีโร่แนวหน้าที่ยืนรับแรง: รปภ. หน่วยปราบจลาจล นักมวย หมอผี อาจารย์สักยันต์';
  static const String sakYantUnrevealedNote =
      'อีก 4 สำนักยังไม่เปิดเผยชื่อในตัวอย่าง';

  static const List<SakYantBodySlot> sakYantBodySlots = <SakYantBodySlot>[
    SakYantBodySlot(
      code: 'S',
      label: 'S ขั้นก่อนหน้า',
      detail: 'ตำแหน่งอักขระพื้นฐานก่อนเชื่อมโยงสายยันต์หลักบนตัวฮีโร่',
    ),
    SakYantBodySlot(
      code: '1',
      label: '1 แขนซ้าย',
      detail: 'ตำแหน่งสักช่วงแขนซ้าย เสริมความอึดและการรับแรงปะทะ',
    ),
    SakYantBodySlot(
      code: '2',
      label: '2 แขนขวา',
      detail: 'ตำแหน่งสักช่วงแขนขวา รองรับยันต์สายโจมตีและป้องกัน',
    ),
    SakYantBodySlot(
      code: '3',
      label: '3 หลังส่วนบน',
      detail: 'ตำแหน่งหลักกลางแผ่นหลังสำหรับอักขระทรงพลังของสายสำนัก',
    ),
  ];

  static const List<String> sakYantTiers = <String>[
    'ระดับ 1',
    'ระดับ 2',
    'ระดับ 3',
    'สุดยอด',
  ];

  static const List<SakYantEntry> sakYantLevel1Entries = <SakYantEntry>[
    SakYantEntry(
      name: 'ยันต์ตะกรุดโทน',
      status: 'พร้อมสัก',
      cost: '฿500',
      powerLevel: 'ระดับความแรง 1',
      loreNote: 'ตัวอย่างลายยันต์ระดับ 1 ที่แสดงรายละเอียดครบในหน้าจอสักยันต์',
    ),
    SakYantEntry(
      name: 'ยันต์สี่แถว',
      status: 'ลายยันต์ระดับ 1',
      cost: 'อ้างอิงจากหน้าจอ UI',
      powerLevel: 'ระดับ 1',
      loreNote: 'ปรากฏในแถบเลือกยันต์ระดับ 1 ของสายเขาใต้',
    ),
    SakYantEntry(
      name: 'ยันต์นะปัดตลอด',
      status: 'ลายยันต์ระดับ 1',
      cost: 'อ้างอิงจากหน้าจอ UI',
      powerLevel: 'ระดับ 1',
      loreNote: 'ปรากฏในแถบเลือกยันต์ระดับ 1 ของสายเขาใต้',
    ),
  ];

  // Section 6: บอสทุก 10 คืน & ทศกัณฐ์ 10 หัว
  static const String bossHeading = '«ทุก 10 คืน มีแขกพิเศษ»';
  static const String bossStormDescription =
      'ใต้ท้องฟ้าพายุสายฟ้าสีแดงฉาน ผีสาวชุดไทยร่างยักษ์พร้อมดวงวิญญาณเทียนสีเขียวจะปรากฏตัวทุก 10 คืน';
  static const String thotsakanTitle = '«ทศกัณฐ์ 10 หัว (ไม่มีส่วนลด)»';
  static const String thotsakanDescription =
      'บอสใหญ่ระดับตำนานที่เผยโฉมทั้งภาพวาด 2D สุดอลังการและโมเดล 3D บุกตรงเข้าสู่ถนนตลาดหน้าวัด';
  static const String dawnTitle = '«รอดไปอีกคืน»';
  static const String dawnDescription =
      'ไก่โต้งขันรับแสงอาทิตย์สีทองยามรุ่งอรุณขณะเงาผีสลายไป เพื่อเข้าสู่ช่วงสรุปผลและเสริมแกร่งก่อนคืนถัดไป';

  // Section 7: ระบบ Roguelite — ดูดวง ทำบุญ ตายแล้วเกิดใหม่
  static const String rogueliteHeading = '«ดูดวง ทำบุญ ตายแล้วเกิดใหม่»';
  static const String fateHeader = 'จั่วไพ่ของคืนนี้';
  static const String fateSubtitle = 'เลือกแล้ว 2 จาก 2 (จากไพ่ 6 ใบ)';
  static const List<FateCardItem> fateCards = <FateCardItem>[
    FateCardItem(
      slotNumber: 1,
      revealed: true,
      title: 'ไฟกะพริบ',
      effectLine: 'ลางร้ายเบา - คืนนี้ ความกล้าของลูกค้า -10%',
      isPositive: false,
    ),
    FateCardItem(
      slotNumber: 2,
      revealed: false,
      title: 'ไพ่ใบที่ 2',
      effectLine: 'ไพ่คว่ำหน้าในชุด 6 ใบจากตัวอย่าง',
      isPositive: true,
    ),
    FateCardItem(
      slotNumber: 3,
      revealed: true,
      title: 'พ่อค้าส่งใจดี',
      effectLine: 'หายาก - ตลอดรอบนี้ ยอดขายร้านค้า +10%',
      isPositive: true,
    ),
    FateCardItem(
      slotNumber: 4,
      revealed: false,
      title: 'ไพ่ใบที่ 4',
      effectLine: 'ไพ่คว่ำหน้าในชุด 6 ใบจากตัวอย่าง',
      isPositive: true,
    ),
    FateCardItem(
      slotNumber: 5,
      revealed: false,
      title: 'ไพ่ใบที่ 5',
      effectLine: 'ไพ่คว่ำหน้าในชุด 6 ใบจากตัวอย่าง',
      isPositive: true,
    ),
    FateCardItem(
      slotNumber: 6,
      revealed: false,
      title: 'ไพ่ใบที่ 6',
      effectLine: 'ไพ่คว่ำหน้าในชุด 6 ใบจากตัวอย่าง',
      isPositive: true,
    ),
  ];

  static const String meritHeader = 'ต้นบารมี';
  static const String meritPointsLabel = 'แต้มบารมี: 0';
  static const List<String> meritCategories = <String>[
    'พื้นฐาน',
    'กลุ่ม ก',
    'กลุ่ม ข',
    'กลุ่ม ค',
  ];
  static const String meritSampleNodeTitle = 'หีบมรดกใหญ่';
  static const String meritSampleNodeMeta = 'ตลาด | ขั้น 2 จาก 2';

  static const String karmaHeader = 'กรรม ระดับ 7 จาก 10';
  static const String karmaGoal = 'ชนะคืนวันที่ 40 เพื่อขึ้นหนึ่งขั้น';
  static const List<String> karmaModifiers = <String>[
    'K1–K7: ศัตรูแข็งแกร่งขึ้นและค่าจ้างฮีโร่สูงขึ้น',
    'ไต่ระดับความท้าทายสะสมต่อเนื่องสูงสุดระดับ 10',
  ];

  // Section 8: ข้อมูลบิลด์ Windows 64-bit สาธารณะ
  static const List<BuildSpecRow> publicBuildSpecs = <BuildSpecRow>[
    BuildSpecRow(
      label: 'แพ็กเกจและแพลตฟอร์ม',
      value: 'Windows 64-bit standalone build (Tiny night market 3D.exe)',
    ),
    BuildSpecRow(
      label: 'เอนจินและรันไทม์',
      value: 'Unity 6000.6.6f1 • Direct3D 12 & DirectStorage',
    ),
    BuildSpecRow(
      label: 'ขนาดบิลด์บนดิสก์',
      value: 'ประมาณ 759.42 MB (796,311,111 ไบต์)',
    ),
  ];

  static const String footerLine = '«ตลาดอาถรรพ์ — เร็วๆ นี้ — อย่าอยู่จนถึงเที่ยงคืน»';
}
