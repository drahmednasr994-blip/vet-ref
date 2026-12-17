/// قائمة الأعراض (Symptoms) — مفتاح التشخيص بالأعراض
class Symptom {
  final String id;
  final String ar;
  final String? en;
  final String group;

  const Symptom({required this.id, required this.ar, this.en, required this.group});
}

const List<Symptom> kSymptoms = [
  // عام
  Symptom(id: 'fever', ar: 'ارتفاع حرارة / حمى', en: 'Fever', group: 'عام'),
  Symptom(id: 'depression', ar: 'اكتئاب / خمول / تبعثر', en: 'Lethargy / depression', group: 'عام'),
  Symptom(id: 'anorexia', ar: 'فقدان الشهية', en: 'Loss of appetite', group: 'عام'),
  Symptom(id: 'weight_loss', ar: 'هزال / فقدان وزن', en: 'Weight loss', group: 'عام'),
  Symptom(id: 'sudden_death', ar: 'نفوق مفاجئ', en: 'Sudden death', group: 'عام'),
  Symptom(id: 'cluster_deaths', ar: 'نفوق جماعي', en: 'Multiple sudden deaths', group: 'عام'),
  Symptom(id: 'weakness', ar: 'ضعف عام / صعوبة قيام', en: 'Weakness', group: 'عام'),
  Symptom(id: 'dehydration', ar: 'جفاف (جلد مطوي، عين غائرة)', en: 'Dehydration', group: 'عام'),
  Symptom(id: 'bleeding_orifices', ar: 'نزف من الفتحات (أنف/فم)', en: 'Bleeding from body openings', group: 'عام'),

  // الدم
  Symptom(id: 'anemia', ar: 'شحوب المخاطيات / فقر دم', en: '', group: 'الدم'),
  Symptom(id: 'jaundice', ar: 'اصفرار المخاطيات والعين', en: '', group: 'الدم'),

  // الجلد والريش
  Symptom(id: 'skin_nodules', ar: 'عروق/حبات جلدية متعددة', en: 'Skin lumps / nodules', group: 'الجلد والريش'),
  Symptom(id: 'pruritus', ar: 'حكة شديدة', en: 'Severe itching', group: 'الجلد والريش'),
  Symptom(id: 'crusts', ar: 'قشور وتجعد الجلد', en: 'Crusts & scabby skin', group: 'الجلد والريش'),
  Symptom(id: 'ulcers', ar: 'تقرحات (فم/أنف/جلد)', en: 'Ulcers', group: 'الجلد والريش'),
  Symptom(id: 'blisters', ar: 'فقاعات في الفم أو الحوافر', en: 'Blisters', group: 'الجلد والريش'),
  Symptom(id: 'facial_edema', ar: 'تورم الوجه/الشفاه/ذقن الزجاج', en: 'Facial swelling', group: 'الجلد والريش'),
  Symptom(id: 'abscess', ar: 'خراج (تورم مملوء بالقيح)', en: 'Abscess', group: 'الجلد والريش'),
  Symptom(id: 'muscle_swelling', ar: 'تورم عضلي متيبس', en: 'Muscle swelling', group: 'الجلد والريش'),
  Symptom(id: 'lymph_swelling', ar: 'تورم الغدد اللمفاوية', en: 'Swollen lymph nodes', group: 'الجلد والريش'),
  Symptom(id: 'alopecia', ar: 'تساقط شعر/ريش ببقع', en: 'Hair / feather loss patches', group: 'الجلد والريش'),
  Symptom(id: 'ruffled_feathers', ar: 'ريش منفوش (دواجن)', en: '', group: 'الجلد والريش'),

  // الهضمي
  Symptom(id: 'diarrhea', ar: 'إسهال', en: 'Diarrhea', group: 'الهضمي'),
  Symptom(id: 'bloody_diarrhea', ar: 'إسهال دموي', en: 'Bloody diarrhea', group: 'الهضمي'),
  Symptom(id: 'green_stool', ar: 'براز أخضر (دواجن)', en: 'Green stool', group: 'الهضمي'),
  Symptom(id: 'vomiting', ar: 'تقيؤ', en: 'Vomiting', group: 'الهضمي'),
  Symptom(id: 'bloat', ar: 'انتفاخ البطن', en: 'Bloat / bloating', group: 'الهضمي'),
  Symptom(id: 'salivation', ar: 'لعاب زائد / رغوة الفم', en: 'Drooling / salivation', group: 'الهضمي'),
  Symptom(id: 'colic', ar: 'قلق، دوس متكرر، تقيؤ (مغص)', en: 'Colic (abdominal pain)', group: 'الهضمي'),

  // التنفسي
  Symptom(id: 'cough', ar: 'سعال', en: 'Cough', group: 'التنفسي'),
  Symptom(id: 'sneeze', ar: 'عطس', en: 'Sneezing', group: 'التنفسي'),
  Symptom(id: 'nasal_discharge', ar: 'إفرازات أنفية', en: 'Nasal discharge', group: 'التنفسي'),
  Symptom(id: 'dyspnea', ar: 'ضيق تنفس / تنفس مفتوح الفم', en: 'Difficulty breathing', group: 'التنفسي'),

  // العصبي
  Symptom(id: 'convulsions', ar: 'تشنجات', en: 'Seizures', group: 'العصبي'),
  Symptom(id: 'ataxia', ar: 'عدم توازن / تجوال', en: 'Unsteady gait (ataxia)', group: 'العصبي'),
  Symptom(id: 'paralysis', ar: 'شلل / عدم قدرة على الوقوف', en: 'Paralysis', group: 'العصبي'),
  Symptom(id: 'circling', ar: 'دوران في مكانه', en: 'Circling', group: 'العصبي'),
  Symptom(id: 'aggression', ar: 'تغير سلوك / عدوانية', en: 'Sudden aggression', group: 'العصبي'),
  Symptom(id: 'head_pressing', ar: 'ضغط الرأس على الجدار', en: 'Head pressing', group: 'العصبي'),
  Symptom(id: 'blindness', ar: 'فقدان البصر المفاجئ', en: '', group: 'العصبي'),
  Symptom(id: 'stiffness', ar: 'تيبس الجسم وصعوبة الحركة', en: 'Stiffness', group: 'العصبي'),

  // الإنجابي والضرع
  Symptom(id: 'abortion', ar: 'إجهاض', en: 'Abortion', group: 'الإنجابي والضرع'),
  Symptom(id: 'vaginal_discharge', ar: 'إفرازات مهبلية', en: 'Vaginal discharge', group: 'الإنجابي والضرع'),
  Symptom(id: 'retained_placenta', ar: 'ركود المشيمة', en: 'Retained placenta', group: 'الإنجابي والضرع'),
  Symptom(id: 'udder_edema', ar: 'تورم واحمرار الضرع', en: 'Udder swelling', group: 'الإنجابي والضرع'),
  Symptom(id: 'milk_clots', ar: 'خرطوط/تلوث في اللبن', en: 'Clots in milk', group: 'الإنجابي والضرع'),
  Symptom(id: 'milk_drop', ar: 'انخفاض مفاجئ في إنتاج اللبن', en: 'Sudden drop in milk yield', group: 'الإنجابي والضرع'),

  // الحركي
  Symptom(id: 'lameness', ar: 'عرج', en: 'Lameness', group: 'الحركي'),
  Symptom(id: 'joint_swelling', ar: 'تورم مفصل', en: 'Joint swelling', group: 'الحركي'),

  // البول
  Symptom(id: 'anuria', ar: 'توقف البول / صعوبة التبول', en: 'Difficulty / no urination', group: 'البول'),
  Symptom(id: 'hematuria', ar: 'بول دموي', en: 'Blood in urine', group: 'البول'),

  // العيني
  Symptom(id: 'ocular_discharge', ar: 'إفرازات عينية واصفرار العين', en: 'Eye discharge / yellow eyes', group: 'العيني'),
  Symptom(id: 'corneal_opacity', ar: 'تعتيم القرنية / العين الكبيرة', en: 'Cloudy cornea', group: 'العيني'),

  Symptom(id: 'otorrhea', ar: 'إفرازات أذنية ورائحة كريهة', en: 'Ear discharge', group: 'الجلد والريش'),
  Symptom(id: 'ascites', ar: 'استسقاء وتضخم البطن', en: 'Distended abdomen (ascites)', group: 'الهضمي'),
  Symptom(id: 'pale_mucosa', ar: 'شحوب المخاطيات (فقر دم)', en: 'Pale gums (anemia)', group: 'الدم'),
  Symptom(id: 'cyanosis', ar: 'زرقة المخاطيات (نقص أكسجين)', en: 'Blue gums (cyanosis)', group: 'الدم'),
];

/// تجميع الأعراض حسب المجموعة
Map<String, List<Symptom>> symptomsByGroup() {
  final map = <String, List<Symptom>>{};
  for (final s in kSymptoms) {
    map.putIfAbsent(s.group, () => []).add(s);
  }
  return map;
}
