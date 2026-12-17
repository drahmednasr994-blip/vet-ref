/// صور استرشادية للأعراض — معرض بصري يساعد الطبيب على التعرف على العرض
class SymptomImage {
  final String symptomId;
  final String title;
  final String category;
  final String note;
  final String file;

  const SymptomImage({
    required this.symptomId,
    required this.title,
    required this.category,
    required this.note,
    required this.file,
  });
}

const List<SymptomImage> kSymptomImages = [
  // الجلد والريش
  SymptomImage(
    symptomId: 'pruritus',
    title: 'حكة شديدة',
    category: 'الجلد والريش',
    note: 'الحيوان يحك نفسه باستمرار أو يفرك بالأرض — لاحظ أماكن الحكة والاحمرار.',
    file: 'assets/img/sym/pruritus.jpg',
  ),
  SymptomImage(
    symptomId: 'alopecia',
    title: 'تساقط شعر/ريش ببقع',
    category: 'الجلد والريش',
    note: 'بقع صلعاء مستديرة أو متناثرة مع أو بدون قشور — الفطر والجرب أشهر أسبابها.',
    file: 'assets/img/sym/alopecia.jpg',
  ),
  SymptomImage(
    symptomId: 'crusts',
    title: 'قشور وتجعد الجلد',
    category: 'الجلد والريش',
    note: 'طبقة قشرية فوق الجلد أو قشور صفراء/رمادية — دليل التهاب أو عدوى جلدية.',
    file: 'assets/img/sym/crusts.jpg',
  ),
  SymptomImage(
    symptomId: 'skin_nodules',
    title: 'حبات/عروق جلدية',
    category: 'الجلد والريش',
    note: 'نتوءات تحت الجلد أو على سطحه — قد تكون ديدان أو ورم أو التهاب غدة.',
    file: 'assets/img/sym/skin_nodules.jpg',
  ),

  // الأذن والعين
  SymptomImage(
    symptomId: 'otitis',
    title: 'التهاب الأذن',
    category: 'الأذن والعين',
    note: 'رأس مائل + حكة أذن + احمرار داخل الأذن — التهاب أذن وسطى أو خارجية.',
    file: 'assets/img/sym/otitis.jpg',
  ),
  SymptomImage(
    symptomId: 'otorrhea',
    title: 'إفرازات أذنية',
    category: 'الأذن والعين',
    note: 'سوائل بنية أو صفراء تخرج من الأذن مع رائحة كريهة — عدوى تحتاج فحص.',
    file: 'assets/img/sym/otorrhea.jpg',
  ),
  SymptomImage(
    symptomId: 'ocular_discharge',
    title: 'إفرازات عينية',
    category: 'الأذن والعين',
    note: 'دموع أو قيح من العين + احمرار — التهاب القرنية أو نزلة برد أو سدّ مجرى.',
    file: 'assets/img/sym/ocular_discharge.jpg',
  ),
  SymptomImage(
    symptomId: 'corneal_opacity',
    title: 'تعتيم القرنية',
    category: 'الأذن والعين',
    note: 'العين تبدو ضبابية أو زرقاء/بيضاء — قرحة أو تغير داخل العين يتطلب فحصاً عاجلاً.',
    file: 'assets/img/sym/corneal_opacity.jpg',
  ),

  // التنفسي
  SymptomImage(
    symptomId: 'nasal_discharge',
    title: 'إفرازات أنفية',
    category: 'التنفسي',
    note: 'سائل شفاف أو قيح من الأنف — نزلة برد أو التهاب جيوب أو أجسام غريبة.',
    file: 'assets/img/sym/nasal_discharge.jpg',
  ),
  SymptomImage(
    symptomId: 'sneeze',
    title: 'عطس متكرر',
    category: 'التنفسي',
    note: 'عطس مستمر مع أو بدون إفرازات — علامة مبكرة لالتهاب تنفسي علوي.',
    file: 'assets/img/sym/sneeze.jpg',
  ),
  SymptomImage(
    symptomId: 'cough',
    title: 'سعال',
    category: 'التنفسي',
    note: 'صوت سعال جاف أو مبلل — لاحظ هل يقذف بلغم؟ هل يصاحبه ضيق نفس؟',
    file: 'assets/img/sym/cough.jpg',
  ),
  SymptomImage(
    symptomId: 'dyspnea',
    title: 'ضيق تنفس',
    category: 'التنفسي',
    note: 'فم مفتوح، صدر يتحرك بسرعة، وضعية طحن — طوارئ تنفسية فورية.',
    file: 'assets/img/sym/dyspnea.jpg',
  ),

  // الهضمي
  SymptomImage(
    symptomId: 'vomiting',
    title: 'تقيؤ',
    category: 'الهضمي',
    note: 'خرج محتويات المعدة بجهد — سجل عدد المرات ولون المحتوى ووجود دم.',
    file: 'assets/img/sym/vomiting.jpg',
  ),
  SymptomImage(
    symptomId: 'diarrhea',
    title: 'إسهال',
    category: 'الهضمي',
    note: 'براز لين أو مائي أكثر من طبيعي — لاحظ اللون والرائحة والدم المختلط.',
    file: 'assets/img/sym/diarrhea.jpg',
  ),
  SymptomImage(
    symptomId: 'bloody_diarrhea',
    title: 'إسهال دموي',
    category: 'الهضمي',
    note: 'دم أحمر زاهٍ أو براز مثل القار — إشارة عدوى أو التهاب معوي شديد.',
    file: 'assets/img/sym/bloody_diarrhea.jpg',
  ),
  SymptomImage(
    symptomId: 'ascites',
    title: 'استسقاء وتضخم بطن',
    category: 'الهضمي',
    note: 'بطن منتفخ يتدلى جانبياً مع اهتزاز — سوائل داخل البطن تدل على خلل أعضاء.',
    file: 'assets/img/sym/ascites.jpg',
  ),

  // الدم والأكسجة
  SymptomImage(
    symptomId: 'jaundice',
    title: 'اصفرار المخاطيات',
    category: 'الدم والأكسجة',
    note: 'لثة وعين بلون أصفر — كبد أو دم متلف أو صفراء الولدان.',
    file: 'assets/img/sym/jaundice.jpg',
  ),
  SymptomImage(
    symptomId: 'pale_mucosa',
    title: 'شحوب المخاطيات',
    category: 'الدم والأكسجة',
    note: 'لثة بيضاء أو وردية فاتحة بدلاً من الوردي — فقر دم أو نزيف داخلي.',
    file: 'assets/img/sym/pale_mucosa.jpg',
  ),
  SymptomImage(
    symptomId: 'cyanosis',
    title: 'زرقة المخاطيات',
    category: 'الدم والأكسجة',
    note: 'لثة أو لسان بلون أزرق — نقص أكسجة حاد = طوارئ تنفسية فورية.',
    file: 'assets/img/sym/cyanosis.jpg',
  ),

  // العصبي والحركي
  SymptomImage(
    symptomId: 'convulsions',
    title: 'نوبات تشنج',
    category: 'العصبي والحركي',
    note: 'سقطة مع تصلب واهتزاز ثم ارتخاء — سجل مدة النوبة وعدد مراتها بالفيديو.',
    file: 'assets/img/sym/convulsions.jpg',
  ),
  SymptomImage(
    symptomId: 'ataxia',
    title: 'عدم توازن / تجوال',
    category: 'العصبي والحركي',
    note: 'مشي متأرجح أو دوار أو اصطدام بالأجسام — خلل في الأذن الوسطى أو الدماغ.',
    file: 'assets/img/sym/ataxia.jpg',
  ),
  SymptomImage(
    symptomId: 'lameness',
    title: 'عرج',
    category: 'العصبي والحركي',
    note: 'رفع مخالب أو عدم وضع الوزن على الطرف — ابحث عن تورم أو كسر أو جرح.',
    file: 'assets/img/sym/lameness.jpg',
  ),

  // البول والوزن
  SymptomImage(
    symptomId: 'hematuria',
    title: 'بول دموي',
    category: 'البول والوزن',
    note: 'بول بلون وردي إلى أحمر قاني — التهاب مثانة أو حصوات أو رض.',
    file: 'assets/img/sym/hematuria.jpg',
  ),
  SymptomImage(
    symptomId: 'weight_loss',
    title: 'هزال / فقدان وزن',
    category: 'البول والوزن',
    note: 'تنحيف رغم الأكل الطبيعي — افحص الأسنان والدود والكلى والغدة الدرقية.',
    file: 'assets/img/sym/weight_loss.jpg',
  ),
];

/// تجميع الصور حسب الفئة لعرض المعرض
Map<String, List<SymptomImage>> symptomImagesByCategory() {
  final map = <String, List<SymptomImage>>{};
  for (final s in kSymptomImages) {
    map.putIfAbsent(s.category, () => []).add(s);
  }
  return map;
}
