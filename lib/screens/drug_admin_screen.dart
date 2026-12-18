import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/lang.dart';
import '../data/med_drug.dart';
import '../data/best_drug_store.dart';
import '../widgets/ui.dart';

/// شاشة إدارة مراجعة قاعدة «أفضل دواء»:
/// إضافة/تعديل دواء، اعتماد المصدر، إصدار نسخة جديدة دون تحديث التطبيق،
/// تصدير CSV وJSON، واستيراد نسخة JSON.
class DrugAdminScreen extends StatefulWidget {
  const DrugAdminScreen({super.key});

  @override
  State<DrugAdminScreen> createState() => _DrugAdminScreenState();
}

class _DrugAdminScreenState extends State<DrugAdminScreen> {
  List<MedDrug> _list = const [];
  Set<String> _approved = const {};
  String _version = '1.0';
  String _date = '12/2026';
  String _q = '';

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final list = await BestDrugStore.all();
    final ap = await BestDrugStore.approvedIds();
    final v = await BestDrugStore.version();
    final d = await BestDrugStore.versionDate();
    if (!mounted) return;
    setState(() {
      _list = list;
      _approved = ap;
      _version = v;
      _date = d;
    });
  }

  Future<void> _snack(String msg) async {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), duration: const Duration(seconds: 3)));
  }

  Future<void> _exportJson() async {
    final s = await BestDrugStore.toJsonString();
    await Share.share(s);
    _snack(L('JSON exported (${s.length} chars)', 'تم تصدير JSON'));
  }

  Future<void> _exportCsv() async {
    final s = await BestDrugStore.toCsvString();
    await Share.share(s);
    _snack(L('CSV exported', 'تم تصدير CSV'));
  }

  Future<void> _importJson() async {
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(L('Import DB version JSON', 'استيراد نسخة قاعدة JSON')),
        content: SizedBox(
          width: 420,
          child: TextField(
            controller: ctrl,
            maxLines: 8,
            decoration: const InputDecoration(
              hintText: '{ "version": "2.0", "drugs": [ ... ] }',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(L('Cancel', 'إلغاء'))),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(L('Import', 'استيراد'))),
        ],
      ),
    );
    if (ok != true) return;
    final n = await BestDrugStore.importJson(ctrl.text);
    await _reload();
    _snack(L('Imported $n drugs', 'تم استيراد $n دواء'));
  }

  Future<void> _bumpVersion() async {
    final v = await BestDrugStore.bumpVersion();
    await _reload();
    _snack(L('New DB version released: $v (no app update needed)',
        'صدرت نسخة قاعدة جديدة: $v (بدون تحديث التطبيق)'));
  }

  Future<void> _approve(MedDrug d) async {
    await BestDrugStore.approve(d.id);
    await _reload();
    _snack(L('Source approved: ${d.ar}', 'تم اعتماد المصدر: ${d.ar}'));
  }

  @override
  Widget build(BuildContext context) {
    final list = _list.where((d) {
      if (_q.isEmpty) return true;
      final q = _q.toLowerCase();
      return d.ar.contains(_q) ||
          d.en.toLowerCase().contains(q) ||
          d.brand.toLowerCase().contains(q) ||
          d.active.toLowerCase().contains(q);
    }).toList()
      ..sort((a, b) {
        final c = a.domain.compareTo(b.domain);
        return c != 0 ? c : a.ar.compareTo(b.ar);
      });

    return Scaffold(
      appBar: AppBar(title: Text(L('Database management', 'إدارة قاعدة الأدوية'))),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(null),
        icon: const Icon(Icons.add),
        label: Text(L('Add drug', 'إضافة دواء')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // بطاقة النسخة
          AppCard(
            color: const Color(0xFFE0F2F1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.verified, color: kBrandColor, size: 22),
                    const SizedBox(width: 8),
                    Text(
                      L('DB version $_version — reviewed $_date',
                          'نسخة القاعدة $_version — مراجعة $_date'),
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  L('${_list.length} drugs — changes apply instantly without app update',
                      '${_list.length} دواء — أي تعديل يُطبَّق فوراً بدون تحديث التطبيق'),
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _btn(Icons.data_object, L('Export JSON', 'تصدير JSON'),
                        _exportJson),
                    _btn(Icons.table_chart, L('Export CSV', 'تصدير CSV'),
                        _exportCsv),
                    _btn(Icons.download, L('Import version', 'استيراد نسخة'),
                        _importJson),
                    _btn(Icons.new_releases, L('New version', 'إصدار نسخة'),
                        _bumpVersion),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // بحث
          TextField(
            decoration: InputDecoration(
              hintText: L('Search name / brand / active…',
                  'ابحث بالاسم أو التجاري أو المادة الفعالة…'),
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onChanged: (v) => setState(() => _q = v.trim()),
          ),
          const SizedBox(height: 8),
          ...list.map((d) => Card(
                child: ListTile(
                  dense: true,
                  leading: CircleAvatar(
                    radius: 16,
                    backgroundColor: (d.domain == 'vet'
                            ? const Color(0xFF00695C)
                            : const Color(0xFF1565C0))
                        .withOpacity(0.12),
                    child: Icon(
                        d.route == 'eye'
                            ? Icons.remove_red_eye_outlined
                            : d.route == 'ear'
                                ? Icons.hearing_outlined
                                : Icons.medication_outlined,
                        size: 17,
                        color: d.domain == 'vet'
                            ? const Color(0xFF00695C)
                            : const Color(0xFF1565C0)),
                  ),
                  title: Text(L(d.en, d.ar),
                      style: const TextStyle(
                          fontSize: 13.5, fontWeight: FontWeight.bold)),
                  subtitle: Wrap(
                    spacing: 4,
                    runSpacing: 3,
                    children: [
                      Pill(
                          text: d.domain == 'vet'
                              ? L('Vet', 'بيطري')
                              : L('Human', 'بشري'),
                          color: d.domain == 'vet'
                              ? const Color(0xFF00695C)
                              : const Color(0xFF1565C0)),
                      if (!d.confirmed)
                        const Pill(text: 'غير مؤكد', color: Color(0xFFF9A825)),
                      if (_approved.contains(d.id))
                        const Pill(text: 'معتمد', color: Color(0xFF2E7D32)),
                    ],
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (v) {
                      if (v == 'approve') _approve(d);
                      if (v == 'edit') _edit(d);
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(
                        value: 'approve',
                        child: Row(children: [
                          const Icon(Icons.verified_outlined, size: 18),
                          const SizedBox(width: 8),
                          Text(L('Approve source', 'اعتماد المصدر')),
                        ]),
                      ),
                      PopupMenuItem(
                        value: 'edit',
                        child: Row(children: [
                          const Icon(Icons.edit_outlined, size: 18),
                          const SizedBox(width: 8),
                          Text(L('Edit', 'تعديل')),
                        ]),
                      ),
                    ],
                  ),
                  onTap: () => _edit(d),
                ),
              )),
          const SizedBox(height: 70),
        ],
      ),
    );
  }

  Widget _btn(IconData icon, String label, Future<void> Function() onTap) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 17),
      label: Text(label, style: const TextStyle(fontSize: 12.5)),
    );
  }

  Future<void> _edit(MedDrug? d) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DrugFormScreen(drug: d)),
    );
    if (saved == true) await _reload();
  }
}

/// نموذج إضافة/تعديل دواء
class DrugFormScreen extends StatefulWidget {
  final MedDrug? drug;
  const DrugFormScreen({super.key, this.drug});

  @override
  State<DrugFormScreen> createState() => _DrugFormScreenState();
}

class _DrugFormScreenState extends State<DrugFormScreen> {
  late final Map<String, TextEditingController> c;
  late String domain;
  late String route;
  late bool rx;
  late bool confirmed;

  @override
  void initState() {
    super.initState();
    final d = widget.drug;
    c = {
      for (final k in _keys)
        k: TextEditingController(text: d == null ? '' : _read(d, k)),
    };
    domain = d?.domain ?? 'human';
    route = d?.route ?? 'oral';
    rx = d?.rx ?? true;
    confirmed = d?.confirmed ?? true;
  }

  static const _keys = [
    'ar', 'en', 'brand', 'active', 'strength', 'form', 'indications',
    'indKeys', 'dose', 'mgPerKg', 'frequency', 'duration', 'ageLimits',
    'pregnancy', 'lactation', 'renal', 'hepatic', 'contraindications',
    'interactions', 'alternative', 'package', 'price', 'source', 'reviewed',
    'speciesKeys', 'withdrawal', 'allergyKeys',
  ];

  static String _read(MedDrug d, String k) {
    switch (k) {
      case 'ar': return d.ar;
      case 'en': return d.en;
      case 'brand': return d.brand;
      case 'active': return d.active;
      case 'strength': return d.strength ?? '';
      case 'form': return d.form;
      case 'indications': return d.indications;
      case 'indKeys': return d.indKeys.join('، ');
      case 'dose': return d.dose;
      case 'mgPerKg': return d.mgPerKg?.toString() ?? '';
      case 'frequency': return d.frequency;
      case 'duration': return d.duration;
      case 'ageLimits': return d.ageLimits;
      case 'pregnancy': return d.pregnancy;
      case 'lactation': return d.lactation;
      case 'renal': return d.renal;
      case 'hepatic': return d.hepatic;
      case 'contraindications': return d.contraindications;
      case 'interactions': return d.interactions;
      case 'alternative': return d.alternative;
      case 'package': return d.package ?? '';
      case 'price': return d.price ?? '';
      case 'source': return d.source;
      case 'reviewed': return d.reviewed;
      case 'speciesKeys': return d.speciesKeys.join('، ');
      case 'withdrawal': return d.withdrawal;
      case 'allergyKeys': return d.allergyKeys.join('، ');
    }
    return '';
  }

  List<String> _split(String v) => v
      .split(RegExp('[،,]'))
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  Future<void> _save() async {
    final now = DateTime.now();
    final today =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
    final id = widget.drug?.id ??
        'm_${now.millisecondsSinceEpoch}';
    final source = c['source']!.text.trim();
    if (c['ar']!.text.trim().isEmpty || source.isEmpty) {
      _snack(L('Name and source are required', 'الاسم والمصدر مطلوبان'));
      return;
    }
    final d = MedDrug(
      id: id,
      ar: c['ar']!.text.trim(),
      en: c['en']!.text.trim(),
      brand: c['brand']!.text.trim(),
      active: c['active']!.text.trim(),
      strength: c['strength']!.text.trim().isEmpty
          ? null
          : c['strength']!.text.trim(),
      domain: domain,
      form: c['form']!.text.trim(),
      route: route,
      indications: c['indications']!.text.trim(),
      indKeys: _split(c['indKeys']!.text),
      dose: c['dose']!.text.trim(),
      mgPerKg: double.tryParse(c['mgPerKg']!.text.trim()),
      frequency: c['frequency']!.text.trim(),
      duration: c['duration']!.text.trim(),
      ageLimits: c['ageLimits']!.text.trim().isEmpty
          ? 'حسب استشارة الطبيب'
          : c['ageLimits']!.text.trim(),
      pregnancy: c['pregnancy']!.text.trim(),
      lactation: c['lactation']!.text.trim(),
      renal: c['renal']!.text.trim(),
      hepatic: c['hepatic']!.text.trim(),
      contraindications: c['contraindications']!.text.trim(),
      interactions: c['interactions']!.text.trim(),
      alternative: c['alternative']!.text.trim(),
      package: c['package']!.text.trim().isEmpty
          ? null
          : c['package']!.text.trim(),
      price: c['price']!.text.trim().isEmpty
          ? null
          : c['price']!.text.trim(),
      rx: rx,
      source: source,
      reviewed: c['reviewed']!.text.trim().isEmpty
          ? today
          : c['reviewed']!.text.trim(),
      confirmed: confirmed,
      allergyKeys: _split(c['allergyKeys']!.text),
      speciesKeys: _split(c['speciesKeys']!.text),
      withdrawal: c['withdrawal']!.text.trim().isEmpty
          ? 'لا تنطبق (دواء بشري أصل)'
          : c['withdrawal']!.text.trim(),
    );
    await BestDrugStore.upsert(d);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  void dispose() {
    for (final ctrl in c.values) {
      ctrl.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.drug == null
            ? L('Add drug', 'إضافة دواء')
            : L('Edit drug', 'تعديل دواء')),
        actions: [
          TextButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save, color: Colors.white),
            label: Text(L('Save', 'حفظ'),
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Row(
            children: [
              Expanded(
                child: SegmentedButton<String>(
                  segments: [
                    ButtonSegment(value: 'human', label: Text(L('Human', 'بشري'))),
                    ButtonSegment(value: 'vet', label: Text(L('Vet', 'بيطري'))),
                  ],
                  selected: {domain},
                  onSelectionChanged: (s) => setState(() => domain = s.first),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SegmentedButton<String>(
                  segments: [
                    ButtonSegment(value: 'oral', label: Text(L('Oral', 'فموي'))),
                    ButtonSegment(value: 'eye', label: Text(L('Eye', 'عين'))),
                    ButtonSegment(value: 'ear', label: Text(L('Ear', 'أذن'))),
                  ],
                  selected: {route},
                  onSelectionChanged: (s) => setState(() => route = s.first),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            dense: true,
            title: Text(L('Requires prescription', 'يحتاج وصفة')),
            value: rx,
            onChanged: (v) => setState(() => rx = v),
          ),
          SwitchListTile(
            dense: true,
            title: Text(L('Info confirmed by source', 'المعلومات مؤكدة من المصدر')),
            subtitle: Text(L('Uncheck → shown as «غير مؤكد»',
                'ألغِ التحديد → يُعرض بعلامة «غير مؤكد»')),
            value: confirmed,
            onChanged: (v) => setState(() => confirmed = v),
          ),
          ..._keys.map((k) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TextField(
                  controller: c[k],
                  maxLines: (k == 'dose' ||
                          k == 'indications' ||
                          k == 'contraindications' ||
                          k == 'interactions' ||
                          k == 'alternative' ||
                          k == 'pregnancy')
                      ? 2
                      : 1,
                  decoration: InputDecoration(
                    labelText: _label(k),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)),
                    isDense: true,
                  ),
                ),
              )),
          const SizedBox(height: 60),
        ],
      ),
    );
  }

  String _label(String k) {
    switch (k) {
      case 'ar': return L('Arabic name', 'الاسم بالعربي *');
      case 'en': return L('English/scientific name', 'الاسم العلمي إنجليزي');
      case 'brand': return L('Brands in Egypt', 'الأسماء التجارية في مصر');
      case 'active': return L('Active ingredient', 'المادة الفعالة *');
      case 'strength': return L('Concentration', 'التركيز');
      case 'form': return L('Form', 'الشكل (قرص/قطرة عين…)');
      case 'indications': return L('Indications', 'الدواعي');
      case 'indKeys': return L('Search keywords (،)', 'كلمات البحث (،)');
      case 'dose': return L('Dose', 'الجرعة');
      case 'mgPerKg': return L('mg/kg (for weight calc)', 'مجم/كجم (للحساب بالوزن)');
      case 'frequency': return L('Times per day', 'عدد المرات يومياً');
      case 'duration': return L('Duration', 'المدة');
      case 'ageLimits': return L('Age limits', 'حدود السن');
      case 'pregnancy': return L('Pregnancy', 'الحمل');
      case 'lactation': return L('Lactation', 'الرضاعة');
      case 'renal': return L('Kidney', 'الكلى');
      case 'hepatic': return L('Liver', 'الكبد');
      case 'contraindications': return L('Contraindications', 'موانع الاستعمال');
      case 'interactions': return L('Interactions', 'التداخلات');
      case 'alternative': return L('Alternative', 'البديل');
      case 'package': return L('Package size', 'حجم العبوة');
      case 'price': return L('Price EGP (approx)', 'السعر ج.م (تقريبي)');
      case 'source': return L('Source (required)', 'المصدر *');
      case 'reviewed': return L('Review date (dd/mm/yyyy)', 'تاريخ المراجعة');
      case 'speciesKeys': return L('Species keys (،)', 'أنواع بيطري (،)');
      case 'withdrawal': return L('Withdrawal period', 'فترة السحب');
      case 'allergyKeys': return L('Allergy keywords (،)', 'كلمات الحساسية (،)');
    }
    return k;
  }
}
