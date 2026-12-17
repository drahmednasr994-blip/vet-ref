/// قائمة الأمراض (Diseases) مع البروتوكول العلاجي والتوقع والمراجع
class Disease {
  final String id;
  final String ar;
  final String en;
  final List<String> species; // مفاتيح الأنواع
  final List<String> symptoms; // مفاتيح الأعراض
  final String treatment; // العلاج الأنسب في مصر
  final String prognosis; // التوقع
  final String prevention; // الوقاية
  final String source; // المرجع
  final bool emergency; // حالة طوارئ

  const Disease({
    required this.id,
    required this.ar,
    required this.en,
    required this.species,
    required this.symptoms,
    required this.treatment,
    required this.prognosis,
    required this.prevention,
    required this.source,
    this.emergency = false,
  });
}

const String kMerck = 'مرجع ميرك البيطري (Merck Veterinary Manual)';
const String k5min = 'The 5-Minute Veterinary Consult';
const String kPlumb = "Plumb's Veterinary Drug Handbook";

const List<Disease> kDiseases = [
  // ============ البقر والجاموس ============
  Disease(
    id: 'fmd',
    ar: 'الحمى القلاعية',
    en: 'Foot and Mouth Disease (FMD)',
    species: ['cattle', 'sheep'],
    symptoms: ['fever', 'blisters', 'salivation', 'lameness', 'anorexia', 'milk_drop'],
    treatment:
        'علاج مساعد: غسل الفم بمحلول بورمانجات البوتاسيوم 1-2% أو ماء أكسجين، '
        'تعقيم الحوافر بفورمالين 3%، خافض حرارة، مضاد حيوي (أموكسيسيلين/أوكسي تتراسيكلين) '
        'للعدوى الثانوية فقط. ممنوع ذبح الحيوان لحومه.',
    prognosis: 'جيد في البالغين؛ الوفيات نادرة وتحدث غالباً في العجول الصغيرة والقلب.',
    prevention:
        'لقاح الحمى القلاعية وفق البرنامج الوطني للصحة الحيوانية (وزارة الزراعة والهيئة البيطرية) كل 6-12 شهر.',
    source: kMerck,
  ),
  Disease(
    id: 'hs',
    ar: 'السيالة الحيوانية (HS)',
    en: 'Hemorrhagic Septicemia',
    species: ['cattle', 'sheep'],
    symptoms: ['fever', 'dyspnea', 'facial_edema', 'sudden_death', 'depression', 'weakness'],
    treatment:
        'مباشر: بنسلين+ستربتومايسين أو تيروسين عضلي مبكر + مصل فرط مناعة (أنتي-سيروم HS) '
        'إن توفر + سوائل وريدية ودعم.',
    prognosis: 'سيء عند التأخر؛ تحسن كبير عند العلاج خلال الساعات الأولى.',
    prevention: 'لقاح HS سنوياً قبل موسم الأمطار والرعي المنخفض.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'blackleg',
    ar: 'الأدمه (الجمر المغلف)',
    en: 'Blackleg',
    species: ['cattle'],
    symptoms: ['fever', 'muscle_swelling', 'lameness', 'depression', 'weakness'],
    treatment:
        'شق وتسريح الورم تحت التعقيم، أموكسيسيلين/بنسلين 7-10 أيام، كمادات، '
        'منع حركة الحيوان الضرعية.',
    prognosis: 'متحفظ؛ تتحسن مع التدخل المبكر، وقد يموت الحيوان إن تطورت الغازات العضلية.',
    prevention: 'لقاح الجمر المغلف (Clostridium chauvoei) سنوياً في العجول.',
    source: kMerck,
  ),
  Disease(
    id: 'anthrax',
    ar: 'الجمرة العتيقة',
    en: 'Anthrax',
    species: ['cattle', 'sheep'],
    symptoms: ['sudden_death', 'fever', 'depression', 'cluster_deaths', 'bleeding_orifices'],
    treatment:
        'تحذير شديد: لا تشريح النفق! إبلاغ الوحدة البيطرية فوراً. علاج محدود (بنسلين) '
        'إن عولج الحيوان في المراحل المبكرة جداً.',
    prognosis: 'سيء؛ النفوق سريع، والمرض منتقل للإنسان (خطورة عالية).',
    prevention: 'لقاح الجمرة العتيقة سنوياً + عدم ذبح الحيوانات الميتة مجهول السبب + التلقيح حسب البرنامج.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'bloat_gas',
    ar: 'انتفاخ البطن الغازي',
    en: 'Frothy Bloat',
    species: ['cattle', 'sheep'],
    symptoms: ['bloat', 'dyspnea', 'depression', 'anorexia'],
    treatment:
        'تثقيب فوري (تروكار وكيس في الجراب الأيسر) + مضاد رغوة (سيليكون/بولوكسالين) + زيت معدني '
        'عبر الفم + مراقبة التنفس.',
    prognosis: 'جيد عند التدخل السريع؛ قد ينفوق خلال ساعات عند التأخر.',
    prevention: 'منع الرعي المفاجئ على الأعلاف المسببة للانتفاخ + إعطاء مضاد رغوة قبل الرعي.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'hypocalcemia',
    ar: 'حمى اللبن (نقص الكالسيوم)',
    en: 'Milk Fever / Hypocalcemia',
    species: ['cattle', 'sheep'],
    symptoms: ['weakness', 'paralysis', 'depression', 'anorexia', 'milk_drop'],
    treatment:
        'كالسيوم بوروجلوكونات 20% (400-500 مل للبقرة) وريدي بطيء 10-15 دقيقة + دكستروز 50% إن لزم + '
        'تدفئة الحيوان. عند الشدة: تكرار الجرعة بعد 12 ساعة.',
    prognosis: 'ممتاز عند العلاج المبكر خلال 6-12 ساعة من الولادة؛ يزداد الخطورة بتأخر العلاج.',
    prevention: 'تغذية قليلة الفوسفور قبل الولادة + مكملات كالسيوم بعد الولادة + حرارة ملاجئ الولادة.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'ketosis',
    ar: 'الكيتوز (عوز الطاقة)',
    en: 'Ketosis',
    species: ['cattle'],
    symptoms: ['weight_loss', 'anorexia', 'depression', 'milk_drop', 'weakness'],
    treatment:
        'دكستروز 50% وريدي 200-400 مل + بروبيلين جلايكول فموياً 200-300 مل مرتين يومياً + '
        'تحسين العلف + علاج أي التهاب ضرع مرافق.',
    prognosis: 'جيد؛ يتحسن خلال أيام مع العلاج.',
    prevention: 'مراقبة وزن ما قبل الولادة + علف عالي الطاقة تدريجياً بعد الولادة.',
    source: k5min,
  ),
  Disease(
    id: 'mastitis',
    ar: 'التهاب الضرع',
    en: 'Mastitis',
    species: ['cattle', 'sheep'],
    symptoms: ['udder_edema', 'milk_clots', 'fever', 'anorexia', 'weakness'],
    treatment:
        'مضاد حيوي داخل الضرع (سيلوفتين/سيفتايوفر/كلوفيرمايسين) مدة الكورس كاملاً + '
        'ووريدي عند الحمى (أموكسيسيلين/إينروفلوكساسين) + خافض حرارة (فلونيكسين) + تفريغ وتدليك الضرع.',
    prognosis: 'جيد في الحاد؛ المزمن قد يقلل الإنتاج ويبقى الحيوان حاملاً للجرثومة.',
    prevention: 'نظافة الحليب وتعقيم اليدين، تغطية الحلمات بعد التدوير، تجفيف الحلمات، وفحص ما قبل وبعد التدوير.',
    source: k5min,
  ),
  Disease(
    id: 'acidosis',
    ar: 'حموضة العلف الزائدة',
    en: 'Rumen Acidosis',
    species: ['cattle'],
    symptoms: ['diarrhea', 'depression', 'weakness', 'anorexia'],
    treatment:
        'بيكربونات الصوديوم وريدي/فموي، سوائل ملحية متوازنة، تدوير كيس المعده عند الشدة، '
        'منع العلف المركب لمدة 24-48 ساعة ثم إعادة تدريجية.',
    prognosis: 'متحفظ؛ قد تتطور إلى التهاب كيس المعده أو الورم المعمم.',
    prevention: 'إعطاء الأعلاف الكربوهيدراتية تدريجياً + مراقبة العلف يومياً.',
    source: kMerck,
  ),
  Disease(
    id: 'babesiosis',
    ar: 'الحمى النزفية (النقطية)',
    en: 'Babesiosis (Redwater)',
    species: ['cattle'],
    symptoms: ['fever', 'weakness', 'anemia', 'jaundice', 'hematuria', 'anorexia'],
    treatment:
        'ديمينازين (بيرينيل) 3.5-7 مجم/كجم عضلي + خافض حرارة + دعم وريدي + علاج الفقر الدم عند الشدة.',
    prognosis: 'جيد مع العلاج المبكر؛ يزداد الخطورة في الأبقار غير المناعة.',
    prevention: 'مكافحة الناقلات (الناموس/القراد) + معالجة وقائية في مواسم الانتشار.',
    source: kMerck,
  ),
  Disease(
    id: 'theileriosis',
    ar: 'الثيليريا (لحم أحمر/فقر دم ناقلات)',
    en: 'Theileriosis',
    species: ['cattle'],
    symptoms: ['fever', 'anemia', 'weakness', 'lymph_swelling'],
    treatment:
        'علاج مساعد: أوكسي تتراسيكلين للعدوى الثانوية + خافض حرارة + سوائل، '
        'ومكافحة الفطر الفولاذ القوري الناقل.',
    prognosis: 'متحفظ؛ يعتمد على شدة الإصابة واستجابة المناعة للعلاج.',
    prevention: 'مكافحة الفطر الفولاذ القوري (الناموس البني) + فصل الوارد الجديد.',
    source: kMerck,
  ),
  Disease(
    id: 'anaplasmosis',
    ar: 'الأنابلاسموز',
    en: 'Anaplasmosis',
    species: ['cattle'],
    symptoms: ['fever', 'anemia', 'jaundice', 'weakness'],
    treatment: 'أوكسي تتراسيكلين 10-20 مجم/كجم عضلي 3-5 أيام + دعم وتغذية.',
    prognosis: 'جيد في البالغين؛ قد يسبب نقص إنتاج ونفوق في الصغار.',
    prevention: 'مكافحة الناقلات + تعقيم الأدوات (الحقن/المحاقن).',
    source: kMerck,
  ),
  Disease(
    id: 'fascioliasis',
    ar: 'الديدان الكبدية (الفصالة)',
    en: 'Fascioliasis (Liver Fluke)',
    species: ['cattle', 'sheep'],
    symptoms: ['anemia', 'weight_loss', 'facial_edema', 'depression'],
    treatment:
        'تريكابيندازول 10-15 مجم/كجم أو نيتروكسينيل 4-6 مجم/كجم أو ألبيندازول، '
        'مع تحسين التغذية (بروتين وحديد).',
    prognosis: 'جيد؛ يستغرق التعافي أسابيع في الحالات المزمنة الشديدة.',
    prevention: 'معالجة دورية كل 3-4 أشهر + مكافحة بزاق القواقع في المراعي + إبعاد الحيوانات عن الأراضي المنخفضة المبللة.',
    source: kMerck,
  ),
  Disease(
    id: 'coenurosis',
    ar: 'الدودة المخية (العقدية)',
    en: 'Coenurosis (Gid)',
    species: ['sheep', 'cattle'],
    symptoms: ['ataxia', 'circling', 'blindness', 'depression', 'head_pressing'],
    treatment: 'نادراً قابل للعلاج (جراحة تثبيت في المخ مبكر)؛ التعامل سريري مساعد.',
    prognosis: 'سيء عصبياً عند ظهور الأعراض.',
    prevention: 'معالجة وقائية برازيكوانتل دورية + مكافحة الشرانق على المراعي.',
    source: kMerck,
  ),
  Disease(
    id: 'brucellosis',
    ar: 'البروسيلا (الحمى الموجعة)',
    en: 'Brucellosis',
    species: ['cattle', 'sheep'],
    symptoms: ['abortion', 'retained_placenta', 'vaginal_discharge', 'weakness', 'weight_loss'],
    treatment:
        'لا علاج اقتصادي: الاختبار والإبادة/الذبح العلاجي حسب تعليمات الهيئة البيطرية. '
        'المرض منتقل للإنسان — إجراءات وقائية إلزامية.',
    prognosis: 'متحفظ كمربي؛ خطورة بشرية عالية (حمى موجعة مزمنة).',
    prevention: 'لقاح REV.1/س19 وفق البرنامج الوطني + عزل المصاب + تطهير أبار الولادة.',
    source: kMerck,
    emergency: false,
  ),
  Disease(
    id: 'tb',
    ar: 'السل البشري (TB)',
    en: 'Bovine Tuberculosis',
    species: ['cattle'],
    symptoms: ['cough', 'weight_loss', 'depression', 'weakness'],
    treatment: 'الكشف والذبح العلاجي — لا علاج اقتصادي؛ حماية بشرية إلزامية.',
    prognosis: 'متحفظ مزمن؛ يسبب خسائر تدريجية وخطورة صحية عامة.',
    prevention: 'اختبار جلدي/دموي الدوري + عزل المشتبه فيه + تطهير البيئة.',
    source: kMerck,
  ),
  Disease(
    id: 'rabies',
    ar: 'داء الكلب النشوان',
    en: 'Rabies',
    species: ['dog', 'cat', 'cattle', 'camel'],
    symptoms: ['aggression', 'paralysis', 'convulsions', 'salivation', 'dyspnea'],
    treatment:
        'للحيوان: حجر وإبلاغ البيطرية (غالباً إتلاف إلزامي). للإنسان العائد: غسل الجرح فوراً '
        '+ سلسلة لقاح/مصل طارئ عند التعرض — لا تأخير أبداً.',
    prognosis: 'الموت شبه مؤكد بعد ظهور الأعراض.',
    prevention: 'لقاح الكلاب والقطط سنوياً + إلزامية + مكافحة التشرد.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'lsd',
    ar: 'جدري الجلود المزمن',
    en: 'Lumpy Skin Disease',
    species: ['cattle'],
    symptoms: ['skin_nodules', 'fever', 'anorexia', 'lymph_swelling', 'depression'],
    treatment:
        'علاج مساعد (مضاد حيوي للثانوي + خافض حرارة) + مكافحة الناقلات (ذباب المبيّشات) + عزل.',
    prognosis: 'جيد في البالغين؛ قد يسبب نقص إنتاج وندبات دائمة وعقم.',
    prevention: 'لقاح LSD ضمن برامج وزارة الزراعة + مكافحة الحشرات.',
    source: kMerck,
  ),
  Disease(
    id: 'calf_scours',
    ar: 'إسهال العجول',
    en: 'Calf Scours (Neonatal Diarrhea)',
    species: ['cattle', 'sheep'],
    symptoms: ['diarrhea', 'dehydration', 'weakness', 'anorexia', 'depression'],
    treatment:
        'الأساس: سوائل فموية معالجة الجفاف (أورو-لاكت/إلكتروليت) كل 4-6 ساعات + وريدي عند الشدة '
        '+ مضاد حيوي إن بكتيري (نومايسين/سولفا) + مكافحة الحمامى (فيتامين أ+د).',
    prognosis: 'جيد مع الترطيب المبكر؛ خطير جداً في أول 3 أيام من الولادة.',
    prevention: 'لقاح الإشريكية المعوية للحمل + نظافة الميلاد + تغذية ألبومين كافٍ في أول ساعة.',
    source: k5min,
  ),
  Disease(
    id: 'pneumonia_calf',
    ar: 'التهاب رئوي (البنشمانيا)',
    en: 'Enzootic Pneumonia',
    species: ['cattle', 'sheep'],
    symptoms: ['cough', 'nasal_discharge', 'fever', 'dyspnea', 'anorexia'],
    treatment:
        'أوكسي تتراسيكلين أو إينروفلوكساسين أو تيروسين 5-7 أيام + خافض حرارة + '
        'تهوية نظيفة وبخار + تقليل الازدحام.',
    prognosis: 'جيد مبكراً؛ قد يتحول إلى رئوية مزمنة أو خراج رئوي.',
    prevention: 'تخفيف الازدحام + نظافة المجاري الهوائية + لقاح البنشمانيا عند الحاجة.',
    source: kMerck,
  ),

  // ============ الأغنام والماعز ============
  Disease(
    id: 'ppr',
    ar: 'الحمى الوبائية للأغنام والماعز (PPR)',
    en: 'Peste des Petits Ruminants',
    species: ['sheep'],
    symptoms: ['fever', 'ulcers', 'diarrhea', 'nasal_discharge', 'cough', 'depression', 'anorexia'],
    treatment:
        'علاج مساعد شامل: سوائل، مضاد حيوي للعدوى الثانوية (أموكسيسيلين/أوكسي)، '
        'غسل الفم والعينين، تغذية قسرية عند الشدة.',
    prognosis: 'سيء في الشدة (نفوق قد يصل 90% في العجول)؛ جيد في الحالات الخفيفة.',
    prevention: 'لقاح PPR سنوياً + عزل الوارد الجديد 15-21 يوم.',
    source: kMerck,
  ),
  Disease(
    id: 'ccpp',
    ar: 'التهاب رئوي معوي مزمن معد (CCPP)',
    en: 'Contagious Caprine Pleuropneumonia',
    species: ['sheep'],
    symptoms: ['fever', 'cough', 'dyspnea', 'anorexia', 'depression'],
    treatment: 'تيروسين أو تولاترومايسين مبكر + دعم سوائل وتخفيض حرارة.',
    prognosis: 'متحفظ؛ قد يموت الحيوان إن تأخر العلاج.',
    prevention: 'عزل المصابين + تهوية المساكن + إبعاد الماعز الوارد.',
    source: kMerck,
  ),
  Disease(
    id: 'enterotoxemia',
    ar: 'التسمم المعوي (الجمرة المعوية)',
    en: 'Clostridial Enterotoxemia',
    species: ['sheep', 'cattle'],
    symptoms: ['sudden_death', 'convulsions', 'diarrhea', 'weakness', 'depression'],
    treatment:
        'مصل مانع للتسمم (C/D) إن توفر + أوكسي تتراسيكلين + مراقبة مستمرة. '
        'نادراً تتحسن الحالات الشديدة.',
    prognosis: 'سيء في الحاد (نفوق سريع)؛ جيد إن عولج قبل تطور الأعراض العصبية.',
    prevention: 'لقاح الكلوسترديال (8 في 1) + تدريج الأعلاف الكربوهيدراتية تدريجياً.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'sheep_pox',
    ar: 'جدري الأغنام',
    en: 'Sheep Pox',
    species: ['sheep'],
    symptoms: ['skin_nodules', 'fever', 'nasal_discharge', 'depression', 'anorexia'],
    treatment: 'علاج مساعد + تعقيم القرحات + مكافحة الحشرات الناقلة + عزل.',
    prognosis: 'جيد غالباً؛ قد يسبب نفوقاً في الصغار أو عدوى ثانوية.',
    prevention: 'لقاح الجدري + نظافة المساكن.',
    source: kMerck,
  ),
  Disease(
    id: 'cl_abscess',
    ar: 'جدري العقد اللمفاوية الزغبي',
    en: 'Caseous Lymphadenitis (CL)',
    species: ['sheep'],
    symptoms: ['abscess', 'weight_loss', 'weakness'],
    treatment: 'تشريح وتفريغ الخراج تحت تعقيم + أيودين موضعي + تعقيم البيئة. تجنب إصابة الراعي.',
    prognosis: 'مزمن قد يقلل النمو والصوف؛ ينتشر ببطء في القطيع.',
    prevention: 'فحص الوارد + عزل المصاب + تعقيم الأدوات.',
    source: kMerck,
  ),
  Disease(
    id: 'mange_sheep',
    ar: 'الجرب (القراد الجلدي)',
    en: 'Mange (Sarcoptes/Psoroptes)',
    species: ['sheep', 'camel', 'cattle'],
    symptoms: ['pruritus', 'crusts', 'weight_loss', 'alopecia'],
    treatment: 'إيفرمكتين/دورامتكتين تحت الجلد + رش مركّز (كريسوزور/كلوربيريفوس) أسبوعياً مرتين + '
        'تعقيم البيئة.',
    prognosis: 'جيد مع الالتزام بمواعيد العلاج والتطهير.',
    prevention: 'معاينة الوارد + عزل المصاب + معالجة القطيع كاملاً.',
    source: k5min,
  ),

  // ============ الدواجن ============
  Disease(
    id: 'newcastle',
    ar: 'الطاعون الحمامي (نيوكاسل)',
    en: 'Newcastle Disease',
    species: ['poultry'],
    symptoms: ['green_stool', 'convulsions', 'ataxia', 'sudden_death', 'cluster_deaths'],
    treatment: 'لا علاج: إبلاغ البيطرية، الإتلاف أو العزل، التطهير. الوقاية باللقاح فقط.',
    prognosis: 'نفوق عالٍ في الالتهابات الحادة (قد يتجاوز 90%).',
    prevention: 'برنامج لقاح نيوكاسل (لا سوتا) بشرب/رش + نظافة المزارع.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'avian_influenza',
    ar: 'إنفلونزا الطيور',
    en: 'Avian Influenza',
    species: ['poultry'],
    symptoms: ['sudden_death', 'cluster_deaths', 'dyspnea', 'ruffled_feathers'],
    treatment: 'لا علاج — إبلاغ البيطرية فوراً (حجر إلزامي وفق قوانين الصحة الحيوانية).',
    prognosis: 'فتك عالٍ + خطورة بشرية (زؤونوزية).',
    prevention: 'برنامج لقاح AI وفق تعليمات الوزارة + منع احتكاك الدواجن بالطيور البرية.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'gumboro',
    ar: 'مرض غامبورو (IBD)',
    en: 'Infectious Bursal Disease',
    species: ['poultry'],
    symptoms: ['ruffled_feathers', 'diarrhea', 'anorexia'],
    treatment: 'علاج مساعد: فيتامينات (أ، د3، ك) + مضاد حيوي للثانوي + سوائل.',
    prognosis: 'متحفظ؛ الخسائر في النمو وثبوت المناعة (immunosuppression).',
    prevention: 'لقاح IBD في الوقت المناسب حسب الأجسام المضادة للأم + تعقيم البيئة.',
    source: kMerck,
  ),
  Disease(
    id: 'coccidiosis',
    ar: 'البوغيات (كوكسيديا)',
    en: 'Coccidiosis',
    species: ['poultry', 'cattle'],
    symptoms: ['bloody_diarrhea', 'diarrhea', 'anorexia', 'weakness'],
    treatment:
        'أمبروليوم أو سولفاديازين-تريميثوبريم أو ديكلازوريل في الماء 5-7 أيام + '
        'فيتامين K عند النزف + مكافحة الجفاف.',
    prognosis: 'جيد مع المعالجة المبكرة؛ قد يسبب نفوقاً في الصغار.',
    prevention: 'نظافة العشش والرطوبة + أمبروليوم وقائي بالدرجة العلاجية.',
    source: k5min,
  ),
  Disease(
    id: 'mycoplasma_cr d',
    ar: 'التهاب رئوي مزمن (Mycoplasma/CRD)',
    en: 'Mycoplasmosis / CRD',
    species: ['poultry'],
    symptoms: ['cough', 'nasal_discharge', 'dyspnea', 'ruffled_feathers', 'anorexia'],
    treatment: 'تيروسين أو تيلوكستينات (تيلوسولف/تيلوسان) في الماء 3-5 أيام + تهوية ممتازة.',
    prognosis: 'متحفظ؛ نقص تحويل غذائي وإنتاج بيض.',
    prevention: 'لقاح ميكوبلازما + إزالة الأمبكس وتحسين التهوية + نظافة البيئة.',
    source: k5min,
  ),
  Disease(
    id: 'colibacillosis',
    ar: 'إنتان الإشريكية المعوية',
    en: 'Colibacillosis',
    species: ['poultry'],
    symptoms: ['diarrhea', 'depression', 'weakness', 'anorexia'],
    treatment: 'مضاد حيوي حساس (أموكسيسيلين/إنروفلوكساسين/سولفا) في الماء + تحسين جودة الماء.',
    prognosis: 'متحفظ؛ يترافق مع الالتهابات الفيروسية.',
    prevention: 'جودة الماء والتطهير + تغذية سليمة + نظافة البيئة.',
    source: k5min,
  ),
  Disease(
    id: 'fowl_pox',
    ar: 'جدري الطيور',
    en: 'Fowl Pox',
    species: ['poultry'],
    symptoms: ['skin_nodules', 'ocular_discharge', 'anorexia'],
    treatment: 'علاج مساعد: أيودين موضعي على القروح + فيتامينات + تحسين التغذية.',
    prognosis: 'جيد في الدجاجات؛ يسبب نقص إنتاج وفترة نقاهة طويلة.',
    prevention: 'لقاح الجدري (تشريق الجلد) + مكافحة البعوض.',
    source: kMerck,
  ),
  Disease(
    id: 'layer_fatigue',
    ar: 'إعياء الدجاجات البياضة (نقص الكالسيوم)',
    en: 'Cage Layer Fatigue',
    species: ['poultry'],
    symptoms: ['weakness', 'paralysis', 'anorexia'],
    treatment: 'كالسيوم فموي/في الماء + فيتامين د3 + ضوء شمس + تقليل الكثافة.',
    prognosis: 'جيد في المراحل المبكرة؛ قد يصبح عضلياً دائماً.',
    prevention: 'نسبة كالسيوم وكفاءة فيتامين د3 في العلف + مساحة كافية.',
    source: k5min,
  ),

  // ============ الكلاب والقطط ============
  Disease(
    id: 'parvo',
    ar: 'بارفو فيروس الكلاب',
    en: 'Canine Parvovirus',
    species: ['dog'],
    symptoms: ['vomiting', 'bloody_diarrhea', 'diarrhea', 'weakness', 'anorexia', 'depression', 'dehydration'],
    treatment:
        'سوائل وريدية طويلة + مضاد حيوي واسع (سيلوفتين/ميترونيدازول) + مضاد قيء + مراقبة سكر الدم. '
        'علاج داعم مكثف 5-7 أيام.',
    prognosis: 'متحفظ في الصغار (نفوق حتى 90% بدون علاج)؛ جيد فوق 6 أشهر مع العلاج.',
    prevention: 'لقاح بارفو في الوقت (كل 3-4 أسابيع من 6-8 أسابيع) + تطهير البيئة بكلور 1:30.',
    source: k5min,
    emergency: true,
  ),
  Disease(
    id: 'distemper',
    ar: 'الحمى الشبيهة بالكلب (ديستمبسر)',
    en: 'Canine Distemper',
    species: ['dog'],
    symptoms: ['nasal_discharge', 'cough', 'diarrhea', 'convulsions', 'ataxia', 'ocular_discharge', 'anorexia'],
    treatment:
        'علاج مساعد شامل: سوائل، مضادات حيوية للثانويات، تنظيف العينين، تغذية، '
        'ومراقبة الأعصاب. لا دواء مباشر ضد الفيروس.',
    prognosis: 'جيد في المرحلة التنفسية/الهضمية؛ سيء عند ظهور أعراض عصبية.',
    prevention: 'لقاح متكامل (DHPPI) في المواعيد المعيارية.',
    source: k5min,
  ),
  Disease(
    id: 'kennel_cough',
    ar: 'سعال الحظيرة',
    en: 'Infectious Tracheobronchitis',
    species: ['dog'],
    symptoms: ['cough', 'sneeze', 'nasal_discharge'],
    treatment: 'دوسيكلين 7-10 أيام + كبح الجلبة + بخار خفيف. نادراً يحتاج أدوية أقوى.',
    prognosis: 'جيد؛ قد يستمر السعال أسبوعين حتى بعد زوال السبب.',
    prevention: 'لقاح إنفلونزا/برونشيت + تجنب الازدحام.',
    source: k5min,
  ),
  Disease(
    id: 'cat_flu',
    ar: 'نزلة برد القطط',
    en: 'Feline Viral Rhinotracheitis/Calicivirus',
    species: ['cat'],
    symptoms: ['sneeze', 'ocular_discharge', 'nasal_discharge', 'ulcers', 'anorexia', 'depression'],
    treatment:
        'دعم: تنظيف العينين والأنف، أنتيبيوتيك للثانوي (أموكسيسيلين)، ليسين، '
        'وتغذية قسرية دافئة (مهم للقطط).',
    prognosis: 'جيد غالباً؛ قد يتحول لالتهاب جيوب مزمن أو حامل للفيروس مدى الحياة.',
    prevention: 'لقاح الثلاثي/الرباعي + عزل القطط الجديدة.',
    source: k5min,
  ),
  Disease(
    id: 'ehrlichia',
    ar: 'إيرليشيا (داء وطفاء الدم)',
    en: 'Ehrlichiosis',
    species: ['dog'],
    symptoms: ['fever', 'anemia', 'weakness', 'bleeding_orifices', 'weight_loss'],
    treatment: 'دوسيكلين 10 مجم/كجم يومياً 21-28 يوم + دعم (حديد، فيتامين ك، سوائل) عند النزف.',
    prognosis: 'جيد مع العلاج الكامل؛ مزمن قد يسبب فقر دم مناعي.',
    prevention: 'مكافحة القراد (-collar/رذاذ شهري) + فحص بعد العواصف.',
    source: k5min,
  ),
  Disease(
    id: 'leishmaniasis',
    ar: 'الليشمانيا (الحبوب الحمامية)',
    en: 'Canine Leishmaniasis',
    species: ['dog'],
    symptoms: ['skin_nodules', 'crusts', 'weight_loss', 'lymph_swelling', 'depression'],
    treatment:
        'أنتيمونات (غلوكونات الأنتيمونيوم — جلوكانتيم) حسب تعليم الطبيب البيطري + ألوپورينول موصّل '
        'لفترات طويلة. مرض مزمن قابل للانتقال للإنسان عبر الذباب الحلق.',
    prognosis: 'مزمن؛ إمكانية شفاء أو انتكاسة مدى الحياة.',
    prevention: 'شبكات على النوافذ + مكافحة الذباب الحلق + فحص المخالطين.',
    source: k5min,
  ),
  Disease(
    id: 'babesiosis_dog',
    ar: 'النقطية في الكلاب',
    en: 'Canine Babesiosis',
    species: ['dog'],
    symptoms: ['fever', 'anemia', 'hematuria', 'weakness', 'jaundice'],
    treatment: 'إميدوكارب أو أتوفاكوين-بروبيلين سلفون + سوائل + دعم فقر الدم عند الشدة.',
    prognosis: 'متحفظ؛ قد يكون قاتلاً في السلالات المانعة للمناعة (Rottweiler etc.).',
    prevention: 'مكافحة القراد يومياً في موسم النشاط.',
    source: k5min,
  ),
  Disease(
    id: 'gdv',
    ar: 'انتفاخ وارتداد المعدة (GDV)',
    en: 'Gastric Dilatation-Volvulus',
    species: ['dog'],
    symptoms: ['bloat', 'vomiting', 'dyspnea', 'weakness', 'depression'],
    treatment:
        'طوارئ بيطري فوري: تثقيب/مجرى أنفي-معدوي + جراحة تثبيت المعدة (غاستروبيكسس) في نفس اليوم.',
    prognosis: 'خطر الحياة بدون جراحة؛ جيد بعد التدخل المبكر.',
    prevention: 'وجبات صغيرة موزعة + عدم الرياضة بعد الأكل مباشرة + تجنب التوتر.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'pyometra',
    ar: 'خراج الرحم',
    en: 'Pyometra',
    species: ['dog', 'cat'],
    symptoms: ['vaginal_discharge', 'depression', 'anorexia', 'vomiting', 'weakness'],
    treatment: 'طوارئ جراحية: استئصال الرحم والمبيضين ( ovariohysterectomy ) + سوائل وريدية + مضاد حيوي واسع.',
    prognosis: 'جيد بعد الجراحة؛ مؤجلة الموت خطيرة (انثقاب رحمي).',
    prevention: 'تعقيم الأنثى قبل أول نزول حبل (أو بعد أول تزويج).',
    source: k5min,
    emergency: true,
  ),
  Disease(
    id: 'dermatophytosis',
    ar: 'القوباء (حشرة الشعر)',
    en: 'Dermatophytosis (Ringworm)',
    species: ['dog', 'cat', 'cattle'],
    symptoms: ['crusts', 'pruritus', 'skin_nodules', 'alopecia'],
    treatment:
        'إيتراكونازول/غريسيوفولفين فموي (قطط/كلاب) + موضعي كلوتريمازول + '
        'تعقيم البيئة (كلور) والمشط والبطانيات.',
    prognosis: 'جيد خلال 4-8 أسابيع؛ قابل للانتقال للإنسان.',
    prevention: 'فحص الحيوانات الوارد + نظافة + عزل المصابة.',
    source: k5min,
  ),

  // ============ الخيل ============
  Disease(
    id: 'strangles',
    ar: 'الحصبة (الإنتان المعوي المعد)',
    en: 'Strangles (Streptococcus equi)',
    species: ['horse'],
    symptoms: ['lymph_swelling', 'abscess', 'fever', 'nasal_discharge', 'anorexia'],
    treatment: 'بنسلين مزمن 7-10 أيام + كمادات ساخنة على الغدد + فتح الخراجات عند النضج.',
    prognosis: 'جيد؛ قد تبقى بقايا (المتلازمة الأيضية) أو التهابات انتعاوية.',
    prevention: 'عزل المصاب + تطهير العتاد + لقاح حيث ينطبق.',
    source: k5min,
  ),
  Disease(
    id: 'colic_horse',
    ar: 'المغص المعوي (Colic)',
    en: 'Equine Colic',
    species: ['horse'],
    symptoms: ['colic', 'depression', 'weakness'],
    treatment:
        'طوارئ بيطري فوري: مسكنات (فلونيكسين/بوتورفانول) + تشخيص الجراحة. '
        'ممنوع إعطاء ملينات أو أدوية قبل تحديد النوع.',
    prognosis: 'يتغير حسب النوع: التمدد والالتواء يحتاجان جراحة خلال ساعة؛ الالتواء المعوي سلبي عادة.',
    prevention: 'ماء دائم، تغذية مرتبة، تدريب تدريجي، تنظيف الأضراس دورياً.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'tetanus',
    ar: 'الكزاز',
    en: 'Tetanus',
    species: ['horse', 'sheep', 'cattle'],
    symptoms: ['stiffness', 'convulsions', 'salivation', 'weakness', 'anorexia'],
    treatment:
        'بنسلين مزمن + مصل ضد الكزاز + مهدئات (أزيدان/دازوليبم) + إبقاء الحيوان في مكان هادئ مظلم '
        'مع دعم التغذية والسوائل.',
    prognosis: 'متحفظ إلى سيء؛ نفوق شائع عند الحصان.',
    prevention: 'لقاح الكزاز مع التطعيمات الدورية + تعقيم الجروح الصغيرة فوراً.',
    source: kMerck,
    emergency: true,
  ),

  // ============ الجمال ============
  Disease(
    id: 'camel_mange',
    ar: 'الجرب الجملي',
    en: 'Camel Mange (Sarcoptes)',
    species: ['camel'],
    symptoms: ['pruritus', 'crusts', 'weight_loss', 'alopecia'],
    treatment: 'إيفرمكتين تحت الجلد + رش كريسوزور أسبوعياً مرتين + عزل وتعقيم البيئة.',
    prognosis: 'جيد مع المعالجة الكاملة؛ مهدد بالإنتاج والحمل.',
    prevention: 'فحص القافلة الواردة + معالجة القطيع كاملاً.',
    source: kMerck,
  ),
  Disease(
    id: 'camelpox',
    ar: 'جدري الجمال',
    en: 'Camelpox',
    species: ['camel'],
    symptoms: ['skin_nodules', 'fever', 'ulcers', 'depression', 'anorexia'],
    treatment: 'علاج مساعد: تنظيف القرحات + فيتامينات + مضاد حيوي للثانوي + مكافحة الحشرات.',
    prognosis: 'جيد غالباً في الجمال البالغة؛ خطير في الجياد.',
    prevention: 'لقاح الجدري الجملي + عزل الجمال الجديد.',
    source: kMerck,
  ),
  Disease(
    id: 'surra',
    ar: 'الجرثومة النقلة (السرّا)',
    en: 'Surra (Trypanosomiasis)',
    species: ['camel', 'horse'],
    symptoms: ['weakness', 'weight_loss', 'anemia', 'fever', 'depression'],
    treatment: 'ديمينازين أو كوينابيرامين حسب نوع الحيوان + دعم تغذوي (أحديد، فيتامينات).',
    prognosis: 'جيد مبكراً؛ مزمن قد يسبب نفوقاً تدريجياً.',
    prevention: 'مكافحة الذباب الناقل (تعريق/أعلاف مبيدات) + عزل الوارد.',
    source: kMerck,
  ),

  // ============ الحيوانات المنزلية: الأرانب ============
  Disease(
    id: 'rabbit_myxomatosis',
    ar: 'جدري الأرانب (مايكسوما)',
    en: 'Myxomatosis',
    species: ['rabbit'],
    symptoms: ['skin_nodules', 'facial_edema', 'ocular_discharge', 'fever', 'depression'],
    treatment: 'علاج مساعد: تنظيف العينين والأنف، سوائل، تغذية قسرية. لا دواء مباشر — الوقاية أساسها.',
    prognosis: 'سيء في الحالات الشديدة (نفوق قد يصل90%)؛ الأرانب البالغة الأصحاء قد تتحمل خفيفة.',
    prevention: 'لقاح مايكسوما + مكافحة البعوض (الناقل) + عزل الجديد 15 يوم + نظافة المنزل.',
    source: kMerck,
  ),
  Disease(
    id: 'rabbit_rhd',
    ar: 'نزف حاد قاتل للأرانب (RHD)',
    en: 'Rabbit Hemorrhagic Disease',
    species: ['rabbit'],
    symptoms: ['sudden_death', 'fever', 'convulsions', 'bleeding_orifices'],
    treatment: 'لا علاج فعلي — نفوق سريع وغالباً قبل ظهور الأعراض. الحجر عند الوارد.',
    prognosis: 'فتك عالٍ جداً (90-100%) في المصابين.',
    prevention: 'لقاح RHD سنوياً (من عمر 4-8 أسابيع) + تطهير البيئة + عزل الوارد.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'rabbit_gi_stasis',
    ar: 'خمول الأمعاء (Arbitrage Stasis)',
    en: 'Gastrointestinal Stasis',
    species: ['rabbit'],
    symptoms: ['anorexia', 'bloat', 'depression', 'weakness'],
    treatment:
        'سائل وريدي/تحت الجلد + تغذية قسرية (syringe feeding) بخضار ورقية + تحريك الأنبوبة + '
        'مسكن ألم + مكافحة الألم — أرنب ما أكلش24 ساعة = طوارئ.',
    prognosis: 'جيد مع التدخل المبكر؛ قد يتطور لانسداد أو تسمم حيوي مع نفوق.',
    prevention: 'قش/علف ورقي حر في كل وقت + حركة يومية + تغيير علف تدريجي + ماء دائماً.',
    source: k5min,
    emergency: true,
  ),
  Disease(
    id: 'rabbit_dental',
    ar: 'سوء إطباق الأسنان',
    en: 'Dental Malocclusion',
    species: ['rabbit'],
    symptoms: ['anorexia', 'salivation', 'weight_loss', 'lameness'],
    treatment: 'برد/قص أسنان بيطري كل 4-6 أسابيع في الحالات المزمنة + علاج تقرحات الفم المرافقة.',
    prognosis: 'مزمن قابل للإدارة لكن يحتاج متابعة دورية مدى الحياة.',
    prevention: 'علف قش كافٍ (يفحّم الأسنان طبيعياً) + خشب مضغ + فحص دوري.',
    source: k5min,
  ),
  Disease(
    id: 'rabbit_snuffles',
    ar: 'إفرازات أنفية (باسطيلا)',
    en: 'Pasteurellosis (Snuffles)',
    species: ['rabbit'],
    symptoms: ['nasal_discharge', 'sneeze', 'anorexia', 'depression'],
    treatment: 'مضاد حيوي حساس (إنروفلوكساسين/أموكسيسيلين بحذر — الأرانب حساسة للبنسلين) + تنظيف الأنف.',
    prognosis: 'مزمن قد يعود؛ نادراً يتطور لالتهاب أذن أو رئة.',
    prevention: 'تهوية ممتازة + إزالة الأمونيا (نظافة الأدراج) + عزل المصاب.',
    source: kMerck,
  ),

  // ============ الحيوانات المنزلية: طيور الزينة ============
  Disease(
    id: 'bird_pbfd',
    ar: 'مرض تنكس الريش (PBFD)',
    en: 'Psittacine Beak and Feather Disease',
    species: ['bird'],
    symptoms: ['alopecia', 'skin_nodules', 'weight_loss', 'depression'],
    treatment: 'لا علاج — عزل ودعم غذائي. الفيروس مقاوم في البيئة لأشهر.',
    prognosis: 'مزمن مميت غالباً في الببغاء الصغير.',
    prevention: 'فحص قبل الشراء (PCR) + تعقيم الأدوات + عزل الطيور الجديدة.',
    source: kMerck,
  ),
  Disease(
    id: 'bird_psittacosis',
    ar: 'الكلاميديا (التهاب رئوي الببغاء)',
    en: 'Psittacosis / Chlamydiosis',
    species: ['bird'],
    symptoms: ['nasal_discharge', 'ocular_discharge', 'diarrhea', 'depression', 'anorexia'],
    treatment: 'دوسيكلين 25-50 مجم/كجم في العلف 45 يوم + عزل. ⚠️ مرض منتقل للإنسان (زؤونوزي).',
    prognosis: 'جيد مع العلاج الكامل؛ قد يبقى حاملاً.',
    prevention: 'فحص دوري + تعقيم البيئة + غسل اليدين بعد كل تعامل.',
    source: kMerck,
  ),
  Disease(
    id: 'bird_respiratory',
    ar: 'عدوى تنفسية بالطيور (عطس وصفير)',
    en: 'Avian Respiratory Infection',
    species: ['bird'],
    symptoms: ['sneeze', 'nasal_discharge', 'dyspnea', 'depression', 'anorexia'],
    treatment: 'مضاد حيوري حساس (تيروسين/دوسيكلين في الماء) + تهوية نظيفة + دعم غذائي وحراري.',
    prognosis: 'جيد مبكراً؛ خطير في الطيور الصغيرة (الدرنجة والبادجي).',
    prevention: 'تهوية + عدم الازدحام + عزل الطيور الجديدة 2-4 أسابيع.',
    source: kMerck,
  ),
  Disease(
    id: 'bird_feather_plucking',
    ar: 'نتف الريش والعض الذاتي',
    en: 'Feather Plucking',
    species: ['bird'],
    symptoms: ['alopecia', 'depression'],
    treatment:
        'فحص سببي: طفيليات، فطريات، نقص فيتامين أ، ملل، ضوء غير كافٍ، صحة أسنان. '
        'علاج السبب + تغذية متنوعة + ألعاب وتفاعل يومي + تقصيص أطراف الجناح عند العض.',
    prognosis: 'جيد لو عولج السبب مبكراً؛ المزمن قد يبقى عادة سلوكية.',
    prevention: 'تغذية متوازنة (حبوب + خضار + بذور باعتدال) + ضوء طبيعي10-12 ساعة + تفاعل يومي.',
    source: k5min,
  ),

  // ============ الحيوانات المنزلية: الكلاب والقطط (إضافات) ============
  Disease(
    id: 'cat_ckd',
    ar: 'مرض الكلى المزمن (القطط الكبيرة)',
    en: 'Chronic Kidney Disease',
    species: ['cat'],
    symptoms: ['weight_loss', 'anorexia', 'dehydration', 'depression', 'vomiting'],
    treatment:
        'سوائل تحت الجلد دورياً + حمية كلى (بروتين منخفض جودة عالية) + مضاد اقيء + فوسفات '
        'ب Binder + تحكم في ضغط الدم (أملوديبين).',
    prognosis: 'تقدمي — إدارة تخفف الأعراض وتطيل العمر (شهر إلى سنوات).',
    prevention: 'فحص دوري سنوي فوق سن7 + ماء في أطباق واسعة (تفضله القطط) + حمية وقائية.',
    source: k5min,
  ),
  Disease(
    id: 'cat_hyperthyroid',
    ar: 'فرط نشاط الغدة الدرقية',
    en: 'Feline Hyperthyroidism',
    species: ['cat'],
    symptoms: ['weight_loss', 'anorexia', 'vomiting', 'depression'],
    treatment:
        'ميثيمازول (دواء بشري) فموي مرتين يومياً أو شريط درقية + متابعة وظائف كلية أسبوع2-4.',
    prognosis: 'جيد مع العلاج — من أشهر أمراض القطط فوق سن8.',
    prevention: 'فحص درقية سنوي للقطط العجوزة + تجنب طعام ملوث (أطعمة مكملات أحماض أمينية).',
    source: k5min,
  ),
  Disease(
    id: 'dog_atopic',
    ar: 'التهاب الجلد التحسسي (الحساسية)',
    en: 'Atopic Dermatitis',
    species: ['dog'],
    symptoms: ['pruritus', 'crusts', 'ocular_discharge', 'alopecia'],
    treatment:
        'مضادات حساسية (سيتيريزين/كلورفينرامين) + أوميغا3 + علاج التهاب ثانوي + '
        'حمية حساسية (بروتين جديد) + علاج مناعي (Apoquel/ Cytopoint) عند الشدة.',
    prognosis: 'مزمن موسمي — إدارة طويلة المدى ناجحة غالباً.',
    prevention: 'تجنب مسببات الحساسية + استحمام كل 1-2 أسبوع بشامبو طبي.',
    source: k5min,
  ),
  Disease(
    id: 'dog_otitis',
    ar: 'التهاب الأذن',
    en: 'Otitis Externa',
    species: ['dog'],
    symptoms: ['pruritus', 'depression'],
    treatment: 'تنظيف قنات الأذن + قطرات مضاد حيوي/مضاد فطري (وتيرميسين/إيوتريميزول) + خافض حكة.',
    prognosis: 'جيد؛ تكراره شائع في الأذنين واقفة (الكوكير) — يحتاج صيانة دورية.',
    prevention: 'تجفيف الأذن بعد السباحة + تنظيف أسبوعي للأسنيقة + علاج الحساسية المرافقة.',
    source: k5min,
  ),
  Disease(
    id: 'dog_heatstroke',
    ar: 'ضربة الشمس (السخونة)',
    en: 'Heat Stroke',
    species: ['dog', 'cat', 'bird', 'rabbit'],
    symptoms: ['dyspnea', 'weakness', 'convulsions', 'depression'],
    treatment:
        'طوارئ: تبريد فوري بماء بارد (غير ثلجي) + مراقبة حرارة كل5 دقائق حتى39.5 + '
        'محلول ملحي وريدي + خافض حرارة (ميلوكسيكام) + دعم كلوي. ❌ ممنوع خافضات حرارة ستيرويدية.',
    prognosis: 'خطر الحياة لو تأخر التبريد5 دقائق؛ يزداد في الطقس المصري الصيفي.',
    prevention: 'لا ترك الحيوان في سيارة أبداً + ماء ظل دائم + تجنب الرياضة في الظهيرة + تهوية.',
    source: kMerck,
    emergency: true,
  ),
  Disease(
    id: 'dog_chocolate',
    ar: 'تسمم الشوكولاتة/البصل/الكباب',
    en: 'Chocolate/Onion/Garlic Toxicity',
    species: ['dog', 'cat'],
    symptoms: ['vomiting', 'diarrhea', 'weakness', 'aggression', 'convulsions'],
    treatment:
        'إزالة السم مبكراً (إيحاء قيء خلال ساعتين) + فحم نشط + سوائل وريدية + '
        'مراقبة نظم القلب (الشوكولاتة) + نقل الدم عند فقر الدم (البصل/الكباب).',
    prognosis: 'جيد لو عولج قبل ظهور الأعراض؛ الشوكولاتة الداكنة والكميات الكبيرة خطيرة.',
    prevention: 'إخفاء الشوكولاتة والأطعمة المتبخرة + تعليم أفراد المنزل.',
    source: k5min,
    emergency: true,
  ),
  Disease(
    id: 'dog_periodontal',
    ar: 'أمراض اللثة والأسنان',
    en: 'Periodontal Disease',
    species: ['dog', 'cat'],
    symptoms: ['salivation', 'anorexia', 'weight_loss', 'depression'],
    treatment: 'تنظيف أسنان تحت التخدير + خلع الأسنان المتضررة + مضاد حيوري موضعي + تفريش يومي.',
    prognosis: 'جيد — من أكثر المشاكل شيوعاً فوق سن3 سنوات.',
    prevention: 'تفريش بسيط يومياً + مكافحات أسنان + فحص سنوي.',
    source: k5min,
  ),
];
