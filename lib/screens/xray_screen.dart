import 'dart:typed_data';
import '../l10n/lang.dart';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../data/xray.dart';
import '../engine/xray_engine.dart';
import '../widgets/ui.dart';

class XrayScreen extends StatefulWidget {
  const XrayScreen({super.key});

  @override
  State<XrayScreen> createState() => _XrayScreenState();
}

class _XrayScreenState extends State<XrayScreen> {
  final ImagePicker _picker = ImagePicker();
  Uint8List? _imageBytes;
  String _regionId = kXrayRegions.first.id;
  final Set<String> _findings = {};
  List<XrayResult> _results = [];
  String? _pickError;

  XrayRegion get _region =>
      kXrayRegions.firstWhere((r) => r.id == _regionId);

  Future<void> _pickImage() async {
    try {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 2000,
        imageQuality: 85,
      );
      if (file != null) {
        final bytes = await file.readAsBytes();
        setState(() {
          _imageBytes = bytes;
          _pickError = null;
        });
      }
    } catch (e) {
      setState(() => _pickError = L(
          'Could not open the gallery — check photo permissions in device settings.',
          'تعذر فتح معرض الصور — تأكد من صلاحية الوصول للصور في إعدادات الجهاز.'));
    }
  }

  void _recalc() {
    _results = analyzeXray(region: _region, selectedFindingIds: _findings.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(L('X-ray Analysis', 'تحليل صورة أشعة'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // ===== الخطوة 1: الصورة =====
          SectionTitle(
              text: L('1) Upload the X-ray image', '1) ارفع صورة الأشعة'),
              icon: Icons.photo_camera),
          if (_imageBytes == null)
            InkWell(
              onTap: _pickImage,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                height: 170,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: kBrandColor.withOpacity(0.5),
                      width: 1.5,
                      style: BorderStyle.solid),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.upload_file,
                        size: 44, color: kBrandColor.withOpacity(0.7)),
                    const SizedBox(height: 8),
                    Text(L('Tap to pick an X-ray from your gallery',
                        'اضغط لاختيار صورة الأشعة من المعرض'),
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(L('or capture it with the clinic camera',
                        'أو من كاميرا الفحص مباشرة'),
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade600)),
                  ],
                ),
              ),
            )
          else
            Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.memory(
                    _imageBytes!,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.contain,
                    color: const Color(0xFF1A237E),
                    colorBlendMode: BlendMode.multiply,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton.icon(
                      onPressed: _pickImage,
                      icon: const Icon(Icons.swap_horiz),
                      label: Text(L('Change image', 'تغيير الصورة')),
                    ),
                    TextButton.icon(
                      onPressed: () => setState(() {
                        _imageBytes = null;
                        _results = [];
                        _findings.clear();
                      }),
                      icon: const Icon(Icons.delete_outline),
                      label: Text(L('Remove', 'حذف')),
                    ),
                  ],
                ),
              ],
            ),
          if (_pickError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(_pickError!,
                  style: const TextStyle(color: Color(0xFFC62828), fontSize: 12)),
            ),
          AppCard(
            color: Color(0xFFE8EAF6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, color: Color(0xFF3949AB), size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    L('After uploading, tick what you see — the app ranks the '
                        'closest clinical possibilities by match score.',
                        'بعد رفع الصورة، حدّد ما تراه فيها من مؤشرات — يعطيك التطبيق '
                        'الاحتمالات السريرية الأقرب مرتبة بنسبة المطابقة.'),
                    style: TextStyle(fontSize: 12.5, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),

          // ===== الخطوة 2: المنطقة =====
          SectionTitle(
              text: L('2) Imaging region', '2) منطقة التصوير'),
              icon: Icons.crop_free),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: kXrayRegions
                .map((r) => ChoiceChip(
                      label: Text(L(r.en, r.ar),
                          style: const TextStyle(fontSize: 12)),
                      selected: _regionId == r.id,
                      onSelected: (_) => setState(() {
                        _regionId = r.id;
                        _findings.clear();
                        _results = [];
                      }),
                    ))
                .toList(),
          ),
          AppCard(
            color: const Color(0xFFFFF8E1),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.tips_and_updates_outlined,
                    color: kAccent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    L('Positioning tip: ${_region.tip}', 'نصيحة التصوير: ${_region.tip}'),
                    style: const TextStyle(fontSize: 12.5, height: 1.5),
                  ),
                ),
              ],
            ),
          ),

          // ===== الخطوة 3: المؤشرات =====
          SectionTitle(
              text: L('3) What do you see?', '3) ماذا ترى في الصورة؟'),
              icon: Icons.visibility_outlined),
          ..._region.findings.map((f) => CheckboxListTile(
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(f.ar, style: const TextStyle(fontSize: 13.5)),
                subtitle: Text(
                  'أرجح: ${f.conditions.first}',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                ),
                value: _findings.contains(f.id),
                onChanged: (_) => setState(() {
                  if (_findings.contains(f.id)) {
                    _findings.remove(f.id);
                  } else {
                    _findings.add(f.id);
                  }
                  _recalc();
                }),
              )),

          // ===== النتائج =====
          if (_findings.isNotEmpty) ...[
            SectionTitle(
                text: L('4) Ranked possibilities', '4) الاحتمالات المرتبة'),
                icon: Icons.analytics_outlined),
            if (_results.isEmpty)
              EmptyHint(
                icon: Icons.search,
                text: L('Select at least one finding to see possibilities.',
                    'اختر مؤشراً واحداً على الأقل لعرض الاحتمالات.'),
              ),
            ..._results.map((r) => AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: kBrandColor.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              L('${r.hits} sign${r.hits > 1 ? 's' : ''}',
                                  '${r.hits} مؤشر${r.hits > 2 ? 'ات' : ''}'),
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: kBrandDark),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              r.condition,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 5,
                        runSpacing: 5,
                        children: r.findingsAr
                            .map((f) => Pill(text: f, color: const Color(0xFF6A1B9A)))
                            .toList(),
                      ),
                    ],
                  ),
                )),
          ],
          DisclaimerBar(
            text: L('An advisory analysis based on clinical reading signs — not a '
                'substitute for a specialist veterinary radiologist. Review with a '
                'licensed vet before any procedure, especially surgery.',
                'هذا تحليل إرشادي مبني على مؤشرات القراءة الإكلينيكية وليس '
                'بديلاً عن رادولوجي بيطري متخصص — راجع الصورة مع طبيب بيطري '
                'معتمد قبل أي إجراء، وخصوصاً في الجراحة.'),
          ),
        ],
      ),
    );
  }
}
