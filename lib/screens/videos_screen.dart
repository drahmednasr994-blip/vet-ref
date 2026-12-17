import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/videos.dart';
import '../widgets/ui.dart';

class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key});

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  String _cat = 'xray';

  Future<void> _open(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(L('Could not open YouTube',
                  'تعذر فتح يوتيوب'))),
        );
      }
    }
  }

  IconData _icon(String cat) {
    switch (cat) {
      case 'ultra':
        return Icons.wifi_tethering; // يوحي بموجات السونار
      case 'surg':
        return Icons.content_cut;
      default:
        return Icons.camera_alt_outlined;
    }
  }

  Color _color(String cat) {
    switch (cat) {
      case 'ultra':
        return const Color(0xFF00838F);
      case 'surg':
        return const Color(0xFFC62828);
      default:
        return const Color(0xFF6A1B9A);
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = kVideos.where((v) => v.cat == _cat).toList();

    return Scaffold(
      appBar: AppBar(
          title: Text(L('Educational Videos', 'فيديوهات تعليمية'))),
      body: Column(
        children: [
          Container(
            color: kBrandColor,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Column(
              children: [
                Text(
                  L('Practical tutorials: radiography, ultrasound & surgery',
                      'شروحات عملية: تصوير الأشعة، السونار، والعمليات'),
                  style: const TextStyle(color: Colors.white, fontSize: 13.5),
                ),
                const SizedBox(height: 10),
                Row(
                  children: kVideoCats.entries
                      .map((e) => Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: ChoiceChip(
                                label: Center(
                                  child: Text(
                                    L(kVideoCatEn[e.key] ?? e.value, e.value),
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: _cat == e.key
                                          ? kBrandColor
                                          : Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                selected: _cat == e.key,
                                selectedColor: Colors.white,
                                onSelected: (_) => setState(() => _cat = e.key),
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: list.length,
              itemBuilder: (context, i) {
                final v = list[i];
                return AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _color(v.cat).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(_icon(v.cat),
                            color: _color(v.cat), size: 28),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              v.ar,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14.5),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              v.desc,
                              style: TextStyle(
                                  fontSize: 12.5,
                                  height: 1.5,
                                  color: Colors.grey.shade700),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                FilledButton.tonalIcon(
                                  onPressed: () => _open(v.url),
                                  icon: const Icon(Icons.play_arrow, size: 18),
                                  label: Text(
                                      L('Watch on YouTube', 'شاهد على يوتيوب')),
                                  style: FilledButton.styleFrom(
                                    backgroundColor:
                                        _color(v.cat).withOpacity(0.15),
                                    foregroundColor: _color(v.cat),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          DisclaimerBar(
            text: L(
                'Links open curated YouTube searches per topic — pick the best '
                'video from a channel you trust, preferably veterinary education channels.',
                'الروابط تفتح نتائج بحث يوتيوب المخصصة لكل موضوع — اختر '
                'الفيديو الأنسب من القناة التي تثق بها، ويفضل القنوات التعليمية '
                'المتخصصة في الطب البيطري.'),
          ),
        ],
      ),
    );
  }
}
