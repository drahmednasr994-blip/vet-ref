import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/references.dart';
import '../widgets/ui.dart';

class ReferencesScreen extends StatelessWidget {
  const ReferencesScreen({super.key});

  Future<void> _open(String url, BuildContext ctx) async {
    try {
      final uri = Uri.parse(url);
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && ctx.mounted) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(
              content: Text(L('Could not open the link', 'تعذر فتح الرابط'))),
        );
      }
    } catch (_) {
      if (ctx.mounted) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(
              content: Text(L('Could not open the link', 'تعذر فتح الرابط'))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(L('Veterinary References', 'المراجع البيطرية'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          AppCard(
            color: Color(0xFFE0F2F1),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.menu_book, color: kBrandColor),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    L(
                      'Leading global & Egyptian veterinary references — a summary of '
                      'what each covers and when to use it, with direct links to free ones.',
                      'أشهر المراجع البيطرية العالمية والمصرية — ملخص محتوى كل مرجع '
                      'وما يناسبه من حالة سريرية، مع روابط المراجع المجانية مباشرة.',
                    ),
                    style: TextStyle(fontSize: 13, height: 1.6),
                  ),
                ),
              ],
            ),
          ),
          ...kReferences.map((r) => AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                L(r.en, r.ar),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                L(r.ar, r.en),
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                    fontStyle: FontStyle.italic),
                              ),
                            ],
                          ),
                        ),
                        Pill(
                          text: r.free
                              ? L('Free', 'مجاني')
                              : L('Printed book', 'مرجع مطبوع'),
                          color: r.free ? const Color(0xFF2E7D32) : kAccent,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(r.desc,
                        style: const TextStyle(fontSize: 13, height: 1.6)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 5,
                      runSpacing: 5,
                      children: r.topics
                          .map((t) => Pill(text: t, color: kBrandColor))
                          .toList(),
                    ),
                    if (r.url != null) ...[
                      const SizedBox(height: 10),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FilledButton.icon(
                          onPressed: () => _open(r.url!, context),
                          icon: const Icon(Icons.open_in_new, size: 18),
                          label: Text(r.free
                              ? L('Open reference now', 'افتح المرجع الآن')
                              : L('Search online', 'ابحث عنه على الإنترنت')),
                          style: FilledButton.styleFrom(
                            backgroundColor: kBrandColor,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              )),
          const SizedBox(height: 8),
          DisclaimerBar(
            text: L(
                'Printed references are sold by college bookstores or online shops. '
                'Free-reference links open directly from your phone.',
                'المراجع المطبوعة تُشترى من مكتبات الكليات أو المتاجر الإلكترونية. '
                'روابط المراجع المجانية تعمل مباشرة من هاتفك.'),
          ),
        ],
      ),
    );
  }
}
