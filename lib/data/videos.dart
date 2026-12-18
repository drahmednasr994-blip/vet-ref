/// الفيديوهات التعليمية — رابط يوتيوب محدد لكل زرار (مش صفحة بحث)
class EduVideo {
  final String ar;
  final String desc;
  final String cat; // xray | ultra | surg
  final String url;

  const EduVideo({required this.ar, required this.desc, required this.cat, required this.url});
}

const Map<String, String> kVideoCats = {
  'xray': 'الأشعة (Radiography)',
  'ultra': 'السونار (Ultrasound)',
  'surg': 'العمليات (Surgery)',
};

const List<EduVideo> kVideos = [
  // ===== الأشعة =====
  EduVideo(
    ar: 'أساسيات التصوير الأشعة البيطري',
    desc: 'إعداد الحيوان ومواضع التصوير الصحيحة خطوة بخطوة — درس تطبيقي كامل.',
    cat: 'xray',
    url: 'https://www.youtube.com/watch?v=WpGQV60aEK4',
  ),
  EduVideo(
    ar: 'قراءة أشعة الصدر (القلب والرئتين)',
    desc: 'محاضرة تغطي تشريح الصدر الشعاعي وقراءة القلب والرئتين عند الكلاب والقطط.',
    cat: 'xray',
    url: 'https://www.youtube.com/watch?v=n4VfNtRekGw',
  ),
  EduVideo(
    ar: 'أشعة البطن: الأمعاء والكلى',
    desc: 'حالات انسداد الأمعاء والأجسام الغريبة عند الكلاب — تشخيص بالأشعة خطوة بخطوة.',
    cat: 'xray',
    url: 'https://www.youtube.com/watch?v=qk0_9ho764U',
  ),
  EduVideo(
    ar: 'أشعة الأطراف والكسور',
    desc: 'تصور الكسر وتثبيته جراحياً بالمسامير داخل النخاع والأسلاك حولية — حالة عملية.',
    cat: 'xray',
    url: 'https://www.youtube.com/watch?v=3NSpsk1Sa10',
  ),
  EduVideo(
    ar: 'أشعة الحيوان الكبير (خيول وأبقار)',
    desc: 'محاضرة تصوير مفصل الكعب والركبة عند الخيل — تطبيقات الميدان للحيوان الكبير.',
    cat: 'xray',
    url: 'https://www.youtube.com/watch?v=RYmVmeV36eo',
  ),

  // ===== السونار =====
  EduVideo(
    ar: 'مقدمة إلى السونار البيطري',
    desc: 'عرض عملي لفحص سونار على كلب — تحديد المسبار وموضع الفحص وقراءة الصورة.',
    cat: 'ultra',
    url: 'https://www.youtube.com/watch?v=WyPOetsBz8c',
  ),
  EduVideo(
    ar: 'سونار تبويض الأغنام والأبقار',
    desc: 'تشخيص حمل بقرة عمر35 يوماً بجهاز سونار ميداني محمول — تطبيق عملي.',
    cat: 'ultra',
    url: 'https://www.youtube.com/watch?v=ZphuHRkcJdg',
  ),
  EduVideo(
    ar: 'سونار الكبد والطحال والكلى',
    desc: 'فحص سونار للكبد عند الكلب خطوة بخطوة — مواضع المسبار وقياس الأحجام.',
    cat: 'ultra',
    url: 'https://www.youtube.com/watch?v=9l7cjrGdRzk',
  ),
  EduVideo(
    ar: 'سونار القلب (الإيكو كارديوجرام)',
    desc: 'محاضرة السونار القلبي الأساسي للكلاب والقطط — المقاسات وقراءة الصمامات.',
    cat: 'ultra',
    url: 'https://www.youtube.com/watch?v=97T04wcD67U',
  ),
  EduVideo(
    ar: 'سونار الأعصاب والأنسجة الرخوة',
    desc: 'حجب عصب الفخذ بإرشاد السونار عند الكلب — تخدير منطقة ومسك ألم بعد الجراحة.',
    cat: 'ultra',
    url: 'https://www.youtube.com/watch?v=pfowAwk0cQ0',
  ),

  // ===== العمليات =====
  EduVideo(
    ar: 'أساسيات الجراحة البيطرية',
    desc: 'تهيئة الموقع الجراحي: الحلاقة والتعقيم وغسل اليدين ولبس العباءة والقفازات.',
    cat: 'surg',
    url: 'https://www.youtube.com/watch?v=ZBsKr3PMp4E',
  ),
  EduVideo(
    ar: 'تخدير الحيوان الصغير والكبير',
    desc: 'جلسة تخدير كاملة من البداية للنهاية تحت إشراف استشاري تخدير بيطري.',
    cat: 'surg',
    url: 'https://www.youtube.com/watch?v=YfcYgAMBh58',
  ),
  EduVideo(
    ar: 'استئصال المشيمة والولادة الجراحية',
    desc: 'عملية القيصرية عند البقرة — تدخل إسعافي ينقذ حياة الناقة والجَنين.',
    cat: 'surg',
    url: 'https://www.youtube.com/watch?v=T4u9n_A9Xdw',
  ),
  EduVideo(
    ar: 'جراحة انتفاخ وارتداد المعدة (GDV)',
    desc: 'شرح الحالة وتفريغ الغاز بالوخز ثم تثبيت المعدة بالمناخة الجراحية.',
    cat: 'surg',
    url: 'https://www.youtube.com/watch?v=d4QaVpvHp0c',
  ),
  EduVideo(
    ar: 'معالجة الجروح والخياطة الجلدية',
    desc: 'عقدة المِسبار والعقدة الجراحية — أساس خياطة الجروح وأنماط الخياطة.',
    cat: 'surg',
    url: 'https://www.youtube.com/watch?v=Wj38d1b-iqM',
  ),
  EduVideo(
    ar: 'خصية الحيوان الكبير والخصية الصغيرة',
    desc: 'عملية استئصال الخصية عند الكلب بطريقة مغلقة مع الخياطة — أسلوب سريع وآمن.',
    cat: 'surg',
    url: 'https://www.youtube.com/watch?v=mOJQWTd9yiE',
  ),
];
