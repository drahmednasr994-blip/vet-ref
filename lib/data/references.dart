/// المراجع البيطرية العالمية والمصرية داخل التطبيق
class VetReference {
  final String ar;
  final String en;
  final String desc;
  final List<String> topics;
  final String? url; // رابط إن وجد (المراجع المجانية)
  final bool free;

  const VetReference({
    required this.ar,
    required this.en,
    required this.desc,
    required this.topics,
    this.url,
    this.free = false,
  });
}

const List<VetReference> kReferences = [
  VetReference(
    ar: 'مرجع ميرك البيطري',
    en: 'Merck Veterinary Manual',
    desc: 'الأشهر مرجع بيطري في العالم من شركة MSD — يغطي كل الحيوانات: '
        'أمراض، تشخيص، علاج، ودواء. منصة إلكترونية مجانية كاملة مع صور وإجراءات سريرية.',
    topics: ['أمراض مزمنة', 'طوارئ', 'جراحة', 'تغذية', 'صحة عامة', 'تشخيص مخبري'],
    url: 'https://www.merckvetmanual.com',
    free: true,
  ),
  VetReference(
    ar: 'eClinPath — كورنيل للتحليلات',
    en: 'eClinPath (Cornell University)',
    desc: 'كتاب إلكتروني مجاني من جامعة كورنيل لعلم الأمراض السريري: '
        'القيم المرجعية للتحاليل، أساسيات الفحوص، صور الدم والبول والبطانة '
        'الخلوية، وتحديات تشخيصية شهرية — مرجع ممتاز للنورمالات والمراجع.',
    topics: ['تحاليل', 'قيم مرجعية', 'أمراض دم', 'كيمياء حيوية', 'بول', 'خلايا'],
    url: 'https://eclinpath.com',
    free: true,
  ),
  VetReference(
    ar: 'Imaging Anatomy — تشريح الأشعة',
    en: 'Imaging Anatomy (Univ. of Illinois)',
    desc: 'أطلس مجاني من جامعة إلينوي لتشريح الأشعة الطبيعي للحيوانات '
        'المنزلية: صور أشعة سينية تفاعلية لكل منطقة في الجسم (كلاب وقطط وخيل) '
        'مع تظليل الهياكل — مثالي لمقارنة الصورة بالطبيعي.',
    topics: ['أشعة', 'تشريح', 'عظام', 'صدر', 'بطن', 'كلاب', 'قطط'],
    url: 'https://vetmed.illinois.edu/imaging_anatomy/index.html',
    free: true,
  ),
  VetReference(
    ar: 'The 5-Minute Veterinary Consult',
    en: 'Lippincott Williams & Wilkins',
    desc: 'المرجع السريري الأسرع للتشخيص والعلاج — ملخصات منظمة لكل مرض في صفحات قليلة، '
        'مثالي للاستجابة السريعة في العيادة أثناء الكشف.',
    topics: ['كلاب', 'قطط', 'أبقار', 'أغنام', 'خيل', 'دواجن'],
    url: 'https://www.google.com/search?q=The+5-Minute+Veterinary+Consult',
    free: false,
  ),
  VetReference(
    ar: 'Plumb\'s Veterinary Drug Handbook',
    en: "Plumb's",
    desc: 'المرجع الذهبي لجرعات الأدوية البيطرية — كل دواء: الجرعات لكل نوع، '
        'التداخلات، الآثار الجانبية، وفترات السحب بالتفصيل.',
    topics: ['جرعات', 'تداخلات دوائية', 'آثار جانبية', 'فترات سحب'],
    url: 'https://www.google.com/search?q=Plumb%27s+Veterinary+Drug+Handbook',
    free: false,
  ),
  VetReference(
    ar: 'Ettinger\'s Internal Medicine (Dogs & Cats)',
    en: 'Elsevier',
    desc: 'المرجع المعتمد لطب الأمراض الباطنية للكلاب والقطط — تشخيصات معمّقة '
        'ومراجعات حديثة لحالات العيادة اليومية.',
    topics: ['باطنة كلاب', 'باطنة قطط', 'أمراض كلى', 'قلبية', 'مناعية'],
    url: 'https://www.google.com/search?q=Ettinger+Internal+Medicine+Small+Animal',
    free: false,
  ),
  VetReference(
    ar: 'الدليل الدولي لصحة الحيوان (WOAH/OIE)',
    en: 'World Organisation for Animal Health',
    desc: 'معايير عالمية للأمراض المعدة والإبلاغ عنها — مرجع رسمي للأمراض العابرة '
        'للحدود مثل إنفلونزا الطيور والسعار والحمى القلاعية.',
    topics: ['أمراض معدة', 'معايير التبليغ', 'صحة عامة', 'أمان غذائي'],
    url: 'https://www.woah.org',
    free: true,
  ),
  VetReference(
    ar: 'الأمم المتحدة – FAO: الصحة الحيوانية',
    en: 'FAO Animal Health',
    desc: 'أدلة وبرامج تدريبية مجانية من منظمة الأغذية والزراعة — تطوير المربي، '
        'مكافحة الأمراض، وأنظمة الإنتاج الحيواني في المناطق الحارة.',
    topics: ['إرشاد مربي', 'مكافحة أمراض', 'تربية دواجن', 'أغنام وماعز'],
    url: 'https://www.fao.org/animal-health',
    free: true,
  ),
  VetReference(
    ar: 'كتالوج الأدوية البيطرية المسجلة (مصر)',
    en: 'Egyptian Veterinary Authority — Registered Drugs',
    desc: 'قائمة الأدوية البيطرية المسجلة رسمياً في مصر والشركات الموزعة لها — '
        'المرجع لتحديد الأدوية الأصلية والمعتمدة في السوق المحلي.',
    topics: ['أدوية مسجلة', 'شركات مصرية', 'استيراد', 'استعمالات معتمدة'],
    url: 'https://www.google.com/search?q=الهيئة+البيطرية+المسجلة+كتالوج+الأدوية+البيطرية',
    free: true,
  ),
  VetReference(
    ar: 'المراجع والمصادر التعليمية للبيطرية في مصر',
    en: 'Egyptian Veterinary Education',
    desc: 'محاضرات ومراجع كليات البيطرية المصرية (القاهرة، عين شمس، طنطا، الإسكندرية) '
        'ونقابة الأطباء البيطريين — دروس ومصادر عربية موثوقة.',
    topics: ['محاضرات عربية', 'امتحانات', 'أبحاث محلية', 'برامج وزارة الزراعة'],
    url: 'https://www.google.com/search?q=نقابة+الأطباء+البيطريين+مصر',
    free: true,
  ),
  VetReference(
    ar: 'برنامج الصحة الحيوانية (وزارة الزراعة)',
    en: 'National Animal Health Program — Egypt',
    desc: 'البرامج الرسمية للتلقيح (قلاعية، HS، جمرة، PPR) وحملات المكافحة '
        'وإبلاغ الأمراض في مصر — مصدر رسمي لمواعيد اللقاحات والإجراءات.',
    topics: ['برامج تلقيح', 'إبلاغ أمراض', 'حجر بيطري', 'حملات مكافحة'],
    url: 'https://www.google.com/search?q=وزارة+الزراعة+الهيئة+البيطرية+برامج+الصحة+الحيوانية',
    free: true,
  ),
];
