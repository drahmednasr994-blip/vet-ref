import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import '../data/drugs.dart';
import '../widgets/ui.dart';

class DrugsScreen extends StatefulWidget {
  const DrugsScreen({super.key});

  @override
  State<DrugsScreen> createState() => _DrugsScreenState();
}

class _DrugsScreenState extends State<DrugsScreen> {
  String _query = '';
  String _group = '';

  @override
  Widget build(BuildContext context) {
    final groups = drugGroups();
    final list = searchDrugs(_query)
        .where((d) => _group.isEmpty || d.group == _group)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(L('Veterinary Drug Database', 'قاعدة الأدوية البيطرية')),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            color: kBrandColor,
            child: Column(
              children: [
                TextField(
                  onChanged: (v) => setState(() => _query = v),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: L('Search by Arabic, English or brand name...',
                        'ابحث بالاسم العربي أو الإنجليزي أو التجاري...'),
                    hintStyle: const TextStyle(color: Colors.white70),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.15),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: ChoiceChip(
                          label: Text(L('All', 'الكل'),
                              style: const TextStyle(fontSize: 12)),
                          selected: _group.isEmpty,
                          selectedColor: Colors.white,
                          onSelected: (_) => setState(() => _group = ''),
                        ),
                      ),
                      ...groups
                          .map((g) => Padding(
                                padding: const EdgeInsets.only(left: 6),
                                child: ChoiceChip(
                                  label: Text(drugGroupLabel(g),
                                      style: const TextStyle(fontSize: 12)),
                                  selected: _group == g,
                                  selectedColor: Colors.white,
                                  onSelected: (_) =>
                                      setState(() => _group = g),
                                ),
                              )),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? EmptyHint(
                    icon: Icons.search_off,
                    text: L(
                        'No matches — try another name like Baytril, Ivomec, Amoxi...',
                        'لا توجد نتائج مطابقة — جرّب اسم آخر مثل: بايتريل، إيفوميك، أموكسي...'))
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 6, bottom: 20),
                    itemCount: list.length,
                    itemBuilder: (context, i) => _DrugTile(drug: list[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _DrugTile extends StatelessWidget {
  final Drug drug;

  const _DrugTile({required this.drug});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        shape: const Border(),
        title: Row(
          children: [
            Expanded(
              child: Text(
                L(drug.en, drug.ar),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ),
            Pill(text: drugGroupLabel(drug.group), color: kBrandColor),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            L('${drug.brand} — ${drug.ar}', '${drug.en} — ${drug.brand}'),
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          SectionTitle(
              text: L('Doses by species', 'الجرعات حسب نوع الحيوان'),
              icon: Icons.pets),
          ...drug.doses.entries.map((e) {
            final spName = speciesName(e.key);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    spName,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: kBrandDark),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.science, size: 14, color: kAccent),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${e.value.text} — ${e.value.route}',
                          style: const TextStyle(fontSize: 13, height: 1.4),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 6),
          KeyValue(
              k: L('Classification', 'التصنيف'),
              v: drug.cat,
              icon: Icons.category_outlined),
          KeyValue(
              k: L('Withdrawal periods', 'فترات السحب'),
              v: drug.withdrawal,
              icon: Icons.schedule),
          KeyValue(
              k: L('Notes', 'ملاحظات'),
              v: drug.notes,
              icon: Icons.tips_and_updates_outlined),
        ],
      ),
    );
  }
}
