class AppConstants {
  AppConstants._();

  static const List<String> species = ['pig', 'cow', 'horse', 'dog', 'cat'];

  static const List<String> pigViews = [
    'left',
    'right',
    'cranial',
    'caudal',
    'dorsal',
    'ventral',
  ];

  static const List<String> pigRegions = [
    'head',
    'jowl',
    'neck',
    'boston',
    'shoulder',
    'hock',
    'armpit',
    'front_foot',
    'backfat_loin',
    'spare_ribs',
    'bacon_frank',
    'udder',
    'tail',
    'ham',
    'shank',
    'inguinal',
    'back_foot',
  ];

  static const Map<String, String> pigRegionLabels = {
    'head': 'หัว (Head)',
    'jowl': 'แก้ม (Jowl)',
    'neck': 'มันคอ (Neck)',
    'boston': 'ลันคอ (Boston)',
    'shoulder': 'ไหล่ (Shoulder)',
    'hock': 'ขาหน้า (Hock)',
    'armpit': 'รักแร้ (Armpit)',
    'front_foot': 'คากิหน้า (Front Foot)',
    'backfat_loin': 'ลันหลัง (Backfat/Loin)',
    'spare_ribs': 'ซี่โครง (Spare Ribs)',
    'bacon_frank': 'สามชั้น (Bacon/Frank)',
    'udder': 'ราวนม (Udder)',
    'tail': 'หาง (Tail)',
    'ham': 'สะโพก (Ham)',
    'shank': 'ขาหลัง (Shank)',
    'inguinal': 'ขาหนีบ (Inguinal)',
    'back_foot': 'คากิหลัง (Back Foot)',
  };

  static const String svgPigSide = 'assets/svg/pig_side.svg';

  static String fileNaming(String tagId, DateTime dt, String sessionId) {
    final date =
        '${dt.year}${dt.month.toString().padLeft(2, '0')}${dt.day.toString().padLeft(2, '0')}';
    final time =
        '${dt.hour.toString().padLeft(2, '0')}${dt.minute.toString().padLeft(2, '0')}${dt.second.toString().padLeft(2, '0')}';
    final short = sessionId.replaceAll('-', '').substring(0, 8);
    return '${tagId}_${date}_${time}_$short';
  }
}
