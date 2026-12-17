import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import '../data/drugs.dart';
import '../widgets/ui.dart';

class DoseCalcScreen extends StatefulWidget {
  const DoseCalcScreen({super.key});

  @override
  State<DoseCalcScreen> createState() => _DoseCalcScreenState();
}

class _DoseCalcScreenState extends State<DoseCalcScreen> {
  String _species = 'cattle';
  String? _drugName;
  final _weightCtrl = TextEditingController();
  String _error = '';

  List<Drug> get _drugsForSpecies =>
      kDrugs.where((d) => d.doses.containsKey(_species)).toList();

  @override
  void initState() {
    super.initState();
    final list = _drugsForSpecies;
    if (list.isNotEmpty) _drugName = list.first.ar;
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    super.dispose();
  }

  void _recalcDrugForSpecies() {
    final list = _drugsForSpecies;
    if (!list.any((d) => d.ar == _drugName)) {
      _drugName = list.isNotEmpty ? list.first.ar : null;
    }
  }

  double? get _weight {
    final v = double.tryParse(_weightCtrl.text.replaceAll(',', '.'));
    if (v == null || v <= 0) return null;
    return v;
  }

  @override
  Widget build(BuildContext context) {
    final drug = kDrugs.firstWhere(
      (d) => d.ar == _drugName,
      orElse: () => kDrugs.first,
    );
    final dose = drug.doses[_species];

    return Scaffold(
      appBar: AppBar(
          title: Text(L('Dose Calculator', 'حاسبة الجرعات'))),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // ===== إدخال بيانات الحيوان =====
          SectionTitle(
              text: L('Enter animal details', 'أدخل بيانات الحيوان'),
              icon: Icons.edit_note),
          AppCard(
            child: Row(
              children: [
                const Icon(Icons.pets, color: kBrandColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    L('Choose species, weight & drug — dose calculates instantly',
                        'اختر النوع والوزن والدواء — تُحسب الجرعة فوراً'),
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: _species,
            decoration: InputDecoration(
              labelText: L('Species', 'نوع الحيوان'),
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.category),
            ),
            items: kSpecies.entries
                .map((e) => DropdownMenuItem(
                    value: e.key, child: Text(speciesName(e.key))))
                .toList(),
            onChanged: (v) {
              setState(() {
                _species = v ?? 'cattle';
                _recalcDrugForSpecies();
                _error = '';
              });
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _weightCtrl,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() => _error = ''),
            decoration: InputDecoration(
              labelText: L('Weight in kilograms', 'الوزن بالكيلوجرام'),
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.monitor_weight_outlined),
              suffixText: L('kg', 'كجم'),
              errorText: _error.isEmpty ? null : _error,
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _drugName,
            decoration: InputDecoration(
              labelText: L('Drug', 'الدواء'),
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.medication_liquid),
            ),
            items: _drugsForSpecies
                .map((d) => DropdownMenuItem(
                    value: d.ar, child: Text(L(d.en, d.ar))))
                .toList(),
            onChanged: (v) => setState(() => _drugName = v),
          ),
          const SizedBox(height: 16),

          // ===== النتيجة =====
          SectionTitle(
              text: L('Dose result', 'نتيجة الجرعة'),
              icon: Icons.calculate_outlined),
          if (dose == null)
            EmptyHint(
              icon: Icons.medication_liquid_outlined,
              text: L(
                  'No dose recorded for this drug & species — pick another drug or consult the vet.',
                  'لا توجد جرعة مسجلة لهذا الدواء مع هذا النوع — اختر دواءً آخر أو راجع الطبيب.'),
            )
          else
            _ResultCard(
              drug: drug,
              dose: dose,
              weight: _weight,
              speciesName: speciesName(_species),
            ),
          DisclaimerBar(
            text: L(
              'Calculations are advisory, based on common average doses. Verify the '
              'actual dose in the official leaflet or with a licensed vet, and check '
              'withdrawal time before any slaughter.',
              'الحسابات إرشادية مبنية على متوسط الجرعات المتعارف عليها. '
              'تأكد من الجرعة الفعلية في النشرة الرسمية أو مع الطبيب البيطري المعتمد، '
              'وشوف فترة السحب قبل أي ذبح.',
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final Drug drug;
  final SpeciesDose dose;
  final double? weight;
  final String speciesName;

  const _ResultCard({
    required this.drug,
    required this.dose,
    required this.weight,
    required this.speciesName,
  });

  @override
  Widget build(BuildContext context) {
    final doseText = dose.text;
    final route = dose.route;
    String total = '';
    String volume = '';

    if (dose.perHead != null) {
      final t = dose.perHead!;
      final n = t == t.roundToDouble()
          ? t.toStringAsFixed(0)
          : t.toStringAsFixed(1);
      total = L('$n (fixed dose per head — unit in the dose text)',
          '$n (جرعة ثابتة للرأس — الوحدة في نص الجرعة)');
    } else if (weight != null) {
      final w = weight!;
      if (dose.mgPerKg != null) {
        final totalMg = dose.mgPerKg! * w;
        total =
            '${totalMg.toStringAsFixed(totalMg < 10 ? 2 : 1)}${L(' mg', ' مجم')}';
        if (drug.conc != null && drug.conc! > 0) {
          final ml = totalMg / drug.conc!;
          volume =
              '${ml.toStringAsFixed(ml < 10 ? 2 : 1)}${L(' mL', ' مل')}';
        }
      } else if (dose.mlPerKg != null) {
        final totalMl = dose.mlPerKg! * w;
        total =
            '${totalMl.toStringAsFixed(totalMl < 10 ? 2 : 1)}${L(' mL', ' مل')}';
      } else if (dose.iuPerKg != null) {
        final totalIu = dose.iuPerKg! * w;
        total =
            '${totalIu.toStringAsFixed(totalIu < 10 ? 1 : 0)}${L(' IU', ' وحدة دولية')}';
      }
    }

    final needsWeight = dose.perHead == null &&
        (dose.mgPerKg != null || dose.mlPerKg != null || dose.iuPerKg != null);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${L(drug.en, drug.ar)} — $speciesName',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ],
          ),
          const Divider(),
          KeyValue(
              k: L('Dose', 'الجرعة'),
              v: doseText,
              icon: Icons.science),
          KeyValue(
              k: L('Route', 'طريقة الإعطاء'),
              v: route,
              icon: Icons.vaccines),
          if (weight != null)
            KeyValue(
                k: L('Animal weight', 'وزن الحيوان'),
                v: L('${weight} kg', '${weight} كجم'),
                icon: Icons.monitor_weight),
          if (needsWeight && weight == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 16, color: kAccent),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      L('Enter weight to calculate the total dose.',
                          'أدخل الوزن لحساب إجمالي الجرعة.'),
                      style: const TextStyle(fontSize: 13, color: kAccent),
                    ),
                  ),
                ],
              ),
            ),
          if (total.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE0F2F1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: kBrandColor.withOpacity(0.4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(L('Calculated dose:', 'الجرعة المحسوبة:'),
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    total,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: kBrandDark,
                    ),
                  ),
                  if (volume.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                        L('Volume to inject: $volume (conc. ${drug.conc} mg/mL)',
                            'الحجم المحقون: $volume (تركيز ${drug.conc} مجم/مل)'),
                        style: const TextStyle(fontSize: 13)),
                  ],
                ],
              ),
            ),
          KeyValue(
              k: L('Withdrawal periods', 'فترات السحب'),
              v: drug.withdrawal,
              icon: Icons.schedule),
          KeyValue(
              k: L('Brand name', 'الاسم التجاري'),
              v: drug.brand,
              icon: Icons.storefront),
          KeyValue(
              k: L('Notes', 'ملاحظات'),
              v: drug.notes,
              icon: Icons.tips_and_updates_outlined),
        ],
      ),
    );
  }
}
