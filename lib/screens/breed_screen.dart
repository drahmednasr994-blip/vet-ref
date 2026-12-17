import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../l10n/lang.dart';
import '../data/breeds.dart';
import '../widgets/ui.dart';

/// تعريف سلة الكلب/القطة من الصورة — صوّر الحيوان وقارنه بالسلال
class BreedScreen extends StatefulWidget {
  const BreedScreen({super.key});

  @override
  State<BreedScreen> createState() => _BreedScreenState();
}

class _BreedScreenState extends State<BreedScreen> {
  final ImagePicker _picker = ImagePicker();
  Uint8List? _photo;

  String _species = 'dog';
  String? _size;
  String? _coat;
  String? _ears;
  final Set<String> _colors = {};

  static const _sizeLabels = {
    'small': ('Small', 'صغير'),
    'medium': ('Medium', 'متوسط'),
    'large': ('Large', 'كبير'),
  };
  static const _coatLabels = {
    'short': ('Short', 'قصير'),
    'medium': ('Medium', 'متوسط'),
    'long': ('Long', 'طويل'),
    'hairless': ('Hairless', 'بلا شعر'),
  };
  static const _earsLabels = {
    'erect': ('Erect', 'قائم'),
    'floppy': ('Floppy', 'متدلي'),
    'small': ('Small', 'صغير'),
  };
  static const _colorLabels = {
    'black': ('Black', 'أسود'),
    'white': ('White', 'أبيض'),
    'brown': ('Brown', 'بني'),
    'golden': ('Golden', 'ذهبي'),
    'gray': ('Gray', 'رمادي'),
    'cream': ('Cream', 'كريمي'),
    'fawn': ('Fawn', 'بني فاتح'),
    'brindle': ('Brindle', 'مخطط'),
    'spotted': ('Spotted', 'منقط'),
    'orange': ('Orange', 'برتقالي'),
  };

  Future<void> _pick(ImageSource src) async {
    try {
      final f = await _picker.pickImage(
          source: src, maxWidth: 1400, imageQuality: 85);
      if (f != null) {
        final bytes = await f.readAsBytes();
        setState(() => _photo = bytes);
      }
    } catch (_) {}
  }

  double _maxScore() {
    var m = 0;
    if (_size != null) m += 3;
    if (_coat != null) m += 2;
    if (_ears != null) m += 1;
    if (_colors.isNotEmpty) m += 2;
    return m.toDouble();
  }

  int _score(Breed b) {
    var s = 0;
    if (_size != null && b.size == _size) s += 3;
    if (_coat != null && b.coat == _coat) s += 2;
    if (_ears != null && b.ears == _ears) s += 1;
    if (_colors.isNotEmpty) {
      final hit = b.colors.where(_colors.contains).length;
      s += hit >= 2 ? 2 : hit;
    }
    return s;
  }

  List<Breed> get _results {
    final list = kBreeds.where((b) => b.species == _species).toList();
    final max = _maxScore();
    if (max == 0) {
      list.sort((a, b) => a.ar.compareTo(b.ar));
      return list;
    }
    list.sort((a, b) => _score(b).compareTo(_score(a)));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    final max = _maxScore();

    return Scaffold(
      appBar: AppBar(title: Text(L('Breed Identifier', 'إعرف السلالة'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // ===== الصورة =====
          AppCard(
            color: const Color(0xFFFFF3E0),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(Icons.photo_camera_back_outlined,
                        color: kAccent, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        L(
                          'Photograph your pet, then match it with the breeds below '
                          '(app works fully offline).',
                          'صوّر حيوانك الأليف ثم قارنه بالسلال بالأسفل — التطبيق يعمل أوفلاين بالكامل.',
                        ),
                        style: const TextStyle(fontSize: 12.5, height: 1.5),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (_photo != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(
                      _photo!,
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _pick(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt, size: 18),
                      label: Text(L('Camera', 'كاميرا')),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: () => _pick(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library, size: 18),
                      label: Text(L('Gallery', 'المعرض')),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),

          // ===== النوع =====
          SectionTitle(text: L('Species', 'النوع'), icon: Icons.pets),
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: Center(child: Text(L('Dog', 'كلب'))),
                  selected: _species == 'dog',
                  selectedColor: const Color(0xFF00695C),
                  labelStyle: TextStyle(
                      color:
                          _species == 'dog' ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.bold),
                  onSelected: (_) => setState(() {
                    _species = 'dog';
                    _size = _coat = _ears = null;
                    _colors.clear();
                  }),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: Center(child: Text(L('Cat', 'قطة'))),
                  selected: _species == 'cat',
                  selectedColor: const Color(0xFF00695C),
                  labelStyle: TextStyle(
                      color:
                          _species == 'cat' ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.bold),
                  onSelected: (_) => setState(() {
                    _species = 'cat';
                    _size = _coat = _ears = null;
                    _colors.clear();
                  }),
                ),
              ),
            ],
          ),

          // ===== الخصائص =====
          SectionTitle(
              text: L('Size', 'الحجم'), icon: Icons.straighten_outlined),
          Wrap(
            spacing: 6,
            children: _sizeLabels.entries
                .map((e) => _attrChip(e.key, e.value, _size == e.key,
                    () => setState(() => _size = _size == e.key ? null : e.key)))
                .toList(),
          ),
          SectionTitle(
              text: L('Coat', 'الشعر'), icon: Icons.brush_outlined),
          Wrap(
            spacing: 6,
            children: _coatLabels.entries
                .map((e) => _attrChip(e.key, e.value, _coat == e.key,
                    () => setState(() => _coat = _coat == e.key ? null : e.key)))
                .toList(),
          ),
          SectionTitle(
              text: L('Ears', 'الأذن'), icon: Icons.hearing_outlined),
          Wrap(
            spacing: 6,
            children: _earsLabels.entries
                .map((e) => _attrChip(e.key, e.value, _ears == e.key,
                    () => setState(() => _ears = _ears == e.key ? null : e.key)))
                .toList(),
          ),
          SectionTitle(
              text: L('Colors (pick all that apply)', 'الألوان (اختر ما ينطبق)'),
              icon: Icons.palette_outlined),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: _colorLabels.entries
                .map((e) => _attrChip(e.key, e.value, _colors.contains(e.key),
                    () => setState(() =>
                        _colors.contains(e.key) ? _colors.remove(e.key) : _colors.add(e.key))))
                .toList(),
          ),

          // ===== النتائج =====
          SectionTitle(
            text: max > 0
                ? L('Best matches', 'أقرب السلال')
                : L('All breeds (pick traits above to narrow down)',
                    'كل السلال (اختر الخصائص بالأعلى للتحديد)'),
            icon: Icons.star_outline,
          ),
          ...results.map((b) => _BreedTile(
                breed: b,
                percent: max > 0 ? (_score(b) / max * 100).round() : null,
              )),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _attrChip(
      String key, (String, String) label, bool sel, VoidCallback onTap) {
    return FilterChip(
      label: Text(L(label.$1, label.$2)),
      selected: sel,
      selectedColor: const Color(0xFF00695C),
      labelStyle: TextStyle(
          color: sel ? Colors.white : Colors.black87,
          fontSize: 12.5,
          fontWeight: FontWeight.bold),
      checkmarkColor: Colors.white,
      onSelected: (_) => onTap(),
    );
  }
}

class _BreedTile extends StatelessWidget {
  final Breed breed;
  final int? percent;
  const _BreedTile({required this.breed, this.percent});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: InkWell(
        onTap: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (_) => DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.75,
            minChildSize: 0.4,
            builder: (_, ctrl) => ListView(
              controller: ctrl,
              padding: const EdgeInsets.all(16),
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  L(breed.en, breed.ar),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Center(
                  child: Pill(
                    text: breed.species == 'dog'
                        ? L('Dog', 'كلب')
                        : L('Cat', 'قطة'),
                    color: const Color(0xFF00695C),
                  ),
                ),
                const SizedBox(height: 14),
                _row(L('Origin', 'النشأة'), breed.origin),
                _row(L('Weight', 'الوزن'), breed.weight),
                _row(L('Lifespan', 'العمر المتوقع'), breed.life),
                _row(L('Temperament', 'الطباع'), breed.temperament),
                _row(L('Health', 'الصحة'), breed.health),
                _row(L('Care', 'الرعاية'), breed.care),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(L(breed.en, breed.ar),
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14.5)),
                  const SizedBox(height: 3),
                  Text(
                    '${breed.origin} • ${breed.weight} • ${breed.life}',
                    style:
                        TextStyle(fontSize: 11.5, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            if (percent != null) ...[
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: (percent! >= 70
                          ? const Color(0xFF2E7D32)
                          : percent! >= 40
                              ? kAccent
                              : Colors.grey)
                      .withOpacity(0.13),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: percent! >= 70
                          ? const Color(0xFF2E7D32)
                          : percent! >= 40
                              ? kAccent
                              : Colors.grey),
                ),
                child: Text(
                  '$percent%',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: percent! >= 70
                          ? const Color(0xFF2E7D32)
                          : percent! >= 40
                              ? kAccent
                              : Colors.grey),
                ),
              ),
            ],
            const Icon(Icons.chevron_left, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _row(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(k,
              style: const TextStyle(
                  fontSize: 11.5, fontWeight: FontWeight.bold, color: kAccent)),
          const SizedBox(height: 2),
          Text(v, style: const TextStyle(fontSize: 13, height: 1.5)),
        ],
      ),
    );
  }
}
