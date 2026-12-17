import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/lang.dart';
import '../data/drugs.dart';
import '../data/symptoms.dart';
import '../engine/diagnosis_engine.dart';
import '../widgets/ui.dart';

class CheckerScreen extends StatefulWidget {
  /// أعراض مبدئية (تُستخدم عند الفتح من دليل الأمراض)
  final List<String>? initialSymptoms;

  /// نوع الحيوان المحدد مسبقاً
  final String? initialSpecies;

  const CheckerScreen({
    super.key,
    this.initialSymptoms,
    this.initialSpecies,
  });

  @override
  State<CheckerScreen> createState() => _CheckerScreenState();
}

class _CheckerScreenState extends State<CheckerScreen> {
  final Set<String> _selected = {};
  String? _species;
  String _query = '';
  List<DiagnosisResult> _results = [];

  @override
  void initState() {
    super.initState();
    if (widget.initialSpecies != null) _species = widget.initialSpecies;
    if (widget.initialSymptoms != null) {
      _selected.addAll(widget.initialSymptoms!);
    }
    _recalc();
  }

  /// تجمعات سريرية شائعة — ضغطة واحدة تضيف عدة أعراض (EN/AR)
  static const List<(String, String, List<String>)> _presets = [
    ('Diarrhea, vomiting & dehydration', 'إسهال وقيء وجفاف',
        ['diarrhea', 'vomiting', 'dehydration', 'anorexia', 'depression']),
    ('Fever & respiratory discharge', 'حمى وإفرازات تنفسية',
        ['fever', 'cough', 'nasal_discharge', 'dyspnea']),
    ('Itchy, crusty skin', 'حكة وقشور جلدية',
        ['pruritus', 'crusts', 'alopecia', 'skin_nodules']),
    ('Lethargy & appetite loss', 'خمول وفقدان شهية',
        ['depression', 'anorexia', 'weakness', 'weight_loss']),
    ('Neurologic signs', 'أعراض عصبية',
        ['convulsions', 'ataxia', 'circling', 'aggression']),
    ('Abortion & retained placenta', 'إجهاض وركود مشيمة',
        ['abortion', 'vaginal_discharge', 'retained_placenta']),
    ('Lameness & joint swelling', 'عرج وتورم مفصل',
        ['lameness', 'joint_swelling', 'fever']),
    ('Sudden death', 'نفوق مفاجئ', ['sudden_death', 'cluster_deaths']),
    ('Blood in urine', 'بول دموي', ['hematuria', 'anuria']),
    ('Vomiting & bloody stool', 'قيء ودم بالبراز',
        ['vomiting', 'bloody_diarrhea', 'dehydration']),
  ];

  void _recalc() {
    _results = runDiagnosis(
      selectedSymptoms: _selected.toList(),
      species: _species,
    );
  }

  void _togglePreset(List<String> ids) {
    setState(() {
      final allIn = ids.every(_selected.contains);
      if (allIn) {
        _selected.removeAll(ids);
      } else {
        _selected.addAll(ids);
      }
      _recalc();
    });
  }

  void _clear() {
    setState(() {
      _selected.clear();
      _results = [];
      _query = '';
    });
  }

  Widget _symptomTile(Symptom s) {
    return CheckboxListTile(
      dense: true,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(symptomLabel(s), style: const TextStyle(fontSize: 13.5)),
      value: _selected.contains(s.id),
      onChanged: (_) => setState(() {
        if (_selected.contains(s.id)) {
          _selected.remove(s.id);
        } else {
          _selected.add(s.id);
        }
        _recalc();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final groups = symptomsByGroup();

    return Scaffold(
      appBar: AppBar(
        title: Text(L('Symptom Diagnosis', 'تشخيص بالأعراض')),
        actions: [
          IconButton(
            onPressed: _selected.isEmpty ? null : _clear,
            icon: const Icon(Icons.refresh),
            tooltip: L('Clear selection', 'مسح الاختيارات'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // اختيار نوع الحيوان
          SectionTitle(
              text: L('1) Animal species', '1) نوع الحيوان'), icon: Icons.pets),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              ChoiceChip(
                label: Text(L('All', 'الكل')),
                selected: _species == null,
                onSelected: (_) => setState(() {
                  _species = null;
                  _recalc();
                }),
              ),
              ...kSpecies.entries.map((e) => ChoiceChip(
                    label: Text(speciesName(e.key),
                        style: const TextStyle(fontSize: 12)),
                    selected: _species == e.key,
                    onSelected: (_) => setState(() {
                      _species = e.key;
                      _recalc();
                    }),
                  )),
            ],
          ),
          const SizedBox(height: 8),

          // تجمعات سريرية جاهزة — ضغطة واحدة
          SectionTitle(
              text: L('Common syndromes — one tap',
                  'تجمعات شائعة — ضغطة واحدة'),
              icon: Icons.bolt),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _presets.map((p) {
              final active = p.$3.every(_selected.contains);
              return FilterChip(
                label: Text(L(p.$1, p.$2),
                    style: const TextStyle(fontSize: 12)),
                selected: active,
                selectedColor: kBrandColor.withOpacity(0.2),
                checkmarkColor: kBrandColor,
                onSelected: (_) => _togglePreset(p.$3),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),

          // بحث فوري في الأعراض
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: L('Type a sign... e.g. fever, diarrhea, lameness',
                  'اكتب عرضاً... مثال: حمى، إسهال، عرج'),
              hintStyle: const TextStyle(fontSize: 13),
              prefixIcon: const Icon(Icons.search),
              isDense: true,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 8),

          // الأعراض المختارة كشرائح قابلة للحذف
          if (_selected.isNotEmpty) ...[
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: _selected.map((id) {
                final s = kSymptoms.firstWhere(
                  (x) => x.id == id,
                  orElse: () => Symptom(id: id, ar: id, group: ''),
                );
                return InputChip(
                  label: Text(symptomLabel(s),
                      style: const TextStyle(fontSize: 12)),
                  deleteIconColor: kBrandColor,
                  onDeleted: () => setState(() {
                    _selected.remove(id);
                    _recalc();
                  }),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
          ],

          // النتائج أولاً
          if (_selected.isNotEmpty) ...[
            SectionTitle(
                text: L('2) Likely diagnoses (${_results.length})',
                    '2) النتائج المتوقعة (${_results.length})'),
                icon: Icons.assignment_outlined),
            if (_results.isEmpty)
              AppCard(
                color: const Color(0xFFFFF3E0),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: kAccent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        L(
                          'No diseases match these signs for this species — try another species or add signs.',
                          'لا توجد أمراض مطابقة لهذه الأعراض مع هذا النوع — جرّب نوعاً آخر أو أضف أعراضًا.',
                        ),
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ..._results.map((r) => _ResultCard(result: r)),
            const SizedBox(height: 8),
          ],

          // قائمة الأعراض (بحث أو تصفح بالمجموعات)
          if (_query.trim().isEmpty) ...[
            SectionTitle(
                text: L('3) Select observed signs (or use search above)',
                    '3) اختر الأعراض الظاهرة (أو استخدم البحث أعلاه)'),
                icon: Icons.checklist),
            ...groups.entries.map((g) => Card(
                  child: ExpansionTile(
                    shape: const Border(),
                    title: Text(
                      groupLabel(g.key),
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: Text(
                      L(
                        '${g.value.where((s) => _selected.contains(s.id)).length} / ${g.value.length} selected',
                        '${g.value.where((s) => _selected.contains(s.id)).length} / ${g.value.length} مُختارة',
                      ),
                      style:
                          const TextStyle(fontSize: 11, color: kBrandColor),
                    ),
                    children: g.value.map(_symptomTile).toList(),
                  ),
                )),
          ] else ...[
            Builder(builder: (context) {
              final q = _query.trim();
              final ql = q.toLowerCase();
              final hits = kSymptoms
                  .where((s) =>
                      s.ar.contains(q) ||
                      (s.en?.toLowerCase().contains(ql) ?? false))
                  .toList();
              if (hits.isEmpty) {
                return EmptyHint(
                  icon: Icons.search_off,
                  text: L(
                    'No sign with that name — try a shorter word like fever, cough, lameness',
                    'لا يوجد عرض بهذا الاسم — جرّب كلمة أقصر مثل: حمى، سعال، عرج',
                  ),
                );
              }
              return Card(
                child: Column(
                  children: hits.map(_symptomTile).toList(),
                ),
              );
            }),
          ],
          DisclaimerBar(
            text: L(
              'Diagnosis is based only on sign matching — several diseases share '
              'signs, and clinical & lab tests (blood, stool, milk) are required to confirm.',
              'التشخيص إرشادي مبني على مطابقة الأعراض فقط — بعض الأمراض '
              'تشترك في الأعراض نفسها ولا بد من الفحص السريري والمخبري '
              '(دم، براز، لبّ) لتأكيد التشخيص.',
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final DiagnosisResult result;

  const _ResultCard({required this.result});

  String _symptomLabel(String id) {
    final s = kSymptoms.firstWhere(
      (x) => x.id == id,
      orElse: () => Symptom(id: id, ar: id, group: ''),
    );
    return symptomLabel(s);
  }

  @override
  Widget build(BuildContext context) {
    final d = result.disease;
    final scoreColor = result.score >= 70
        ? const Color(0xFFC62828)
        : result.score >= 45
            ? kAccent
            : const Color(0xFF1565C0);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            L(d.en, d.ar),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15.5),
                          ),
                        ),
                        if (d.emergency)
                          Pill(
                              text: L('Emergency', 'طوارئ'),
                              color: const Color(0xFFC62828)),
                      ],
                    ),
                    Text(
                      L(d.ar, d.en),
                      style: TextStyle(
                          fontSize: 11.5, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: scoreColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: scoreColor),
                ),
                child: Text(
                  '${result.score.toStringAsFixed(0)}%',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: scoreColor),
                ),
              ),
            ],
          ),
          const Divider(),
          SectionTitle(
              text: L('Matching signs (${result.matched.length})',
                  'الأعراض المتطابقة (${result.matched.length})'),
              icon: Icons.check_circle_outline),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: result.matched
                .map((s) => Pill(text: _symptomLabel(s), color: const Color(0xFF2E7D32)))
                .toList(),
          ),
          if (result.missing.isNotEmpty) ...[
            SectionTitle(
                text: L('Missing signs that would confirm',
                    'أعراض ناقصة قد تؤكد التشخيص'),
                icon: Icons.radio_button_unchecked),
            Wrap(
              spacing: 5,
              runSpacing: 5,
              children: result.missing
                  .map((s) => Pill(text: _symptomLabel(s), color: Colors.grey))
                  .toList(),
            ),
          ],
          const SizedBox(height: 4),
          KeyValue(
              k: L('Treatment in Egypt', 'العلاج في مصر'),
              v: d.treatment,
              icon: Icons.medication),
          KeyValue(
              k: L('Prognosis', 'التوقع'),
              v: d.prognosis,
              icon: Icons.favorite_outline),
          KeyValue(
              k: L('Prevention', 'الوقاية'),
              v: d.prevention,
              icon: Icons.shield_outlined),
          KeyValue(
              k: L('Reference', 'المرجع'),
              v: d.source,
              icon: Icons.menu_book_outlined),
          if (d.species.isNotEmpty)
            KeyValue(
                k: L('Species', 'الأنواع'),
                v: d.species.map(speciesName).join(L(', ', '، ')),
                icon: Icons.pets),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () {
                var text = L('Diagnosis result from the Vet app:', 'نتيجة التشخيص من تطبيق Vet:') +
                    '\n${L(d.en, d.ar)} (${result.score.toStringAsFixed(0)}%)\n' +
                    L('Treatment:', 'العلاج:') +
                    ' ${d.treatment}';
                if (text.length > 1700) text = text.substring(0, 1700);
                launchUrl(Uri.parse(
                    'https://wa.me/201114366426?text=${Uri.encodeComponent(text)}'));
              },
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              icon: const Icon(Icons.chat),
              label: Text(
                L('Send result & treatment to the doctor',
                    'إرسال النتيجة والعلاج للطبيب'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
