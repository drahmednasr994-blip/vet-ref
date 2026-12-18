/// نموذج دواء قاعدة «أفضل دواء» — بشري أو بيطري — مع المصدر وتاريخ المراجعة
/// قاعدة: أي معلومة غير مؤكدة تُخزّن confirmed=false وتُعرض بعلامة «غير مؤكد»
class MedDrug {
  final String id;
  final String ar; // الاسم العلمي بالعربي
  final String en; // الاسم العلمي بالإنجليزي
  final String brand; // الأسماء التجارية المتاحة في مصر
  final String active; // المادة الفعالة
  final String? strength; // التركيز (مثل0.3%)
  final String domain; // human | vet
  final String form; // قرص / شراب / قطرة عين / قطرة أذن / مرهم...
  final String route; // oral | eye | ear | topical | inhalation | injection
  final String indications; // الدواعي
  final List<String> indKeys; // كلمات مفتاحية للبحث بالعرض أو التشخيص
  final String dose; // الجرعة (نص عام)
  final double? mgPerKg; // جرعة مجم/كجم للحساب على الوزن
  final String frequency; // عدد المرات يومياً
  final String duration; // المدة
  final String ageLimits; // حدود السن
  final String pregnancy; // الحمل
  final String lactation; // الرضاعة
  final String renal; // الكلى
  final String hepatic; // الكبد
  final String contraindications; // موانع الاستعمال
  final String interactions; // التداخلات
  final String alternative; // البديل
  final String? package; // حجم العبوة
  final String? price; // السعر بالجنيه (تقريبي إن أمكن)
  final bool rx; // يحتاج وصفة طبية
  final String source; // المصدر المكتوب
  final String reviewed; // تاريخ آخر مراجعة
  final bool confirmed; // false → يُعرض «غير مؤكد»
  final List<String> allergyKeys; // كلمات لفحص الحساسية
  final List<String> speciesKeys; // بيطري: الأنواع (فارغة = الكل)
  final String withdrawal; // فترة السحب (بيطري)

  const MedDrug({
    required this.id,
    required this.ar,
    required this.en,
    required this.brand,
    required this.active,
    this.strength,
    required this.domain,
    required this.form,
    required this.route,
    required this.indications,
    this.indKeys = const [],
    required this.dose,
    this.mgPerKg,
    required this.frequency,
    required this.duration,
    this.ageLimits = 'حسب استشارة الطبيب',
    this.pregnancy = 'غير محدد في المرجع — استشر الطبيب',
    this.lactation = 'غير محدد في المرجع — استشر الطبيب',
    this.renal = 'لا تعديل جرعة موصوف في المرجع',
    this.hepatic = 'لا تعديل جرعة موصوف في المرجع',
    required this.contraindications,
    required this.interactions,
    required this.alternative,
    this.package,
    this.price,
    this.rx = true,
    required this.source,
    required this.reviewed,
    this.confirmed = true,
    this.allergyKeys = const [],
    this.speciesKeys = const [],
    this.withdrawal = 'لا تنطبق (دواء بشري أصل)',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'ar': ar,
        'en': en,
        'brand': brand,
        'active': active,
        'strength': strength,
        'domain': domain,
        'form': form,
        'route': route,
        'indications': indications,
        'indKeys': indKeys,
        'dose': dose,
        'mgPerKg': mgPerKg,
        'frequency': frequency,
        'duration': duration,
        'ageLimits': ageLimits,
        'pregnancy': pregnancy,
        'lactation': lactation,
        'renal': renal,
        'hepatic': hepatic,
        'contraindications': contraindications,
        'interactions': interactions,
        'alternative': alternative,
        'package': package,
        'price': price,
        'rx': rx,
        'source': source,
        'reviewed': reviewed,
        'confirmed': confirmed,
        'allergyKeys': allergyKeys,
        'speciesKeys': speciesKeys,
        'withdrawal': withdrawal,
      };

  factory MedDrug.fromJson(Map<String, dynamic> j) => MedDrug(
        id: j['id'] as String,
        ar: j['ar'] as String,
        en: j['en'] as String,
        brand: j['brand'] as String,
        active: j['active'] as String,
        strength: j['strength'] as String?,
        domain: j['domain'] as String,
        form: j['form'] as String,
        route: j['route'] as String,
        indications: j['indications'] as String,
        indKeys: (j['indKeys'] as List?)?.cast<String>() ?? const [],
        dose: j['dose'] as String,
        mgPerKg: (j['mgPerKg'] as num?)?.toDouble(),
        frequency: j['frequency'] as String,
        duration: j['duration'] as String,
        ageLimits: j['ageLimits'] as String? ?? 'حسب استشارة الطبيب',
        pregnancy:
            j['pregnancy'] as String? ?? 'غير محدد في المرجع — استشر الطبيب',
        lactation:
            j['lactation'] as String? ?? 'غير محدد في المرجع — استشر الطبيب',
        renal: j['renal'] as String? ?? 'لا تعديل جرعة موصوف في المرجع',
        hepatic: j['hepatic'] as String? ?? 'لا تعديل جرعة موصوف في المرجع',
        contraindications: j['contraindications'] as String,
        interactions: j['interactions'] as String,
        alternative: j['alternative'] as String,
        package: j['package'] as String?,
        price: j['price'] as String?,
        rx: j['rx'] as bool? ?? true,
        source: j['source'] as String,
        reviewed: j['reviewed'] as String,
        confirmed: j['confirmed'] as bool? ?? true,
        allergyKeys: (j['allergyKeys'] as List?)?.cast<String>() ?? const [],
        speciesKeys: (j['speciesKeys'] as List?)?.cast<String>() ?? const [],
        withdrawal: j['withdrawal'] as String? ?? 'لا تنطبق (دواء بشري أصل)',
      );
}
