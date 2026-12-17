import 'package:flutter/material.dart';
import '../widgets/ui.dart';
import 'drugs_screen.dart';
import 'dose_calc_screen.dart';
import 'checker_screen.dart';
import 'xray_screen.dart';
import 'references_screen.dart';
import 'videos_screen.dart';
import 'books_screen.dart';
import 'pet_guide_screen.dart';
import 'symptom_gallery_screen.dart';
import 'navle_screen.dart';
import '../data/daily_facts.dart';

class _NavItem {
  final String ar;
  final String en;
  final IconData icon;
  final Color color;
  final Widget screen;

  const _NavItem(this.ar, this.en, this.icon, this.color, this.screen);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<_NavItem> _items = const [
    _NavItem('حاسبة الجرعات', 'Dose Calculator', Icons.science_outlined,
        Color(0xFF1565C0), DoseCalcScreen()),
    _NavItem('قاعدة الأدوية', 'Drug Database', Icons.medication_liquid_outlined,
        Color(0xFF00897B), DrugsScreen()),
    _NavItem('تشخيص بالأعراض', 'Symptom Diagnosis', Icons.healing_outlined,
        Color(0xFFC62828), CheckerScreen()),
    _NavItem('تحليل صورة أشعة', 'X-ray Analysis', Icons.monitor_heart_outlined,
        Color(0xFF6A1B9A), XrayScreen()),
    _NavItem('صور الأعراض', 'Visual Signs', Icons.photo_library_outlined,
        Color(0xFF8E24AA), SymptomGalleryScreen()),
    _NavItem('الحيوانات المنزلية', 'Pets Guide', Icons.pets_outlined,
        Color(0xFFD81B60), PetGuideScreen()),
    _NavItem('المكتبة الأوفلاين', 'Offline Library', Icons.auto_stories,
        Color(0xFF5D4037), BooksScreen()),
    _NavItem('مراجعة النافلي', 'NAVLE Review', Icons.school,
        Color(0xFF3949AB), NavleScreen()),
    _NavItem('المراجع البيطرية', 'References', Icons.menu_book_outlined,
        Color(0xFFEF6C00), ReferencesScreen()),
    _NavItem('فيديوهات تعليمية', 'Educational Videos', Icons.play_circle_outline,
        Color(0xFF2E7D32), VideosScreen()),
  ];

  void _showAllFacts() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        minChildSize: 0.4,
        builder: (ctx, ctrl) => ListView(
          controller: ctrl,
          padding: const EdgeInsets.all(16),
          children: [
            const Row(
              children: [
                Icon(Icons.lightbulb, color: kAccent),
                SizedBox(width: 8),
                Text(
                  'كل الحقائق البيطرية اليومية',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'تتحدث تلقائياً كل يوم — اليوم رقم ${factIndexOfToday()} من ${kDailyFacts.length}.',
              style: TextStyle(fontSize: 12.5, color: Colors.grey.shade600),
            ),
            const Divider(height: 22),
            ...kDailyFacts.asMap().entries.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: e.key + 1 == factIndexOfToday()
                            ? kAccent
                            : Colors.grey.shade200,
                        child: Text(
                          '${e.key + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: e.key + 1 == factIndexOfToday()
                                ? Colors.white
                                : Colors.grey.shade700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          e.value,
                          style: const TextStyle(fontSize: 13, height: 1.6),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  void _showAbout() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Vet — التطبيق البيطري الشامل'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/logo/logo.png',
                  width: 200,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'إعداد: د. أحمد نصر توفيق\nأخصائي و استشاري أمراض باطنة وجراحة الحيوانات المنزلية',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.bold,
                  color: kBrandDark,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
            'تطبيق يجمع أهم المراجع البيطرية العالمية (مرجع ميرك، '
            'The 5-Minute Veterinary Consult، Plumb\'s) مع قاعدة أدوية بيطرية '
            'شاملة تشمل الأدوية المصرية المتداولة.\n\n'
            'يتضمن:\n'
            '• حاسبة جرعات حسب وزن ونوع الحيوان\n'
            '• تشخيص بالأعراض مع العلاج الأنسب في مصر\n'
            '• تحليل مساعد لصور الأشعة\n'
            '• فيديوهات تعليمية للأشعة والسونار والعمليات\n\n'
            'جميع البيانات إرشادية ويجب مراجعة الطبيب البيطري المعتمد.',
                style: TextStyle(height: 1.6, fontSize: 13.5),
              ),
              const SizedBox(height: 14),
              const Divider(color: kAccent, thickness: 0.8),
              const SizedBox(height: 8),
              const Text(
                '﴿ وَقُل رَّبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا ﴾',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.8,
                  color: kBrandDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'صدقة جارية على روح والديه — (سورة الإسراء: ٢٤)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12.5,
                  color: kAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('تمام'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF00695C), Color(0xFF004D40), Color(0xFFE0F2F1)],
            stops: [0.0, 0.22, 0.22],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // رأس الصفحة باللوجو
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/logo/icon.png',
                        width: 62,
                        height: 62,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 62,
                          height: 62,
                          color: Colors.white,
                          child: const Icon(Icons.pets,
                              color: kBrandColor, size: 36),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Vet',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                          Text(
                            'د. أحمد نصر توفيق — أخصائي و استشاري أمراض باطنة وجراحة الحيوانات المنزلية',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11.5,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _showAbout,
                      icon: const Icon(Icons.info_outline, color: Colors.white),
                      tooltip: 'عن التطبيق',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // معلومة اليوم — تتغير تلقائياً كل يوم
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: _showAllFacts,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: kAccent.withOpacity(0.5)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.lightbulb, color: kAccent, size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'معلومة اليوم (${factIndexOfToday()}/${kDailyFacts.length}) — اضغط لعرض كل الحقائق',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: kAccent,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                factOfToday(),
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  height: 1.55,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // الشبكة
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.05,
                  ),
                  itemCount: _items.length,
                  itemBuilder: (context, i) {
                    final item = _items[i];
                    return InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => item.screen),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: item.color.withOpacity(0.12),
                                shape: BoxShape.circle,
                              ),
                              child:
                                  Icon(item.icon, size: 34, color: item.color),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              item.ar,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.en,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 10.5,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const DisclaimerBar(
                text: 'المحتوى إرشادي للأساتذة والأطباء البيطريين ولا يغني عن '
                    'التشخيص السريري واستشارة طبيب بيطري معتمد.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
