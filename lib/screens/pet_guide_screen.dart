import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import '../data/diseases.dart';
import '../widgets/ui.dart';
import 'checker_screen.dart';

class _Pet {
  final String key;
  final String name;
  final String img;
  final List<String> tips;

  const _Pet(this.key, this.name, this.img, this.tips);
}

const List<_Pet> _pets = [
  _Pet('dog', 'الكلب', 'assets/img/pet_dog.png', [
    'تطعيم سنوي + تدريب اجتماعي أسبوعي',
    'تفريش الأسنان يومياً وفحص الأذن',
    'ماء نظيف دائم + مشي يومي30 دقيقة',
    'لا تتركه في سيارة في الصيف أبداً',
  ]),
  _Pet('cat', 'القطط', 'assets/img/pet_cat.png', [
    'ماء متحرك ورمل نظيف يومياً',
    'تعقيم قبل أول حبل (يمنع الخراج)',
    'فحص كلوي سنوي فوق سن7',
    'لعبة يومية15 دقيقة للنشاط',
  ]),
  _Pet('rabbit', 'الأرانب', 'assets/img/pet_rabbit.png', [
    'قش حر24 ساعة + علف كريات',
    'لا أعلاف وحدها — خضار ورقية يومياً',
    'إذا أكل24 ساعة = طوارئ فوراً',
    'لقاح مايكسوما وRHD سنوياً',
  ]),
  _Pet('bird', 'طيور الزينة', 'assets/img/pet_bird.png', [
    'قفص واسع + ضوء10-12 ساعة',
    'حبة متوازنة + خضار يومية',
    'تفاعل يومي (الوحدة تسبب نتف الريش)',
    'عزل الجديد3-4 أسابيع',
  ]),
];

class PetGuideScreen extends StatelessWidget {
  const PetGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: Text(L('Companion Pets', 'الحيوانات المنزلية'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // بانر رئيسي
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/img/pets_hero.png',
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 150,
                color: kBrandColor,
                alignment: Alignment.center,
                child: const Icon(Icons.pets,
                    color: Colors.white, size: 56),
              ),
            ),
          ),
          const SizedBox(height: 8),
          AppCard(
            color: Color(0xFFFFF3E0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.tips_and_updates_outlined,
                    color: kAccent, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    L('Tap any disease to open the diagnosis screen pre-filled '
                        'with its signs — ready for the clinician.',
                        'اضغط على أي مرض ليفتح لك شاشة التشخيص بالأعراض '
                        'معبأة بعرض هذا المرض مباشرة — جاهزة للطبيب.'),
                    style: TextStyle(fontSize: 12.5, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          ..._pets.map((p) {
            final petDiseases =
                kDiseases.where((d) => d.species.contains(p.key)).toList();
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            p.img,
                            width: 72,
                            height: 72,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 72,
                              height: 72,
                              color: kBrandColor.withOpacity(0.15),
                              child: const Icon(Icons.pets,
                                  color: kBrandColor),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17),
                              ),
                              const SizedBox(height: 2),
                              Pill(
                                text: L('${petDiseases.length} common diseases',
                                    '${petDiseases.length} مرض شائع'),
                                color: kBrandColor,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: p.tips
                          .map((t) => Pill(text: t, color: kAccent))
                          .toList(),
                    ),
                    const SizedBox(height: 6),
                    ExpansionTile(
                      shape: const Border(),
                      tilePadding: EdgeInsets.zero,
                      title: Text(
                        L('Common diseases — tap to diagnose',
                            'الأمراض الشائعة — اضغط للتشخيص'),
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13.5,
                            color: kBrandDark),
                      ),
                      children: petDiseases
                          .map((d) => ListTile(
                                dense: true,
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                leading: Icon(
                                  d.emergency
                                      ? Icons.emergency
                                      : Icons.health_and_safety,
                                  size: 20,
                                  color: d.emergency
                                      ? const Color(0xFFC62828)
                                      : kBrandColor,
                                ),
                                title: Text(
                                  L(d.en, d.ar),
                                  style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600),
                                ),
                                subtitle: Text(
                                  d.treatment.length > 90
                                      ? '${d.treatment.substring(0, 90)}...'
                                      : d.treatment,
                                  style: const TextStyle(fontSize: 11.5),
                                ),
                                trailing:
                                    const Icon(Icons.chevron_left, size: 20),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => CheckerScreen(
                                      initialSpecies: p.key,
                                      initialSymptoms: d.symptoms,
                                    ),
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            );
          }),
          const DisclaimerBar(),
        ],
      ),
    );
  }
}
