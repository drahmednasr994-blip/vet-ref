import 'package:flutter/material.dart';
import '../widgets/ui.dart';
import '../l10n/lang.dart';
import 'dose_calc_screen.dart';
import 'checker_screen.dart';
import 'pet_guide_screen.dart';
import 'symptom_gallery_screen.dart';
import 'case_photo_screen.dart';
import 'drugs_screen.dart' deferred as drugs;
import 'best_drug_screen.dart' deferred as best;
import 'xray_screen.dart' deferred as xray;
import 'references_screen.dart' deferred as refs;
import 'videos_screen.dart' deferred as videos;
import 'books_screen.dart' deferred as books;
import 'navle_screen.dart' deferred as navle;
import 'lab_screen.dart' deferred as lab;
import 'diseases_screen.dart' deferred as diseases;
import 'breed_screen.dart' deferred as breeds;
import 'cases_screen.dart' deferred as cases;
import 'package:url_launcher/url_launcher.dart';
import '../data/daily_facts.dart';
import '../data/daily_facts_en.dart';

class _NavItem {
  final String ar;
  final String en;
  final IconData icon;
  final Color color;
  final Future<Widget> Function()? open; // بناء الشاشة (تحميل مؤجل للـWeb)
  final String? url; // لو اللينك: يفتح في المتصفح بدل شاشة
  final String? image; // صورة بدل الأيقونة (مثل رسم القلب ECG)

  _NavItem(this.ar, this.en, this.icon, this.color, this.open,
      {this.url, this.image});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<_NavItem> _items = [
    _NavItem('حاسبة الجرعات', 'Dose Calculator', Icons.science_outlined,
        Color(0xFF1565C0), () async => const DoseCalcScreen()),
    _NavItem('قاعدة الأدوية', 'Drug Database', Icons.medication_liquid_outlined,
        Color(0xFF00897B), () async {
      await drugs.loadLibrary();
      return drugs.DrugsScreen();
    }),
    _NavItem('أفضل دواء', 'Best Drug', Icons.verified_outlined,
        Color(0xFF0097A7), () async {
      await best.loadLibrary();
      return best.BestDrugScreen();
    }),
    _NavItem('تشخيص بالأعراض', 'Symptom Diagnosis', Icons.healing_outlined,
        Color(0xFFC62828), () async => const CheckerScreen()),
    _NavItem('تحليل صورة أشعة', 'X-ray Analysis', Icons.monitor_heart_outlined,
        Color(0xFF6A1B9A), () async {
      await xray.loadLibrary();
      return xray.XrayScreen();
    }),
    _NavItem('تحاليل بالنورمالات', 'Lab Tests & Normals',
        Icons.biotech_outlined, Color(0xFF00838F), () async {
      await lab.loadLibrary();
      return lab.LabScreen();
    }),
    _NavItem('صور الأعراض', 'Visual Signs', Icons.photo_library_outlined,
        Color(0xFF8E24AA), () async => const SymptomGalleryScreen()),
    _NavItem('الحيوانات المنزلية', 'Pets Guide', Icons.pets_outlined,
        Color(0xFFD81B60), () async => const PetGuideScreen()),
    _NavItem('المكتبة الأوفلاين', 'Offline Library', Icons.auto_stories,
        Color(0xFF5D4037), () async {
      await books.loadLibrary();
      return books.BooksScreen();
    }),
    _NavItem('مراجعة النافلي', 'NAVLE Review', Icons.school,
        Color(0xFF3949AB), () async {
      await navle.loadLibrary();
      return navle.NavleScreen();
    }),
    _NavItem('المراجع البيطرية', 'References', Icons.menu_book_outlined,
        Color(0xFFEF6C00), () async {
      await refs.loadLibrary();
      return refs.ReferencesScreen();
    }),
    _NavItem('فيديوهات تعليمية', 'Educational Videos', Icons.play_circle_outline,
        Color(0xFF2E7D32), () async {
      await videos.loadLibrary();
      return videos.VideosScreen();
    }),
    _NavItem('أمراض الكلاب والقطط', 'Diseases Reference', Icons.sick_outlined,
        Color(0xFFAD1457), () async {
      await diseases.loadLibrary();
      return diseases.DiseasesScreen();
    }),
    _NavItem('تشريح الأشعة', 'Imaging Anatomy', Icons.camera_alt_outlined,
        Color(0xFF455A64), null,
        url: 'https://vetmed.illinois.edu/imaging_anatomy/index.html'),
    _NavItem('تباين الأشعة', 'Contrast Radiology', Icons.contrast,
        Color(0xFF0277BD), null,
        url:
            'https://assets.vet.ohio-state.edu/sites/vet.osu.edu/sa/radiology/colstate/contrast/negative.htm'),
    _NavItem('اختبار اللوحات الوطنية', 'Board Exam Quiz', Icons.quiz_outlined,
        Color(0xFF9E9D24), null,
        url:
            'https://capcvet.org/resources/quiz/national-board-practice-questions-quiz-1/'),
    _NavItem('تخطيط القلب ECG', 'ECG Atlas', Icons.favorite_outline,
        Color(0xFFD32F2F), null,
        url:
            'https://viper.vetmed.ucdavis.edu/public/cardio_kittleson/cases/ECGs/ecgs.htm',
        image: 'assets/img/icons/ecg_heart.png'),
    _NavItem('إعرف السلالة', 'Breed ID', Icons.pets_outlined,
        Color(0xFF8D6E63), () async {
      await breeds.loadLibrary();
      return breeds.BreedScreen();
    }),
    _NavItem('تشخيص بصورة الحالة', 'Case Photo Diagnosis',
        Icons.camera_alt_outlined, Color(0xFF29B6F6),
        () async => const CasePhotoScreen()),
    _NavItem('إرسال عبر واتساب', 'WhatsApp the Doctor', Icons.chat_bubble_outline,
        Color(0xFF25D366), null,
        url:
            'https://wa.me/201114366426?text=%D8%A7%D9%84%D8%B3%D9%84%D8%A7%D9%85%20%D8%B9%D9%84%D9%8A%D9%83%D9%85%20%D8%AF.%20%D8%A3%D8%AD%D9%85%D8%AF%20%E2%80%94%20%D8%A3%D8%B1%D9%8A%D8%AF%20%D8%A7%D8%B3%D8%AA%D8%B4%D8%A7%D8%B1%D8%A9%20%D8%B9%D9%84%D8%A7%D8%AC%20%D8%B9%D8%A8%D8%B1%20%D8%AA%D8%B7%D8%A8%D9%8A%D9%82%20Vet'),
    _NavItem('نوشن', 'Notion', Icons.article_outlined, Color(0xFF111111),
        null,
        url:
            'https://app.notion.com/p/NAVLE-STUDY-2025-2026-705b87dce0884d049bfb54ba5e80c819',
        image: 'assets/img/icons/notion.png'),
    _NavItem('حالاتي', 'My Cases', Icons.forum_outlined, Color(0xFF26C6DA),
        () async {
      await cases.loadLibrary();
      return cases.CasesScreen();
    }),
  ];

  void _showAllFacts() {
    final facts = AppLang.isEn ? kDailyFactsEn : kDailyFacts;
    final today = AppLang.isEn ? factIndexOfTodayEn() : factIndexOfToday();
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
            Row(
              children: [
                const Icon(Icons.lightbulb, color: kAccent),
                const SizedBox(width: 8),
                Text(
                  L('All daily veterinary facts', 'كل الحقائق البيطرية اليومية'),
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              L('Updates automatically every day — today is #$today of ${facts.length}.',
                  'تتحدث تلقائياً كل يوم — اليوم رقم $today من ${facts.length}.'),
              style: TextStyle(fontSize: 12.5, color: Colors.grey.shade600),
            ),
            const Divider(height: 22),
            ...facts.asMap().entries.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: e.key + 1 == today
                            ? kAccent
                            : Colors.grey.shade200,
                        child: Text(
                          '${e.key + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: e.key + 1 == today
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
        title: Text(L('Vet — Comprehensive Veterinary App',
            'Vet — التطبيق البيطري الشامل')),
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
              Text(
                L(
                  'By: Dr. Ahmed Nasr Tawfiq\nSpecialist & Consultant of Internal Medicine and Surgery of Companion Animals',
                  'إعداد: د. أحمد نصر توفيق\nأخصائي و استشاري أمراض باطنة وجراحة الحيوانات المنزلية',
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.bold,
                  color: kBrandDark,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                L(
                  'An app combining the leading global veterinary references '
                  '(Merck, The 5-Minute Veterinary Consult, Plumb\'s) with a '
                  'comprehensive drug database including medicines used in Egypt.\n\n'
                  'Includes:\n'
                  '• Dose calculator by weight & species\n'
                  '• Diagnosis by signs with treatments used in Egypt\n'
                  '• Assisted X-ray image analysis\n'
                  '• Educational videos on imaging & surgery\n\n'
                  'All data is advisory — consult a licensed veterinarian.',
                  'تطبيق يجمع أهم المراجع البيطرية العالمية (مرجع ميرك، '
                  'The 5-Minute Veterinary Consult، Plumb\'s) مع قاعدة أدوية بيطرية '
                  'شاملة تشمل الأدوية المصرية المتداولة.\n\n'
                  'يتضمن:\n'
                  '• حاسبة جرعات حسب وزن ونوع الحيوان\n'
                  '• تشخيص بالأعراض مع العلاج الأنسب في مصر\n'
                  '• تحليل مساعد لصور الأشعة\n'
                  '• فيديوهات تعليمية للأشعة والسونار والعمليات\n\n'
                  'جميع البيانات إرشادية ويجب مراجعة الطبيب البيطري المعتمد.',
                ),
                style: const TextStyle(height: 1.6, fontSize: 13.5),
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
            child: Text(L('OK', 'تمام')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final factLabel = AppLang.isEn ? factIndexOfTodayEn() : factIndexOfToday();
    final factCount =
        AppLang.isEn ? kDailyFactsEn.length : kDailyFacts.length;
    final factText = AppLang.isEn ? factOfTodayEn() : factOfToday();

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
                        'assets/logo/clinic.gif',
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
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Vet',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                          Text(
                            L(
                              'Dr. Ahmed Nasr Tawfiq — Specialist & Consultant of Internal Medicine and Surgery of Companion Animals',
                              'د. أحمد نصر توفيق — أخصائي و استشاري أمراض باطنة وجراحة الحيوانات المنزلية',
                            ),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11.5,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => AppLang.toggle(),
                      icon: const Icon(Icons.translate, color: Colors.white),
                      tooltip: L('العربية', 'English'),
                    ),
                    IconButton(
                      onPressed: _showAbout,
                      icon: const Icon(Icons.info_outline, color: Colors.white),
                      tooltip: L('About', 'عن التطبيق'),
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
                                L(
                                  "Today's fact ($factLabel/$factCount) — tap to see all",
                                  'معلومة اليوم ($factLabel/$factCount) — اضغط لعرض كل الحقائق',
                                ),
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: kAccent,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                factText,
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
                      onTap: () async {
                        if (item.url != null) {
                          try {
                            await launchUrl(Uri.parse(item.url!),
                                mode: LaunchMode.externalApplication);
                          } catch (_) {}
                        } else if (item.open != null) {
                          final screen = await item.open!();
                          if (!context.mounted) return;
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => screen),
                          );
                        }
                      },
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
                              child: item.image != null
                                  ? Image.asset(item.image!,
                                      width: 34, height: 34)
                                  : Icon(item.icon,
                                      size: 34, color: item.color),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              L(item.en, item.ar),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              L(item.ar, item.en),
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
              DisclaimerBar(
                text: L(
                  'Advisory content for veterinary professionals — does not replace '
                  'clinical examination and consultation with a licensed veterinarian.',
                  'المحتوى إرشادي للأساتذة والأطباء البيطريين ولا يغني عن '
                      'التشخيص السريري واستشارة طبيب بيطري معتمد.',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
