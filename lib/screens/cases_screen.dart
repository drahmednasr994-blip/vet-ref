import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import '../data/cases.dart';
import '../widgets/ui.dart';

/// حالاتي — حالة سريرية جديدة كل يوم تُناقش مع طبيب مختلف
class CasesScreen extends StatelessWidget {
  const CasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final today = caseOfToday();
    final others = kDailyCases;

    return Scaffold(
      appBar: AppBar(title: Text(L('My Daily Cases', 'حالاتي'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          AppCard(
            color: const Color(0xFFFFF3E0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.forum_outlined, color: kAccent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    L(
                      'A new clinical case every day, discussed with a different '
                      'doctor — case, findings, diagnosis and discussion questions.',
                      'حالة سريرية جديدة كل يوم، نناقشها مع طبيب مختلف — '
                          'الحالة والفحص والتشخيص وأسئلة النقاش.',
                    ),
                    style: const TextStyle(fontSize: 12.5, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),

          // ===== حالة اليوم =====
          SectionTitle(
              text: L("Today's Case", 'حالة اليوم'), icon: Icons.today),
          _CaseCard(c: today, highlight: true),
          const SizedBox(height: 6),

          // ===== كل الحالات =====
          SectionTitle(
              text: L('All cases (${kDailyCases.length})',
                  'كل الحالات (${kDailyCases.length})'),
              icon: Icons.list_alt),
          ...others.map((c) => _CaseCard(c: c)),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _CaseCard extends StatelessWidget {
  final VetCase c;
  final bool highlight;
  const _CaseCard({required this.c, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        leading: CircleAvatar(
          radius: 18,
          backgroundColor: (highlight ? kAccent : const Color(0xFF00695C))
              .withOpacity(0.13),
          child: Icon(
            highlight ? Icons.star : Icons.medical_information_outlined,
            size: 20,
            color: highlight ? kAccent : const Color(0xFF00695C),
          ),
        ),
        title: Text(
          L(c.en, c.ar),
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Wrap(
            spacing: 5,
            runSpacing: 3,
            children: [
              Pill(
                  text: speciesName(c.species),
                  color: const Color(0xFF00695C)),
              Pill(text: c.role, color: const Color(0xFF6A1B9A)),
            ],
          ),
        ),
        childrenPadding:
            const EdgeInsets.only(left: 14, right: 14, bottom: 14),
        children: [
          _sec(L('Case data', 'بيانات الحالة'), c.signalment),
          _sec(L('History', 'التاريخ المرضي'), c.history),
          _sec(L('Examination & labs', 'الفحص والتحاليل'), c.findings),
          _sec(L('Diagnosis', 'التشخيص'), c.diagnosis),
          _sec(L('Treatment', 'العلاج'), c.treatment),
          _sec(L('Discussion points', 'نقاط النقاش'), c.questions),
        ],
      ),
    );
  }

  Widget _sec(String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  color: kAccent)),
          const SizedBox(height: 2),
          Text(body, style: const TextStyle(fontSize: 12.5, height: 1.5)),
        ],
      ),
    );
  }
}
