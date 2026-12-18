import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import '../data/drugs.dart'; // kSpecies
import '../data/breeds.dart'; // kBreeds (السلالة)
import '../engine/best_drug_engine.dart';
import '../widgets/ui.dart';
import 'drug_admin_screen.dart';

/// أفضل دواء — إدخال الحالة بأي صيغة + شروط المريض → أفضل3–5 أدوية مرتبة
class BestDrugScreen extends StatefulWidget {
  const BestDrugScreen({super.key});

  @override
  State<BestDrugScreen> createState() => _BestDrugScreenState();
}

class _BestDrugScreenState extends State<BestDrugScreen> {
  final _case = TextEditingController();
  final _allergies = TextEditingController();
  final _meds = TextEditingController();
  final _age = TextEditingController();
  final _weight = TextEditingController();

  String _domain = 'human';
  String _species = 'dog';
  String _breed = '';
  String _ageUnit = 'y'; // y = سنوات | m = أشهر
  bool _pregnant = false;
  bool _lactating = false;
  bool _renal = false;
  bool _hepatic = false;

  List<BestDrugResult> _results = const [];
  bool _searched = false;

  List<String> get _emergency => detectEmergency(_case.text);

  void _search() {
    setState(() {
      _searched = true;
      final ageNum = double.tryParse(_age.text);
      final ageYears = ageNum == null
          ? null
          : (_ageUnit == 'm' ? ageNum / 12 : ageNum);
      _results = findBestDrugs(BestDrugQuery(
        text: _case.text,
        domain: _domain,
        species: _species,
        breed: _breed,
        ageYears: ageYears,
        weightKg: double.tryParse(_weight.text),
        pregnant: _pregnant,
        lactating: _lactating,
        renalImpaired: _renal,
        hepaticImpaired: _hepatic,
        allergies: _allergies.text,
        currentMeds: _meds.text,
      ));
    });
  }

  @override
  void dispose() {
    _case.dispose();
    _allergies.dispose();
    _meds.dispose();
    _age.dispose();
    _weight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final emergency = _emergency;
    return Scaffold(
      appBar: AppBar(
        title: Text(L('Best Drug', 'أفضل دواء')),
        actions: [
          IconButton(
            tooltip: L('Database management', 'إدارة القاعدة'),
            icon: const Icon(Icons.admin_panel_settings_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DrugAdminScreen()),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // تنبيه طبي ثابت
          AppCard(
            color: const Color(0xFFFFF3E0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.health_and_safety, color: kAccent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    L(
                      'Decision-aid only — not a substitute for a doctor. '
                      'All doses are computed from written references; unconfirmed '
                      'info is marked. For any danger sign go to the hospital now.',
                      'التطبيق مساعد قرار ومش بديل عن الطبيب. كل الجرعات من '
                          'مراجع مكتوبة، وأي معلومة غير مؤكدة معلّمة بعلامة خاصة. '
                          'أي حالة خطرة (نزيف، صعوبة تنفس، تشنجات، تسمم) توجّه فوراً للمستشفى.',
                    ),
                    style: const TextStyle(fontSize: 12.5, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // تنبيه أحمر — حالة خطرة
          if (emergency.isNotEmpty) _EmergencyBanner(words: emergency),

          // ===== نموذج الإدخال =====
          SectionTitle(
              text: L('Enter the case', 'أدخل الحالة'), icon: Icons.edit_note),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _case,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: L(
                      'Symptoms, diagnosis or description — any wording…',
                      'العرض أو التشخيص أو وصف عام — بأي صيغة…',
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 10),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                        value: 'human',
                        label: Text(L('Human', 'بشري')),
                        icon: const Icon(Icons.person, size: 18)),
                    ButtonSegment(
                        value: 'vet',
                        label: Text(L('Veterinary', 'بيطري')),
                        icon: const Icon(Icons.pets, size: 18)),
                  ],
                  selected: {_domain},
                  onSelectionChanged: (s) =>
                      setState(() => _domain = s.first),
                ),
                if (_domain == 'vet') ...[
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: _species,
                    decoration: InputDecoration(
                      labelText: L('Species', 'النوع'),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    items: [
                      for (final k in kSpecies.keys)
                        DropdownMenuItem(
                            value: k, child: Text(speciesName(k))),
                    ],
                    onChanged: (v) =>
                        setState(() => _species = v ?? 'dog'),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: _breed.isEmpty ? null : _breed,
                    decoration: InputDecoration(
                      labelText: L('Breed (optional)', 'السلالة (اختياري)'),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    items: [
                      const DropdownMenuItem(
                          value: '', child: Text('—')),
                      for (final b in kBreeds)
                        DropdownMenuItem(value: b.ar, child: Text(b.ar)),
                    ],
                    onChanged: (v) =>
                        setState(() => _breed = v ?? ''),
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _age,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: L('Age', 'السن'),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SegmentedButton<String>(
                      style: const ButtonStyle(
                        visualDensity: VisualDensity.compact,
                      ),
                      segments: [
                        ButtonSegment(
                            value: 'y', label: Text(L('Years', 'سنوات'))),
                        ButtonSegment(
                            value: 'm', label: Text(L('Months', 'أشهر'))),
                      ],
                      selected: {_ageUnit},
                      onSelectionChanged: (s) =>
                          setState(() => _ageUnit = s.first),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _weight,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: L('Weight (kg)', 'الوزن (كجم)'),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                _switch(L('Pregnant', 'حامل'), _pregnant,
                    (v) => setState(() => _pregnant = v)),
                _switch(L('Breastfeeding', 'مرضع'), _lactating,
                    (v) => setState(() => _lactating = v)),
                _switch(L('Kidney impairment', 'قصور كلى'), _renal,
                    (v) => setState(() => _renal = v)),
                _switch(L('Liver impairment', 'قصور كبدي'), _hepatic,
                    (v) => setState(() => _hepatic = v)),
                const SizedBox(height: 6),
                TextField(
                  controller: _allergies,
                  decoration: InputDecoration(
                    labelText: L('Allergies (if any)', 'الحساسية (إن وجدت)'),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _meds,
                  decoration: InputDecoration(
                    labelText:
                        L('Current medications', 'الأدوية الحالية'),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _case.text.trim().isEmpty ? null : _search,
                    style: FilledButton.styleFrom(
                      backgroundColor: kBrandColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.search),
                    label: Text(
                      L('Find the best drugs', 'ابحث عن أفضل الأدوية'),
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ===== السياق المُدخل =====
          if (_searched) ...[
            const SizedBox(height: 6),
            _ContextCard(
              domain: _domain,
              species: _domain == 'vet' ? speciesName(_species) : null,
              breed: _breed.isEmpty ? null : _breed,
              age: _age.text.trim().isEmpty
                  ? null
                  : '${_age.text.trim()} ${_ageUnit == 'm' ? L('month(s)', 'شهر') : L('year(s)', 'سنة')}',
              weight: _weight.text.trim().isEmpty
                  ? null
                  : '${_weight.text.trim()} kg',
              flags: [
                if (_pregnant) L('Pregnant', 'حامل'),
                if (_lactating) L('Breastfeeding', 'مرضع'),
                if (_renal) L('Kidney impairment', 'قصور كلى'),
                if (_hepatic) L('Liver impairment', 'قصور كبدي'),
                if (_allergies.text.trim().isNotEmpty)
                  '${L('Allergies', 'حساسية')}: ${_allergies.text.trim()}',
                if (_meds.text.trim().isNotEmpty)
                  '${L('On medications', 'أدويته')}: ${_meds.text.trim()}',
              ],
            ),
            SectionTitle(
                text: L('Ranked results (${_results.length})',
                    'النتائج المرتبة (${_results.length})'),
                icon: Icons.emoji_events_outlined),
            if (_results.isEmpty)
              EmptyHint(
                icon: Icons.search_off,
                text: L(
                  'No confident match — try clearer symptoms or a diagnosis name.',
                  'لا توجد مطابقة كافية — جرّب أعراض أوضح أو اكتب اسم التشخيص.',
                ),
              ),
            ..._results.asMap().entries.map(
                  (e) => _ResultCard(rank: e.key + 1, r: e.value),
                ),
          ],
          const SizedBox(height: 10),
          DisclaimerBar(
            text: L(
              'Advisory decision aid — does not replace clinical examination '
              'and consultation with a licensed physician or veterinarian.',
              'مساعد قرار إرشادي — لا يغني عن الفحص السريري واستشارة طبيب '
                  'بيطري/بشري معتمد.',
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _switch(String label, bool value, ValueChanged<bool> onChanged) {
    return Row(
      children: [
        Expanded(child: Text(label, style: const TextStyle(fontSize: 13.5))),
        Switch(value: value, onChanged: onChanged, activeThumbColor: kBrandColor),
      ],
    );
  }
}

class _ContextCard extends StatelessWidget {
  final String domain;
  final String? species;
  final String? breed;
  final String? age;
  final String? weight;
  final List<String> flags;
  const _ContextCard({
    required this.domain,
    this.species,
    this.breed,
    this.age,
    this.weight,
    required this.flags,
  });

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[
      Pill(
          text: domain == 'vet' ? L('Veterinary', 'بيطري') : L('Human', 'بشري'),
          color: domain == 'vet'
              ? const Color(0xFF00695C)
              : const Color(0xFF1565C0)),
      if (species != null) Pill(text: species!, color: const Color(0xFF6A1B9A)),
      if (breed != null)
        Pill(text: L('Breed: $breed', 'السلالة: $breed'),
            color: const Color(0xFF8D6E63)),
      if (age != null)
        Pill(text: L('Age: $age', 'السن: $age'), color: const Color(0xFF00838F)),
      if (weight != null)
        Pill(text: L('Weight: $weight', 'الوزن: $weight'),
            color: const Color(0xFF0277BD)),
      ...flags.map((f) => Pill(text: f, color: kAccent)),
    ];
    return AppCard(
      color: const Color(0xFFF1F8E9),
      child: Wrap(spacing: 5, runSpacing: 5, children: chips),
    );
  }
}

class _EmergencyBanner extends StatelessWidget {
  final List<String> words;
  const _EmergencyBanner({required this.words});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFC62828), width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.emergency, color: Color(0xFFC62828), size: 26),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  L('DANGER — Immediate referral required',
                      'خطر — تحويل فوري للمستشفى'),
                  style: const TextStyle(
                    color: Color(0xFFC62828),
                    fontWeight: FontWeight.bold,
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  L(
                    'Signs detected: ${words.join(', ')}. Go to the nearest '
                    'emergency unit now — do not wait for the app.',
                    'أعراض مكتشفة: ${words.join('، ')}. اذهب أقربى وحدة إسعاف '
                        'فوراً — لا تنتظر نتائج التطبيق.',
                  ),
                  style: const TextStyle(fontSize: 12.5, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final int rank;
  final BestDrugResult r;
  const _ResultCard({required this.rank, required this.r});

  @override
  Widget build(BuildContext context) {
    final color = rank == 1
        ? kAccent
        : (rank <= 3 ? kBrandColor : const Color(0xFF607D8B));
    return AppCard(
      padding: EdgeInsets.zero,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          leading: CircleAvatar(
            radius: 18,
            backgroundColor: color.withOpacity(0.15),
            child: Text('$rank',
                style: TextStyle(
                    color: color, fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          title: Text(
            L(r.nameEn, r.nameAr),
            style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Wrap(
              spacing: 5,
              runSpacing: 3,
              children: [
                Pill(
                    text: r.vetSection ? L('Veterinary', 'بيطري') : L('Human', 'بشري'),
                    color: r.vetSection
                        ? const Color(0xFF00695C)
                        : const Color(0xFF1565C0)),
                Pill(
                    text: r.rx ? L('Rx — prescription', 'وصفة') : L('OTC', 'بدون وصفة'),
                    color: r.rx ? const Color(0xFFC62828) : const Color(0xFF2E7D32)),
                if (!r.confirmed)
                  const Pill(
                      text: 'غير مؤكد', color: Color(0xFFF9A825)),
              ],
            ),
          ),
          childrenPadding:
              const EdgeInsets.only(left: 14, right: 14, bottom: 14),
          children: [
            ...r.flags.map((f) => Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: f.level == 'red'
                        ? const Color(0xFFFFEBEE)
                        : const Color(0xFFFFF8E1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: f.level == 'red'
                            ? const Color(0xFFC62828)
                            : const Color(0xFFF9A825)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        f.level == 'red'
                            ? Icons.error
                            : Icons.warning_amber,
                        size: 16,
                        color: f.level == 'red'
                            ? const Color(0xFFC62828)
                            : const Color(0xFFF57F17),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(f.text,
                              style: const TextStyle(fontSize: 12))),
                    ],
                  ),
                )),
            _line(L('Dose', 'الجرعة'), r.dose),
            _line(L('Route', 'الطريق'), r.route),
            _line(L('Frequency & duration', 'عدد المرات والمدة'), r.durationFreq),
            _line(L('Brand names in Egypt', 'الأسماء التجارية في مصر'), r.brand),
            _line(
                L('Contraindications', 'موانع الاستعمال'), r.contraindications),
            _line(L('Interactions', 'التداخلات'), r.interactions),
            _line(L('Alternative', 'البديل'), r.alternative),
            _line(L('Source & review', 'المصدر والمراجعة'), r.sourceReviewed),
          ],
        ),
      ),
    );
  }

  Widget _line(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(k,
              style: const TextStyle(
                  fontSize: 11.5, fontWeight: FontWeight.bold, color: kAccent)),
          const SizedBox(height: 2),
          Text(v, style: const TextStyle(fontSize: 12.5, height: 1.45)),
        ],
      ),
    );
  }
}
