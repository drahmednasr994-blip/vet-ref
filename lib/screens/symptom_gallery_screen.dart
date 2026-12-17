import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import '../data/symptom_images.dart';
import '../widgets/ui.dart';
import 'checker_screen.dart';

/// معرض الصور الاسترشادية للأعراض — تعرف على العرض بالصورة ثم اختره للتشخيص
class SymptomGalleryScreen extends StatelessWidget {
  const SymptomGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cats = symptomImagesByCategory();
    return Scaffold(
      appBar: AppBar(
          title: Text(L('Visual Symptom Guide', 'صور الأعراض الاسترشادية'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          AppCard(
            color: const Color(0xFFFFF3E0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.photo_camera_back_outlined,
                    color: kAccent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    L('${kSymptomImages.length} reference images — tap to enlarge, '
                        'then "Use in diagnosis" to pre-fill the checker.',
                        '${kSymptomImages.length} صورة استرشادية — اضغط أي صورة لتكبيرها، '
                        'ثم "اختر في التشخيص" لملء شاشة الأعراض تلقائياً.'),
                    style: const TextStyle(fontSize: 12.5, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          ...cats.entries.map((c) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionTitle(
                      text: galleryCatLabel(c.key),
                      icon: Icons.category_outlined),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.82,
                    ),
                    itemCount: c.value.length,
                    itemBuilder: (context, i) {
                      final s = c.value[i];
                      return _SymptomImageCard(item: s);
                    },
                  ),
                  const SizedBox(height: 6),
                ],
              )),
          const DisclaimerBar(),
        ],
      ),
    );
  }
}

class _SymptomImageCard extends StatelessWidget {
  final SymptomImage item;

  const _SymptomImageCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showFull(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.asset(
                item.file,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: kBrandColor.withOpacity(0.12),
                  child: const Icon(Icons.image_outlined,
                      color: kBrandColor, size: 40),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    symptomLabelById(item.symptomId, item.title),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13.5),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.note,
                    style: TextStyle(
                        fontSize: 10.5,
                        color: Colors.grey.shade600,
                        height: 1.4),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFull(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                item.file,
                height: 280,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const SizedBox(
                  height: 280,
                  child: Icon(Icons.image, size: 64, color: kBrandColor),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              symptomLabelById(item.symptomId, item.title),
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 6),
            Text(
              item.note,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, height: 1.6, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: kBrandColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        CheckerScreen(initialSymptoms: [item.symptomId]),
                  ),
                );
              },
              icon: const Icon(Icons.checklist),
              label: Text(L('Use in diagnosis', 'اختر في التشخيص')),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
