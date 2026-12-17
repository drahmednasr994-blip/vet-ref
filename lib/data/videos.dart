/// الفيديوهات التعليمية (روابط يوتيوب للبحث المخصص — تعمل دائماً)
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
    desc: 'إعداد الحيوان، مواضع التصوير، وقراءة الإضاءة الصحيحة — درس تمهيدي كامل.',
    cat: 'xray',
    url: 'https://www.youtube.com/results?search_query=veterinary+radiography+basics+tutorial',
  ),
  EduVideo(
    ar: 'قراءة أشعة الصدر (القلب والرئتين)',
    desc: 'خطوات تقييم حجم القلب، الأوعية الرئوية، والانصبابات عند الكلاب والأبقار.',
    cat: 'xray',
    url: 'https://www.youtube.com/results?search_query=veterinary+chest+radiograph+interpretation',
  ),
  EduVideo(
    ar: 'أشعة البطن: الأمعاء والكلى',
    desc: 'تمييز انسداد الأمعاء، الأجسام الغريبة، والحصوات البولية خطوة بخطوة.',
    cat: 'xray',
    url: 'https://www.youtube.com/results?search_query=veterinary+abdominal+radiography+interpretation',
  ),
  EduVideo(
    ar: 'أشعة الأطراف والكسور',
    desc: 'تصور الخطوط الكسرية، خلع المفاصل، وطرق التثبيت الجراحي بالألواح والمسامير.',
    cat: 'xray',
    url: 'https://www.youtube.com/results?search_query=veterinary+limb+radiography+fracture',
  ),
  EduVideo(
    ar: 'أشعة الحيوان الكبير (أبقار وجمال)',
    desc: 'تحديات تصوير الأبقار في الحظيرة والمجال الجلدي للتصوير المتنقل.',
    cat: 'xray',
    url: 'https://www.youtube.com/results?search_query=large+animal+radiography+cattle+tutorial',
  ),

  // ===== السونار =====
  EduVideo(
    ar: 'مقدمة إلى السونار البيطري',
    desc: 'اختيار المسبار، مواضع الفحص، وقراءة الصورة الأساسية (سوائل، كتل، مسامير).',
    cat: 'ultra',
    url: 'https://www.youtube.com/results?search_query=veterinary+ultrasound+basics+tutorial',
  ),
  EduVideo(
    ar: 'سونار تبويض الأغنام والأبقار',
    desc: 'تشخيص الحمل المبكر، حصر الأجنة، وعدد الأجنة — تطبيق عملي في المزرعة.',
    cat: 'ultra',
    url: 'https://www.youtube.com/results?search_query=veterinary+ultrasound+pregnancy+sheep+cattle',
  ),
  EduVideo(
    ar: 'سونار الكبد والطحال والكلى',
    desc: 'قياس الأحجام، اكتشاف الخراجات، وتدفق الأوعية الدوبلر البسيط.',
    cat: 'ultra',
    url: 'https://www.youtube.com/results?search_query=veterinary+abdominal+ultrasound+liver+kidney',
  ),
  EduVideo(
    ar: 'سونار القلب (الإيكو كارديوجرام)',
    desc: 'مقاييس القلب، أمراض الصمامات، وقصور القلب عند الكلاب — درس متقدم.',
    cat: 'ultra',
    url: 'https://www.youtube.com/results?search_query=veterinary+echocardiography+dog+tutorial',
  ),
  EduVideo(
    ar: 'سونار الأعصاب والأنسجة الرخوة',
    desc: 'فحص الأعصاب والعضلات والمفاصل — بديل الأشعة في حالات الالتهابات السطحية.',
    cat: 'ultra',
    url: 'https://www.youtube.com/results?search_query=veterinary+musculoskeletal+ultrasound+nerve',
  ),

  // ===== العمليات =====
  EduVideo(
    ar: 'أساسيات الجراحة البيطرية',
    desc: 'تجهيز غرفة العمليات، التعقيم، وأدوات الخياطة الأساسية — خطوة بخطوة.',
    cat: 'surg',
    url: 'https://www.youtube.com/results?search_query=veterinary+surgery+basics+tutorial',
  ),
  EduVideo(
    ar: 'تخدير الحيوان الصغير والكبير',
    desc: 'حساب الجرعات، المسالك التنفسية، ومراقبة العلامات الحيوية أثناء التخدير.',
    cat: 'surg',
    url: 'https://www.youtube.com/results?search_query=veterinary+anesthesia+dog+large+animal',
  ),
  EduVideo(
    ar: 'استئصال المشيمة والولادة الجراحية',
    desc: 'إجراءات القيصرية عند الأبقار والأغنام والقطط — إدارة الحالات الصعبة.',
    cat: 'surg',
    url: 'https://www.youtube.com/results?search_query=veterinary+cesarean+section+cattle+sheep+cat',
  ),
  EduVideo(
    ar: 'جراحة انتفاخ وارتداد المعدة (GDV)',
    desc: 'تثبيت المعدة بالمناخة الجراحية — إجراء حرج ينقذ حياة الكلب.',
    cat: 'surg',
    url: 'https://www.youtube.com/results?search_query=GDV+gastropexy+surgery+dog',
  ),
  EduVideo(
    ar: 'معالجة الجروح والخياطة الجلدية',
    desc: 'نزع الأجسام الغريبة، إزالة الأنسجة الميتة، وأنماط الخياطة المختلفة.',
    cat: 'surg',
    url: 'https://www.youtube.com/results?search_query=veterinary+wound+closure+suturing+techniques',
  ),
  EduVideo(
    ar: 'خصية الحيوان الكبير والخصية الصغيرة',
    desc: 'استئصال الخصية عند الأبقار والأغنام والقطط مع مراقبة ما بعد العملية.',
    cat: 'surg',
    url: 'https://www.youtube.com/results?search_query=veterinary+castration+cattle+cat+technique',
  ),
];
