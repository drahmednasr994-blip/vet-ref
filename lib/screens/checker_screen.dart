import 'package:flutter/material.dart';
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

  /// تجمعات سريرية شائعة — ضغطة واحدة تضيف عدة أعراض
  static const Map<String, List<String>> _presets = {
    'إسهال وقيء وجفاف': [
      'diarrhea',
      'vomiting',
      'dehydration',
      'anorexia',
      'depression',
    ],
    'حمى وإفرازات تنفسية': ['fever', 'cough', 'nasal_discharge', 'dyspnea'],
    'حكة وقشور جلدية': ['pruritus', 'crusts', 'alopecia', 'skin_nodules'],
    'خمول وفقدان شهية': ['depression', 'anorexia', 'weakness', 'weight_loss'],
    'أعراض عصبية': ['convulsions', 'ataxia', 'circling', 'aggression'],
    'إجهاض وركود مشيمة': [
      'abortion',
      'vaginal_discharge',
      'retained_placenta',
    ],
    'عرج وتورم مفصل': ['lameness', 'joint_swelling', 'fever'],
    'نفوق مفاجئ': ['sudden_death', 'cluster_deaths'],
    'بول دموي': ['hematuria', 'anuria'],
    'قيء ودم بالبراز': ['vomiting', 'bloody_diarrhea', 'dehydration'],
  };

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
      title: Text(s.ar, style: const TextStyle(fontSize: 13.5)),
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
        title: const Text('تشخيص بالأعراض'),
        actions: [
          IconButton(
            onPressed: _selected.isEmpty ? null : _clear,
            icon: const Icon(Icons.refresh),
            tooltip: 'مسح الاختيارات',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // اختيار نوع الحيوان
          const SectionTitle(text: '1) نوع الحيوان', icon: Icons.pets),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              ChoiceChip(
                label: const Text('الكل'),
                selected: _species == null,
                onSelected: (_) => setState(() {
                  _species = null;
                  _recalc();
                }),
              ),
              ...kSpecies.entries.map((e) => ChoiceChip(
                    label: Text(e.value, style: const TextStyle(fontSize: 12)),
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
          const SectionTitle(
              text: 'تجمعات شائعة — ضغطة واحدة', icon: Icons.bolt),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _presets.entries.map((p) {
              final active = p.value.every(_selected.contains);
              return FilterChip(
                label: Text(p.key, style: const TextStyle(fontSize: 12)),
                selected: active,
                selectedColor: kBrandColor.withOpacity(0.2),
                checkmarkColor: kBrandColor,
                onSelected: (_) => _togglePreset(p.value),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),

          // بحث فوري في الأعراض
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'اكتب عرضاً... مثال: حمى، إسهال، عرج',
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
                  label: Text(s.ar, style: const TextStyle(fontSize: 12)),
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
                text: '2) النتائج المتوقعة (${_results.length})',
                icon: Icons.assignment_outlined),
            if (_results.isEmpty)
              const AppCard(
                color: Color(0xFFFFF3E0),
                child: Row(
                  children: [
                    Icon(Icons.search, color: kAccent),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'لا توجد أمراض مطابقة لهذه الأعراض مع هذا النوع — جرّب نوعاً آخر أو أضف أعراضًا.',
                        style: TextStyle(fontSize: 13),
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
            const SectionTitle(
                text: '3) اختر الأعراض الظاهرة (أو استخدم البحث أعلاه)',
                icon: Icons.checklist),
            ...groups.entries.map((g) => Card(
                  child: ExpansionTile(
                    shape: const Border(),
                    title: Text(
                      g.key,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: Text(
                      '${g.value.where((s) => _selected.contains(s.id)).length} / ${g.value.length} مُختارة',
                      style:
                          const TextStyle(fontSize: 11, color: kBrandColor),
                    ),
                    children: g.value.map(_symptomTile).toList(),
                  ),
                )),
          ] else ...[
            Builder(builder: (context) {
              final hits = kSymptoms
                  .where((s) => s.ar.contains(_query.trim()))
                  .toList();
              if (hits.isEmpty) {
                return const EmptyHint(
                  icon: Icons.search_off,
                  text: 'لا يوجد عرض بهذا الاسم — جرّب كلمة أقصر مثل: حمى، سعال، عرج',
                );
              }
              return Card(
                child: Column(
                  children: hits.map(_symptomTile).toList(),
                ),
              );
            }),
          ],
          const DisclaimerBar(
            text: 'التشخيص إرشادي مبني على مطابقة الأعراض فقط — بعض الأمراض '
                'تشترك في الأعراض نفسها ولا بد من الفحص السريري والمخبري '
                '(دم، براز، لبّ) لتأكيد التشخيص.',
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
    return s.ar;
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
                            d.ar,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15.5),
                          ),
                        ),
                        if (d.emergency)
                          const Pill(text: 'طوارئ', color: Color(0xFFC62828)),
                      ],
                    ),
                    Text(
                      d.en,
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
              text: 'الأعراض المتطابقة (${result.matched.length})',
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
                text: 'أعراض ناقصة قد تؤكد التشخيص',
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
          KeyValue(k: 'العلاج في مصر', v: d.treatment, icon: Icons.medication),
          KeyValue(k: 'التوقع', v: d.prognosis, icon: Icons.favorite_outline),
          KeyValue(k: 'الوقاية', v: d.prevention, icon: Icons.shield_outlined),
          KeyValue(k: 'المرجع', v: d.source, icon: Icons.menu_book_outlined),
          if (d.species.isNotEmpty)
            KeyValue(
                k: 'الأنواع',
                v: d.species.map((s) => kSpecies[s] ?? s).join('، '),
                icon: Icons.pets),
        ],
      ),
    );
  }
}
