import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/lang.dart';
import '../data/diseases.dart';
import '../widgets/ui.dart';

/// إرسال كشف المرض على واتساب مع المرجع وتاريخ المراجعة
Future<void> _sendDiseaseWhatsApp(BuildContext context, Disease d) async {
  final b = StringBuffer()
    ..writeln(L(d.en, d.ar))
    ..writeln(
        '${L('Species: ', 'الأنواع: ')}${d.species.map(speciesName).join('، ')}')
    ..writeln('————————')
    ..writeln('${L('Treatment: ', 'العلاج: ')}${d.treatment}')
    ..writeln('${L('Prognosis: ', 'التوقع: ')}${d.prognosis}')
    ..writeln('————————')
    ..writeln('${L('Source: ', 'المرجع: ')}${d.source}')
    ..writeln('${L('Last review: ', 'آخر مراجعة: ')}${d.reviewed}')
    ..writeln(L('Via the Vet app', 'عبر تطبيق Vet'));
  var text = b.toString();
  if (text.length > 1600) text = '${text.substring(0, 1600)}…';
  final uri = Uri.parse(
      'https://wa.me/201114366426?text=${Uri.encodeComponent(text)}');
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {}
}

/// مرجع الأمراض القابل للبحث — كل أمراض الكلاب والقطط في مكان واحد
class DiseasesScreen extends StatefulWidget {
  const DiseasesScreen({super.key});

  @override
  State<DiseasesScreen> createState() => _DiseasesScreenState();
}

class _DiseasesScreenState extends State<DiseasesScreen> {
  String _q = '';
  String _species = 'all'; // all | dog | cat | other

  List<Disease> get _filtered {
    final q = _q.trim().toLowerCase();
    return kDiseases.where((d) {
      // فلتر النوع
      if (_species == 'dog' && !d.species.contains('dog')) return false;
      if (_species == 'cat' && !d.species.contains('cat')) return false;
      if (_species == 'other' &&
          (d.species.contains('dog') || d.species.contains('cat'))) {
        return false;
      }
      if (q.isEmpty) return true;
      return d.ar.contains(q) ||
          d.en.toLowerCase().contains(q) ||
          d.treatment.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = _filtered;
    return Scaffold(
      appBar: AppBar(
          title: Text(L('Diseases — Dogs & Cats', 'أمراض الكلاب والقطط'))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: L('Search disease or treatment...',
                    'ابحث عن مرض أو علاج...'),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none),
              ),
              onChanged: (v) => setState(() => _q = v),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                _chip('all', L('All', 'الكل')),
                const SizedBox(width: 6),
                _chip('dog', L('Dogs', 'الكلاب')),
                const SizedBox(width: 6),
                _chip('cat', L('Cats', 'القطط')),
                const SizedBox(width: 6),
                _chip('other', L('Other species', 'أنواع أخرى')),
                const SizedBox(width: 10),
                Text(L('${list.length} diseases', '${list.length} مرض'),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: kAccent)),
              ],
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? EmptyHint(
                    text: L('No matching disease', 'لا يوجد مرض مطابق'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                    itemCount: list.length,
                    itemBuilder: (context, i) => _DiseaseCard(d: list[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String value, String label) {
    final sel = _species == value;
    return ChoiceChip(
      label: Text(label),
      selected: sel,
      selectedColor: const Color(0xFF00695C),
      labelStyle: TextStyle(
          color: sel ? Colors.white : Colors.black87,
          fontSize: 12.5,
          fontWeight: FontWeight.bold),
      onSelected: (_) => setState(() => _species = value),
    );
  }
}

class _DiseaseCard extends StatelessWidget {
  final Disease d;
  const _DiseaseCard({required this.d});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(0),
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        leading: CircleAvatar(
          radius: 18,
          backgroundColor: d.emergency
              ? const Color(0xFFC62828).withOpacity(0.12)
              : const Color(0xFF00695C).withOpacity(0.12),
          child: Icon(
            d.emergency ? Icons.emergency : Icons.healing_outlined,
            size: 20,
            color: d.emergency ? const Color(0xFFC62828) : const Color(0xFF00695C),
          ),
        ),
        title: Text(
          L(d.en, d.ar),
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Wrap(
            spacing: 5,
            runSpacing: 3,
            children: [
              ...d.species.map((s) => Pill(
                    text: speciesName(s),
                    color: const Color(0xFF00695C),
                  )),
              if (d.emergency)
                Pill(
                  text: L('Emergency', 'طوارئ'),
                  color: const Color(0xFFC62828),
                ),
            ],
          ),
        ),
        childrenPadding:
            const EdgeInsets.only(left: 14, right: 14, bottom: 12),
        children: [
          _sec(L('Treatment', 'العلاج'), d.treatment),
          _sec(L('Prognosis', 'التوقع'), d.prognosis),
          _sec(L('Prevention', 'الوقاية'), d.prevention),
          if (d.symptoms.isNotEmpty)
            _sec(L('Related signs', 'الأعراض المرتبطة'),
                d.symptoms.map((s) => symptomLabelById(s, s)).join('، ')),
          _sec(L('Source', 'المرجع'), d.source),
          _sec(L('Last review', 'آخر مراجعة'), d.reviewed),
          const SizedBox(height: 4),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: () => _sendDiseaseWhatsApp(context, d),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFE8F5E9),
                foregroundColor: const Color(0xFF1B5E20),
                padding: const EdgeInsets.symmetric(vertical: 11),
              ),
              icon: const Icon(Icons.chat, size: 18),
              label: Text(
                L('Send case sheet on WhatsApp', 'إرسال الكشف على واتساب'),
                style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sec(String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  color: kAccent)),
          const SizedBox(height: 2),
          Text(body, style: const TextStyle(fontSize: 12.5, height: 1.45)),
        ],
      ),
    );
  }
}
