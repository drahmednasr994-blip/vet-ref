import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:typed_data';
import '../l10n/lang.dart';
import '../widgets/ui.dart';

/// رقم الطبيب على واتساب (د. أحمد نصر توفيق)
const String kDoctorWhatsApp = '201114366426';

/// تشخيص عبر صورة الحالة — صوّر الحالة وأرسلها للطبيب عبر واتساب
class CasePhotoScreen extends StatefulWidget {
  const CasePhotoScreen({super.key});

  @override
  State<CasePhotoScreen> createState() => _CasePhotoScreenState();
}

class _CasePhotoScreenState extends State<CasePhotoScreen> {
  final ImagePicker _picker = ImagePicker();
  Uint8List? _bytes;
  XFile? _file;
  final _notes = TextEditingController();

  Future<void> _pick(ImageSource src) async {
    try {
      final f = await _picker.pickImage(
          source: src, maxWidth: 1600, imageQuality: 88);
      if (f != null) {
        final b = await f.readAsBytes();
        setState(() {
          _file = f;
          _bytes = b;
        });
      }
    } catch (_) {}
  }

  String get _message {
    final n = _notes.text.trim();
    return L('New case from the Vet app:\n', 'حالة جديدة من تطبيق Vet:\n') +
        (n.isEmpty ? '' : '$n\n') +
        L('Please review, doctor.', '\nبرجاء المراجعة يا دكتور.');
  }

  Future<void> _shareImage() async {
    if (_file == null) return;
    await Share.shareXFiles([XFile(_file!.path)], text: _message);
  }

  Future<void> _openWhatsApp() async {
    final uri = Uri.parse(
        'https://wa.me/$kDoctorWhatsApp?text=${Uri.encodeComponent(_message)}');
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(L('Case Photo Diagnosis', 'تشخيص بصورة الحالة'))),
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
                      'Take a clear photo of the case (wound, skin, eye, stool...) '
                      'add notes and send it to Dr. Ahmed via WhatsApp for a diagnosis.',
                      'صوّر الحالة بوضوح (جرح، جلد، عين، براز...) + أضف ملاحظات '
                          'وأرسلها للدكتور أحمد عبر الواتساب للتشخيص.',
                    ),
                    style: const TextStyle(fontSize: 12.5, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          if (_bytes != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.memory(_bytes!,
                  height: 230, width: double.infinity, fit: BoxFit.cover),
            )
          else
            Container(
              height: 170,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: kAccent.withOpacity(0.5)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add_a_photo_outlined,
                      size: 44, color: kAccent),
                  const SizedBox(height: 6),
                  Text(L('No photo yet', 'لا توجد صورة بعد'),
                      style: TextStyle(color: Colors.grey.shade700)),
                ],
              ),
            ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _pick(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt, size: 18),
                  label: Text(L('Camera', 'كاميرا')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pick(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library, size: 18),
                  label: Text(L('Gallery', 'المعرض')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: L(
                  'Notes: animal type, age, when it started, temperature...',
                  'ملاحظات: نوع الحيوان، العمر، بداية الحالة، الحرارة...'),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _bytes != null ? _shareImage : null,
            style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF25D366), padding: const EdgeInsets.symmetric(vertical: 14)),
            icon: const Icon(Icons.share),
            label: Text(
              L('Send photo + notes via WhatsApp',
                  'إرسال الصورة والملاحظات عبر واتساب'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _openWhatsApp,
            style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 13)),
            icon: const Icon(Icons.chat),
            label: Text(L('Open chat with the doctor', 'فتح محادثة مع الطبيب')),
          ),
          const SizedBox(height: 16),
          const DisclaimerBar(),
        ],
      ),
    );
  }
}
