import 'package:flutter/material.dart';
import '../data/drugs.dart';
import '../data/symptoms.dart';

/// لغة التطبيق — الافتراضي إنجليزي مع تبديل عربي/إنجليزي
class AppLang {
  static final ValueNotifier<String> code = ValueNotifier<String>('ar');

  static bool get isEn => code.value == 'en';

  static void toggle() => code.value = isEn ? 'ar' : 'en';
}

/// نص ثنائي اللغة: L('English', 'عربي')
String L(String en, String ar) => AppLang.isEn ? en : ar;

/// تسمية عرض حسب اللغة
String symptomLabel(Symptom s) => AppLang.isEn ? (s.en ?? s.ar) : s.ar;

const Map<String, String> kGroupEn = {
  'عام': 'General',
  'التنفسي': 'Respiratory',
  'الهضمي': 'Gastrointestinal',
  'الجلد والريش': 'Skin & coat',
  'العصبي': 'Neurologic',
  'العيني': 'Eye',
  'الدم': 'Blood',
  'البول': 'Urinary',
  'الإنجابي والضرع': 'Reproduction & udder',
  'الحركي': 'Musculoskeletal',
};

String groupLabel(String g) => AppLang.isEn ? (kGroupEn[g] ?? g) : g;

const Map<String, String> kSpeciesEn = {
  'cattle': 'Cattle',
  'sheep': 'Sheep',
  'goat': 'Goat',
  'horse': 'Horse',
  'dog': 'Dog',
  'cat': 'Cat',
  'camel': 'Camel',
  'rabbit': 'Rabbit',
  'bird': 'Bird',
  'poultry': 'Poultry',
  'swine': 'Swine',
  'pig': 'Swine',
  'fish': 'Fish',
};

const Map<String, String> kDrugGroupEn = {
  'مضادات حيوية': 'Antibiotics',
  'مضادات طفيليات': 'Antiparasitics',
  'لقاحات': 'Vaccines',
  'مصالح وأمصال': 'Sera & vaccines',
  'مصالح وأمضي': 'Sera & vaccines',
  'تعقيم وموضعي': 'Topical & antiseptic',
  'معوي ودعم': 'Gastrointestinal & support',
  'خواض ومسكنات': 'Antipyretics & analgesics',
  'طوارئ ومسكّنات': 'Emergency & analgesics',
  'هرمونات ومحاليل': 'Hormones & fluids',
  'أدوية بشرية (تُستخدم بيطرياً في مصر)': 'Human medicines (used off-label in Egypt)',
  'مضادات فطرية': 'Antifungals',
  'مضادات فيروسية': 'Antivirals',
  'قلبية ووعائية': 'Cardiovascular',
  'عين وأذن': 'Ophthalmic & Otic',
  'فيتامينات ومكملات': 'Vitamins & Supplements',
  'مسكنات ومضادات التهاب': 'NSAIDs & Analgesics',
};

String drugGroupLabel(String g) => AppLang.isEn ? (kDrugGroupEn[g] ?? g) : g;

const Map<String, String> kVideoCatEn = {
  'xray': 'Radiography',
  'ultra': 'Ultrasound',
  'surg': 'Surgery',
};

String speciesName(String key) =>
    AppLang.isEn ? (kSpeciesEn[key] ?? key) : (kSpecies[key] ?? key);

const Map<String, String> kNavleCatEn = {
  'طب الكلاب': 'Canine medicine',
  'طب القطط': 'Feline medicine',
  'طب الخيول': 'Equine medicine',
  'الحيوانات المنتجة': 'Food animals',
  'الخنزير': 'Swine',
  'الدواجن والطيور': 'Poultry & birds',
  'الحيوانات الصغيرة': 'Small mammals & exotics',
  'الصحة العامة': 'Public health',
  'الأدوية والسموم': 'Pharmacology & toxicology',
  'الجراحة والتشخيص': 'Surgery & diagnostics',
  'المهن والأخلاق': 'Professional & ethics',
};

String navleCatLabel(String g) =>
    AppLang.isEn ? (kNavleCatEn[g] ?? g) : g;

const Map<String, String> kGalleryCatEn = {
  'الجلد والريش': 'Skin & coat',
  'الأذن والعين': 'Ear & eye',
  'التنفسي': 'Respiratory',
  'الهضمي': 'Gastrointestinal',
  'الدم والأكسجة': 'Blood & oxygen',
  'العصبي والحركي': 'Neuro & orthopedic',
  'البول والوزن': 'Urinary & weight',
};

String galleryCatLabel(String g) =>
    AppLang.isEn ? (kGalleryCatEn[g] ?? g) : g;

/// تسمية عرض حسب اللغة بمعرف العرض (مع ارتداد لنص بديل)
String symptomLabelById(String id, String fallback) {
  for (final x in kSymptoms) {
    if (x.id == id) return symptomLabel(x);
  }
  return fallback;
}
