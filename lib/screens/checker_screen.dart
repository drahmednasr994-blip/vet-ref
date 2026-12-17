import 'package:flutter/material.dart';
import '../data/drugs.dart';
import '../data/symptoms.dart';
import '../engine/diagnosis_engine.dart';
import '../widgets/ui.dart';

class CheckerScreen extends StatefulWidget {
  const CheckerScreen({super.key});

  @override
  State<CheckerScreen> createState() => _CheckerScreenState();
}

class _CheckerScreenState extends State<CheckerScreen> {
  final Set<String> _selected = {};
  String? _species;
  List<DiagnosisResult> _results = [];

  void _recalc() {
    _results = runDiagnosis(
      selectedSymptoms: _selected.toList(),
      species: _species,
    );
  }

  void _clear() {
    setState(() {
      _selected.clear();
      _results = [];
    });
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

          // قائمة الأعراض
          SectionTitle(
              text: '3) اختر الأعراض الظاهرة (${_selected.length} مُختارة)',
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
                    style: const TextStyle(fontSize: 11, color: kBrandColor),
                  ),
                  children: g.value
                      .map((s) => CheckboxListTile(
                            dense: true,
                            controlAffinity: ListTileControlAffinity.leading,
                            title: Text(s.ar,
                                style: const TextStyle(fontSize: 13.5)),
                            value: _selected.contains(s.id),
                            onChanged: (_) => setState(() {
                              if (_selected.contains(s.id)) {
                                _selected.remove(s.id);
                              } else {
                                _selected.add(s.id);
                              }
                              _recalc();
                            }),
                          ))
                      .toList(),
                ),
              )),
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
