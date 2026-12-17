import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import '../widgets/ui.dart';

/// قيمة مرجعية لتحليل واحد: الاسم + نطاق الكلب + نطاق القط
class LabValue {
  final String ar;
  final String en;
  final String dog;
  final String cat;
  const LabValue(this.ar, this.en, this.dog, this.cat);
}

/// مجموعة تحاليل (لوحة) تُعرض كجدول
class LabPanel {
  final String ar;
  final String en;
  final IconData icon;
  final List<LabValue> tests;
  const LabPanel(this.ar, this.en, this.icon, this.tests);
}

/// تحاليل القطط والكلاب بقيمها الطبيعية — نطاقات مرجعية تقريبية
/// (تختلف قليلاً حسب المختبر والمنهج والعمر — قارن دائماً بمختبرك)
const List<LabPanel> kLabPanels = [
  LabPanel('صورة دم كاملة (CBC)', 'Complete Blood Count (CBC)',
      Icons.bloodtype_outlined, [
    LabValue('كريات بيضاء WBC ×10⁹/ل', 'WBC ×10⁹/L', '6 – 17', '5.5 – 19.5'),
    LabValue('كريات حمراء RBC ×10¹²/ل', 'RBC ×10¹²/L', '5.5 – 8.5', '5.0 – 10.0'),
    LabValue('الهيموغلوبين Hb ج/ديسيل', 'Hb g/dL', '12 – 18', '8 – 15'),
    LabValue('الهيماتوكريت HCT %', 'HCT %', '37 – 55', '30 – 45'),
    LabValue('حجم الكرية المتوسط MCV فمتلتر', 'MCV fL', '40 – 60', '39 – 55'),
    LabValue('محتوى الهيموغلوبين المتوسط MCH بيجم', 'MCH pg', '13 – 21', '13 – 20'),
    LabValue('تركيز الهيموغلوبين MCHC ج/ديسيل', 'MCHC g/dL', '30 – 36', '30 – 36'),
    LabValue('الصفائح الدموية PLT ×10⁹/ل', 'Platelets ×10⁹/L', '175 – 500', '300 – 800'),
    LabValue('العدلات Neu ×10⁹/ل', 'Neutrophils ×10⁹/L', '3 – 11.5', '2.5 – 12.5'),
    LabValue('اللمفاويات Lym ×10⁹/ل', 'Lymphocytes ×10⁹/L', '1 – 4.8', '1.5 – 7'),
    LabValue('المونوسايتات Mono ×10⁹/ل', 'Monocytes ×10⁹/L', '0.15 – 1.35', '0 – 0.85'),
    LabValue('الحمضات Eos ×10⁹/ل', 'Eosinophils ×10⁹/L', '0.1 – 1.5', '0 – 1.5'),
    LabValue('القعدات Baso ×10⁹/ل', 'Basophils ×10⁹/L', '0 – 0.5', '0 – 0.1'),
  ]),
  LabPanel('كيمياء المصل', 'Serum Chemistry', Icons.science_outlined, [
    LabValue('الجلوكوز مجم/ديسيل', 'Glucose mg/dL', '70 – 150', '70 – 150'),
    LabValue('اليوريا BUN مجم/ديسيل', 'BUN mg/dL', '7 – 27', '7 – 27'),
    LabValue('الكرياتينين مجم/ديسيل', 'Creatinine mg/dL', '0.5 – 1.8', '0.6 – 2.4'),
    LabValue('خميرة الكبد ALT وحدة/ل', 'ALT U/L', '10 – 125', '1 – 130'),
    LabValue('خميرة الدم AST وحدة/ل', 'AST U/L', '15 – 60', '15 – 60'),
    LabValue('الفسفاتاز القاعدي ALP وحدة/ل', 'ALP U/L', '20 – 155', '14 – 111'),
    LabValue('البروتين الكلي ج/ديسيل', 'Total protein g/dL', '5.2 – 8.2', '5.6 – 7.8'),
    LabValue('الألبومين ج/ديسيل', 'Albumin g/dL', '2.5 – 4.5', '2.3 – 3.9'),
    LabValue('الغلوبولين ج/ديسيل', 'Globulin g/dL', '2.0 – 3.5', '2.0 – 4.5'),
    LabValue('الكالسيوم مجم/ديسيل', 'Calcium mg/dL', '8.6 – 11.8', '8.1 – 10.7'),
    LabValue('الفوسفور مجم/ديسيل', 'Phosphorus mg/dL', '2.5 – 6.8', '1.4 – 2.7'),
    LabValue('الصوديوم مللي/لتر', 'Sodium mEq/L', '141 – 155', '146 – 154'),
    LabValue('البوتاسيوم مللي/لتر', 'Potassium mEq/L', '3.5 – 5.8', '3.4 – 5.4'),
    LabValue('الكلورايد مللي/لتر', 'Chloride mEq/L', '104 – 116', '106 – 114'),
    LabValue('الكوليسترول مجم/ديسيل', 'Cholesterol mg/dL', '150 – 280', '100 – 290'),
    LabValue('الدهون الثلاثية مجم/ديسيل', 'Triglycerides mg/dL', '20 – 150', '10 – 155'),
    LabValue('البيليروبين الكلي مجم/ديسيل', 'Total bilirubin mg/dL', '0.1 – 0.5', '0.1 – 0.6'),
    LabValue('هرمون T4 (للكبار) مجم/ديسيل', 'Total T4 (adult) µg/dL', '—', '1.0 – 4.0'),
  ]),
  LabPanel('تحليل البول', 'Urinalysis', Icons.water_drop_outlined, [
    LabValue('كثافة البول USG', 'Urine SG', '1.015 – 1.045', '1.035 – 1.060'),
    LabValue('الحموضة pH', 'pH', '5.5 – 7.5', '5.5 – 7.5'),
    LabValue('البروتين', 'Protein', 'سالب / تتبع', 'سالب / تتبع'),
    LabValue('الجلوكوز', 'Glucose', 'سالب', 'سالب'),
    LabValue('البيليروبين', 'Bilirubin', 'سالب', 'سالب'),
    LabValue('كريات حمراء بالترسب / حقل عالي', 'RBC per HPF', '0 – 5', '0 – 5'),
    LabValue('كريات بيضاء بالترسب / حقل عالي', 'WBC per HPF', '0 – 5', '0 – 5'),
    LabValue('الترسبات البلورية', 'Crystals', 'أحياناً طبيعية', 'أحياناً طبيعية'),
  ]),
];

/// شاشة تحاليل الكلاب والقطط بالقيم الطبيعية
class LabScreen extends StatelessWidget {
  const LabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: Text(L('Lab Tests — Dogs & Cats', 'تحاليل الكلاب والقطط'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          AppCard(
            color: const Color(0xFFFFF3E0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline, color: kAccent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    L(
                      'Normal reference ranges for the most common dog and cat '
                      'laboratory tests. Ranges are approximate and may vary by '
                      'laboratory, method and age — always compare with your '
                      'laboratory\'s own reference interval.',
                      'القيم الطبيعية لأكثر تحاليل الكلاب والقطط استخداماً. '
                          'النطاقات تقريبية وتختلف حسب المختبر والمنهج والعمر — '
                          'قارن دائماً بنطاقات مختبرك المرجعية.',
                    ),
                    style: const TextStyle(fontSize: 12.5, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          ...kLabPanels.map((p) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionTitle(text: L(p.en, p.ar), icon: p.icon),
                  _LabTable(panel: p),
                  const SizedBox(height: 6),
                ],
              )),
          const DisclaimerBar(
              text:
                  'قيم مرجعية للتعليم فقط — لا تشخّص أو تعالج من غير طبيب بيطري ومعايرة مختبرك.'),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _LabTable extends StatelessWidget {
  final LabPanel panel;
  const _LabTable({required this.panel});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Column(
        children: [
          // رأس الجدول
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF00695C),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: _head(L('Test', 'الفحص')),
                ),
                Expanded(flex: 3, child: _head(L('Dog', 'كلب'))),
                Expanded(flex: 3, child: _head(L('Cat', 'قطة'))),
              ],
            ),
          ),
          ...panel.tests.asMap().entries.map((e) {
            final i = e.key;
            final t = e.value;
            final bg = i.isEven
                ? Colors.transparent
                : const Color(0xFFF4F6F8);
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: Text(
                      L(t.en, t.ar),
                      style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          height: 1.3),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      t.dog,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 12.5, height: 1.3, color: Color(0xFF00695C)),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      t.cat,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 12.5, height: 1.3, color: Color(0xFF6A1B9A)),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _head(String text) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: const TextStyle(
          color: Colors.white,
          fontSize: 12.5,
          fontWeight: FontWeight.bold),
    );
  }
}
