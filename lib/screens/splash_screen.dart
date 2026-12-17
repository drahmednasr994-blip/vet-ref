import 'package:flutter/material.dart';
import '../l10n/app_audio.dart';
import '../l10n/lang.dart';
import 'lock_screen.dart';

/// شاشة الافتتاح — صدقة جارية + تلاوة الآية عند الفتح
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Color navy = Color(0xFF12263F);
  static const Color gold = Color(0xFFF5B938);
  bool _muted = false;

  @override
  void initState() {
    super.initState();
    // تلاوة تلقائية عند فتح التطبيق — الشيخ محمد محمود الطبلاوي
    AppAudio.playVerse();
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) _goHome();
    });
  }

  void _goHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LockScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
        child: SingleChildScrollView(
          child: Column(
          children: [
            const SizedBox(height: 8),
            // لوجو العيادة بالصيغة المطلوبة
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                'assets/logo/clinic.gif',
                width: 195,
                height: 195,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.pets,
                  color: gold,
                  size: 72,
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'د. أحمد نصر توفيق',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'أخصائي و استشاري أمراض باطنة وجراحة الحيوانات المنزلية',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: gold,
                fontSize: 13,
                height: 1.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 14),
              // الآية المُسمَّعة
              const Text(
                '﴿ سُبْحَانَكَ لَا عِلْمَ لَنَا إِلَّا مَا عَلَّمْتَنَا ۖ إِنَّكَ أَنتَ الْعَلِيمُ الْحَكِيمُ ﴾',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: gold,
                  fontSize: 19,
                  height: 1.9,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'البقرة: ٣٢ — تلاوة الشيخ الطبلاوي',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: () {
                      setState(() => _muted = !_muted);
                      AppAudio.setMuted(_muted);
                    },
                    child: Icon(
                      _muted ? Icons.volume_off : Icons.volume_up,
                      color: gold,
                      size: 18,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              // الصدقة الجارية
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: gold.withOpacity(0.85), width: 1.4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.volunteer_activism,
                        color: gold, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      L('Ongoing charity on the soul of his parents',
                          'صدقة جارية على روح والديه'),
                      style: const TextStyle(
                        color: gold,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                '﴿ وَقُل رَّبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا ﴾',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  height: 1.8,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Text(
                '(سورة الإسراء: ٢٤)',
                style: TextStyle(
                  color: gold,
                  fontSize: 12,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 16),
              InkWell(
                borderRadius: BorderRadius.circular(30),
                onTap: _goHome,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 36, vertical: 12),
                  decoration: BoxDecoration(
                    color: gold,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    L('Tap to enter', 'اضغط للدخول'),
                    style: const TextStyle(
                      color: navy,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
            ),
          ),
        ),
      ),
    );
  }
}
