/// قائمة الأعراض (Symptoms) — مفتاح التشخيص بالأعراض
class Symptom {
  final String id;
  final String ar;
  final String group;

  const Symptom({required this.id, required this.ar, required this.group});
}

const List<Symptom> kSymptoms = [
  // عام
  Symptom(id: 'fever', ar: 'ارتفاع حرارة / حمى', group: 'عام'),
  Symptom(id: 'depression', ar: 'اكتئاب / خمول / تبعثر', group: 'عام'),
  Symptom(id: 'anorexia', ar: 'فقدان الشهية', group: 'عام'),
  Symptom(id: 'weight_loss', ar: 'هزال / فقدان وزن', group: 'عام'),
  Symptom(id: 'sudden_death', ar: 'نفوق مفاجئ', group: 'عام'),
  Symptom(id: 'cluster_deaths', ar: 'نفوق جماعي', group: 'عام'),
  Symptom(id: 'weakness', ar: 'ضعف عام / صعوبة قيام', group: 'عام'),
  Symptom(id: 'dehydration', ar: 'جفاف (جلد مطوي، عين غائرة)', group: 'عام'),
  Symptom(id: 'bleeding_orifices', ar: 'نزف من الفتحات (أنف/فم)', group: 'عام'),

  // الدم
  Symptom(id: 'anemia', ar: 'شحوب المخاطيات / فقر دم', group: 'الدم'),
  Symptom(id: 'jaundice', ar: 'اصفرار المخاطيات والعين', group: 'الدم'),

  // الجلد والريش
  Symptom(id: 'skin_nodules', ar: 'عروق/حبات جلدية متعددة', group: 'الجلد والريش'),
  Symptom(id: 'pruritus', ar: 'حكة شديدة', group: 'الجلد والريش'),
  Symptom(id: 'crusts', ar: 'قشور وتجعد الجلد', group: 'الجلد والريش'),
  Symptom(id: 'ulcers', ar: 'تقرحات (فم/أنف/جلد)', group: 'الجلد والريش'),
  Symptom(id: 'blisters', ar: 'فقاعات في الفم أو الحوافر', group: 'الجلد والريش'),
  Symptom(id: 'facial_edema', ar: 'تورم الوجه/الشفاه/ذقن الزجاج', group: 'الجلد والريش'),
  Symptom(id: 'abscess', ar: 'خراج (تورم مملوء بالقيح)', group: 'الجلد والريش'),
  Symptom(id: 'muscle_swelling', ar: 'تورم عضلي متيبس', group: 'الجلد والريش'),
  Symptom(id: 'lymph_swelling', ar: 'تورم الغدد اللمفاوية', group: 'الجلد والريش'),
  Symptom(id: 'alopecia', ar: 'تساقط شعر/ريش ببقع', group: 'الجلد والريش'),
  Symptom(id: 'ruffled_feathers', ar: 'ريش منفوش (دواجن)', group: 'الجلد والريش'),

  // الهضمي
  Symptom(id: 'diarrhea', ar: 'إسهال', group: 'الهضمي'),
  Symptom(id: 'bloody_diarrhea', ar: 'إسهال دموي', group: 'الهضمي'),
  Symptom(id: 'green_stool', ar: 'براز أخضر (دواجن)', group: 'الهضمي'),
  Symptom(id: 'vomiting', ar: 'تقيؤ', group: 'الهضمي'),
  Symptom(id: 'bloat', ar: 'انتفاخ البطن', group: 'الهضمي'),
  Symptom(id: 'salivation', ar: 'لعاب زائد / رغوة الفم', group: 'الهضمي'),
  Symptom(id: 'colic', ar: 'قلق، دوس متكرر، تقيؤ (مغص)', group: 'الهضمي'),

  // التنفسي
  Symptom(id: 'cough', ar: 'سعال', group: 'التنفسي'),
  Symptom(id: 'sneeze', ar: 'عطس', group: 'التنفسي'),
  Symptom(id: 'nasal_discharge', ar: 'إفرازات أنفية', group: 'التنفسي'),
  Symptom(id: 'dyspnea', ar: 'ضيق تنفس / تنفس مفتوح الفم', group: 'التنفسي'),

  // العصبي
  Symptom(id: 'convulsions', ar: 'تشنجات', group: 'العصبي'),
  Symptom(id: 'ataxia', ar: 'عدم توازن / تجوال', group: 'العصبي'),
  Symptom(id: 'paralysis', ar: 'شلل / عدم قدرة على الوقوف', group: 'العصبي'),
  Symptom(id: 'circling', ar: 'دوران في مكانه', group: 'العصبي'),
  Symptom(id: 'aggression', ar: 'تغير سلوك / عدوانية', group: 'العصبي'),
  Symptom(id: 'head_pressing', ar: 'ضغط الرأس على الجدار', group: 'العصبي'),
  Symptom(id: 'blindness', ar: 'فقدان البصر المفاجئ', group: 'العصبي'),
  Symptom(id: 'stiffness', ar: 'تيبس الجسم وصعوبة الحركة', group: 'العصبي'),

  // الإنجابي والضرع
  Symptom(id: 'abortion', ar: 'إجهاض', group: 'الإنجابي والضرع'),
  Symptom(id: 'vaginal_discharge', ar: 'إفرازات مهبلية', group: 'الإنجابي والضرع'),
  Symptom(id: 'retained_placenta', ar: 'ركود المشيمة', group: 'الإنجابي والضرع'),
  Symptom(id: 'udder_edema', ar: 'تورم واحمرار الضرع', group: 'الإنجابي والضرع'),
  Symptom(id: 'milk_clots', ar: 'خرطوط/تلوث في اللبن', group: 'الإنجابي والضرع'),
  Symptom(id: 'milk_drop', ar: 'انخفاض مفاجئ في إنتاج اللبن', group: 'الإنجابي والضرع'),

  // الحركي
  Symptom(id: 'lameness', ar: 'عرج', group: 'الحركي'),
  Symptom(id: 'joint_swelling', ar: 'تورم مفصل', group: 'الحركي'),

  // البول
  Symptom(id: 'anuria', ar: 'توقف البول / صعوبة التبول', group: 'البول'),
  Symptom(id: 'hematuria', ar: 'بول دموي', group: 'البول'),

  // العيني
  Symptom(id: 'ocular_discharge', ar: 'إفرازات عينية واصفرار العين', group: 'العيني'),
  Symptom(id: 'corneal_opacity', ar: 'تعتيم القرنية / العين الكبيرة', group: 'العيني'),

  Symptom(id: 'otorrhea', ar: 'إفرازات أذنية ورائحة كريهة', group: 'الجلد والريش'),
  Symptom(id: 'ascites', ar: 'استسقاء وتضخم البطن', group: 'الهضمي'),
  Symptom(id: 'pale_mucosa', ar: 'شحوب المخاطيات (فقر دم)', group: 'الدم'),
  Symptom(id: 'cyanosis', ar: 'زرقة المخاطيات (نقص أكسجين)', group: 'الدم'),
];

/// تجميع الأعراض حسب المجموعة
Map<String, List<Symptom>> symptomsByGroup() {
  final map = <String, List<Symptom>>{};
  for (final s in kSymptoms) {
    map.putIfAbsent(s.group, () => []).add(s);
  }
  return map;
}
