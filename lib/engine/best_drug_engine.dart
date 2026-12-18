import '../data/med_drug.dart';
import '../data/human_drugs.dart';
import '../data/med_drops.dart';
import '../data/drugs.dart';
import '../data/diseases.dart';
import '../l10n/lang.dart';

/// استعلام «أفضل دواء»
class BestDrugQuery {
  final String text; // الحالة: عرض أو تشخيص أو وصف عام
  final String domain; // human | vet
  final String species; // مفتاح النوع (بيطري فقط)
  final String breed; // السلالة (بيطري فقط) — تُعرض كسياق للمراجعة
  final double? ageYears;
  final double? weightKg;
  final bool pregnant;
  final bool lactating;
  final bool renalImpaired;
  final bool hepaticImpaired;
  final String allergies;
  final String currentMeds;

  const BestDrugQuery({
    required this.text,
    required this.domain,
    this.species = 'dog',
    this.breed = '',
    this.ageYears,
    this.weightKg,
    this.pregnant = false,
    this.lactating = false,
    this.renalImpaired = false,
    this.hepaticImpaired = false,
    this.allergies = '',
    this.currentMeds = '',
  });
}

/// تنبيه مرتبطة بنتيجة
class DrugFlag {
  final String level; // red | yellow
  final String text;
  const DrugFlag(this.level, this.text);
}

/// نتيجة دواء مرشّح
class BestDrugResult {
  final String nameAr;
  final String nameEn;
  final String brand;
  final String dose;
  final String route;
  final String durationFreq;
  final String contraindications;
  final String interactions;
  final String alternative;
  final String sourceReviewed;
  final bool rx;
  final bool confirmed;
  final bool vetSection;
  final List<DrugFlag> flags;
  final int score;

  const BestDrugResult({
    required this.nameAr,
    required this.nameEn,
    required this.brand,
    required this.dose,
    required this.route,
    required this.durationFreq,
    required this.contraindications,
    required this.interactions,
    required this.alternative,
    required this.sourceReviewed,
    required this.rx,
    required this.confirmed,
    required this.vetSection,
    required this.flags,
    required this.score,
  });
}

/// كلمات حالة خطرة → تنبيه أحمر بالتحويل الفوري
const List<String> kDangerWords = [
  'نزيف',
  'صعوبة تنفس',
  'ضيق نفس',
  'لا يتنفس',
  'تشنج',
  'صرع',
  'تسمم',
  'مسموم',
  'ابتلع مادة',
  'فقدان وعي',
  'صدمة',
  'غيبوبة',
];

/// كشف الحالات الخطرة — تُعرض بتنبيه أحمر بالتحويل الفوري
List<String> detectEmergency(String text) {
  final t = _norm(text);
  return kDangerWords.where((w) => t.contains(_norm(w))).toList();
}

String _norm(String s) {
  var x = s.toLowerCase();
  x = x.replaceAll(RegExp('[ً-ْٰ]'), '');
  x = x.replaceAll(RegExp('[أإآٱ]'), 'ا');
  x = x.replaceAll('ة', 'ه');
  x = x.replaceAll('ى', 'ي');
  x = x.replaceAll('ؤ', 'و');
  x = x.replaceAll('ئ', 'ي');
  return x;
}

List<String> _tokens(String s) => _norm(s)
    .split(RegExp('[^ء-يA-Za-z0-9%]+'))
    .where((w) => w.length > 1)
    .toList();

bool _hit(String textNorm, String key) {
  final k = _norm(key);
  if (k.length < 2) return false;
  return textNorm.contains(k);
}

/// البحث عن أفضل3–5 أدوية للحالة
List<BestDrugResult> findBestDrugs(BestDrugQuery q) {
  final text = q.text.trim();
  if (text.isEmpty) return [];
  final tNorm = _norm(text);
  final tTokens = _tokens(text);
  final out = <BestDrugResult>[];

  if (q.domain == 'human') {
    for (final d in [...kHumanDrugs, ...kMedDrops.where((d) => d.domain == 'human')]) {
      final r = _scoreMedDrug(d, q, tNorm, tTokens);
      if (r != null) out.add(r);
    }
  } else {
    // قطرات/أدوية بيطريية منشأها بشري
    for (final d in kMedDrops.where((d) => d.domain == 'vet')) {
      final r = _scoreMedDrug(d, q, tNorm, tTokens);
      if (r != null) out.add(r);
    }
    // قاعدة الأدوية البيطرية + استخراج عبر الأمراض المطابقة
    out.addAll(_scoreVetDrugs(q, tNorm, tTokens));
  }

  out.sort((a, b) => b.score.compareTo(a.score));
  final seen = <String>{};
  final top = <BestDrugResult>[];
  for (final r in out) {
    if (seen.add(r.nameAr)) top.add(r);
    if (top.length >= 5) break;
  }
  return top;
}

BestDrugResult? _scoreMedDrug(
    MedDrug d, BestDrugQuery q, String tNorm, List<String> tTokens) {
  if (q.domain != d.domain) return null;

  // فلتر النوع (بيطري)
  if (d.domain == 'vet' &&
      d.speciesKeys.isNotEmpty &&
      !d.speciesKeys.contains(q.species)) {
    return null;
  }

  // مطابقة الدلالة
  var score = 0;
  var matched = false;
  for (final k in d.indKeys) {
    if (_hit(tNorm, k)) {
      score += 10;
      matched = true;
    }
  }
  if (_hit(tNorm, d.ar)) {
    score += 25;
    matched = true;
  }
  if (_hit(tNorm, d.active)) {
    score += 15;
    matched = true;
  }
  if (_hit(tNorm, d.brand)) {
    score += 18;
    matched = true;
  }
  if (!matched) return null;

  final flags = <DrugFlag>[];

  // الحساسية — استبعاد
  if (q.allergies.trim().isNotEmpty) {
    for (final a in _tokens(q.allergies)) {
      for (final ak in [...d.allergyKeys, _norm(d.active)]) {
        if (ak.isNotEmpty && (_norm(ak).contains(a) || a.contains(_norm(ak)))) {
          flags.add(DrugFlag('red',
              'حساسية معروفة: ${d.active} — لا يُستخدم'));
          return null;
        }
      }
    }
  }

  // الحمل — استبعاد للممنوع، تحذير للحذر
  if (q.pregnant) {
    final p = _norm(d.pregnancy);
    if (p.contains('ممنوع')) {
      flags.add(const DrugFlag('red', 'محظور أثناء الحمل — استبدال بديل'));
      return null;
    }
    if (p.contains('حذر') || p.contains('استشر') || p.contains('إشراف')) {
      flags.add(DrugFlag('yellow', 'الحمل: ${d.pregnancy}'));
    }
    if (p.contains('تجنب')) {
      flags.add(DrugFlag('yellow', 'الحمل: ${d.pregnancy}'));
    }
  }
  if (q.lactating) {
    final l = _norm(d.lactation);
    if (l.contains('ممنوع')) {
      flags.add(const DrugFlag('red', 'محظور أثناء الرضاعة — استبدال بديل'));
      return null;
    }
    if (l.contains('تجنب') || l.contains('دخل الحليب') || l.contains('استشر')) {
      flags.add(DrugFlag('yellow', 'الرضاعة: ${d.lactation}'));
    }
  }

  // الكلى/الكبد
  if (q.renalImpaired) {
    final r = _norm(d.renal);
    if (r.contains('ممنوع')) {
      flags.add(const DrugFlag('red', 'قصور كلوي: محظور هذا الدواء'));
      return null;
    }
    if (r.contains('حذر') || r.contains('تعديل') || r.contains('بوضعي') || r.contains('مراقب')) {
      flags.add(DrugFlag('yellow', 'الكلى: ${d.renal}'));
    }
  }
  if (q.hepaticImpaired) {
    final h = _norm(d.hepatic);
    if (h.contains('ممنوع')) {
      flags.add(const DrugFlag('red', 'قصور كبدي: محظور هذا الدواء'));
      return null;
    }
    if (h.contains('حذر') || h.contains('تعديل') || h.contains('مراقب')) {
      flags.add(DrugFlag('yellow', 'الكبد: ${d.hepatic}'));
    }
  }

  // تداخلات مع الأدوية الحالية
  if (q.currentMeds.trim().isNotEmpty) {
    final iNorm = _norm(d.interactions);
    for (final m in _tokens(q.currentMeds)) {
      if (m.length > 3 && iNorm.contains(m)) {
        flags.add(DrugFlag('yellow', 'تداخل محتمل مع: $m — راجع الطبيب/الصيدلي'));
      }
    }
  }

  if (!d.confirmed) {
    flags.add(const DrugFlag('yellow', 'معلومة غير مؤكدة — تحقق من العبوة/الصيدلي'));
  }

  // الجرعة المحسوبة على الوزن
  var doseLine = d.dose;
  if (d.mgPerKg != null && q.weightKg != null && q.weightKg! > 0) {
    final per = d.mgPerKg!;
    final total = (per * q.weightKg!).round();
    doseLine =
        '${per.toStringAsFixed(per.truncateToDouble() == per ? 0 : 1)} مجم/كجم × ${q.weightKg!.toStringAsFixed(1)} كجم = $total مجم — ${d.dose}';
  }

  return BestDrugResult(
    nameAr: d.ar,
    nameEn: d.en,
    brand: d.brand,
    dose: doseLine,
    route: _routeLabel(d.route, d.form),
    durationFreq: '${d.frequency} — المدة: ${d.duration}',
    contraindications: d.contraindications,
    interactions: d.interactions,
    alternative: d.alternative,
    sourceReviewed: '${d.source} — مراجعة: ${d.reviewed}',
    rx: d.rx,
    confirmed: d.confirmed,
    vetSection: d.domain == 'vet',
    flags: flags,
    score: score,
  );
}

/// مسارات الأدوية البيطرية: مطابقة مباشرة + عبر الأمراض المطابقة للحالة
List<BestDrugResult> _scoreVetDrugs(
    BestDrugQuery q, String tNorm, List<String> tTokens) {
  final out = <BestDrugResult>[];
  final speciesOk = (Drug d) => d.doses.containsKey(q.species);

  //1) مطابقة مباشرة بالاسم/المجموعة/الملاحظات
  for (final d in kDrugs) {
    if (!speciesOk(d)) continue;
    var score = 0;
    var matched = false;
    if (_hit(tNorm, d.ar)) {
      score += 25;
      matched = true;
    }
    if (_hit(tNorm, d.en)) {
      score += 20;
      matched = true;
    }
    if (_hit(tNorm, d.group)) {
      score += 8;
      matched = true;
    }
    if (_hit(tNorm, d.notes)) {
      score += 6;
      matched = true;
    }
    if (!matched) continue;
    out.add(_vetResult(d, q, score, []));
  }

  //2) عبر أمراض مطابقة → علاجها يذكر أسماء أدوية
  final diseaseHits = <Disease, int>{};
  for (final dz in kDiseases) {
    var s = 0;
    if (_hit(tNorm, dz.ar)) s += 20;
    for (final sym in dz.symptoms) {
      final label = symptomLabelById(sym, sym);
      if (_hit(tNorm, label)) s += 6;
    }
    for (final w in _tokens(dz.ar)) {
      if (w.length > 3 && tTokens.contains(w)) s += 5;
    }
    if (s > 0) diseaseHits[dz] = s;
  }
  final sortedDz = diseaseHits.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  for (final e in sortedDz.take(2)) {
    final treat = _norm(e.key.treatment);
    for (final d in kDrugs) {
      if (!speciesOk(d)) continue;
      if (treat.contains(_norm(d.ar))) {
        out.add(_vetResult(d, q, 20 + e.value, [
          DrugFlag('yellow', 'مطابقة عبر التشخيص: ${e.key.ar}'),
        ]));
      }
    }
  }
  return out;
}

BestDrugResult _vetResult(Drug d, BestDrugQuery q, int score,
    List<DrugFlag> extraFlags) {
  final sd = d.doses[q.species]!;
  final flags = <DrugFlag>[...extraFlags];

  // حساسية: تحقق يدوي إذا ذُكرت في النص
  if (q.allergies.trim().isNotEmpty) {
    final combined = _norm('${d.ar} ${d.en} ${d.group} ${d.notes}');
    for (final a in _tokens(q.allergies)) {
      if (a.length > 3 && combined.contains(a)) {
        flags.add(DrugFlag('red',
            'حساسية مكتوبة ($a) قد تنطبق — تحقق من المادة الفعالة مع الطبيب'));
        score -= 30;
      }
    }
  }

  var doseLine = sd.text;
  if (sd.mgPerKg != null && q.weightKg != null && q.weightKg! > 0) {
    final per = sd.mgPerKg!;
    final total = per * q.weightKg!;
    final totalStr =
        total == total.truncateToDouble() ? total.toInt().toString() : total.toStringAsFixed(1);
    doseLine =
        '${per.toStringAsFixed(per.truncateToDouble() == per ? 0 : 1)} مجم/كجم × ${q.weightKg!.toStringAsFixed(1)} كجم = $totalStr — ${sd.text}';
  }

  // الحمل/الرضاعة للمواد البيطرية: من الملاحظات إن وُجدت وإلا تنبيه صريح
  var pregLine = d.notes;
  if (!_norm(d.notes).contains('حمل')) {
    pregLine = 'لم تُشر بيانات خاصة بالحمل في المرجع — استشر الطبيب البيطري';
  }
  if (q.pregnant && _norm(d.notes).contains('حمل')) {
    flags.add(DrugFlag('yellow', 'الحمل: ${d.notes}'));
  }

  return BestDrugResult(
    nameAr: d.ar,
    nameEn: d.en,
    brand: d.brand,
    dose: doseLine,
    route: sd.route.isNotEmpty ? sd.route : 'حسب الطبيب',
    durationFreq:
        'الجرعة: ${sd.text} — فترة السحب: ${d.withdrawal}',
    contraindications: '$pregLine\nموانع/ملاحظات: ${d.notes}',
    interactions: 'غير مدرج كقائمة تداخلات في المرجع — أبلغ الطبيب بكل الأدوية',
    alternative: 'بديل من نفس المجموعة (${d.group}) حسب الطبيب البيطري',
    sourceReviewed: 'Plumb\'s/Merck (قاعدة الأدوية) — مراجعة: 12/2026',
    rx: true,
    confirmed: true,
    vetSection: true,
    flags: flags,
    score: score,
  );
}

String _routeLabel(String route, String form) {
  switch (route) {
    case 'eye':
      return 'عين (موضعي) — $form';
    case 'ear':
      return 'أذن (موضعي) — $form';
    case 'topical':
      return 'موضعي — $form';
    case 'inhalation':
      return 'استنشاق — $form';
    case 'injection':
      return 'حقن — $form';
    default:
      return 'فموي — $form';
  }
}
