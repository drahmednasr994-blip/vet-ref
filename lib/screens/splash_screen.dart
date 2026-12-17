import 'package:flutter/material.dart';
import 'lock_screen.dart';

/// شاشة الافتتاح — صدقة جارية على روح الوالدين
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Color navy = Color(0xFF12263F);
  static const Color gold = Color(0xFFF5B938);

  @override
  void initState() {
    super.initState();
    // الدخول التلقائي بعد 4 ثوانٍ (أو بالضغط)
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
          child: Column(
            children: [
              const Spacer(flex: 2),
              // لوجو العيادة
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  'assets/logo/icon.png',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.pets,
                    color: gold,
                    size: 72,
                  ),
                ),
              ),
              const SizedBox(height: 34),
              // الآية الكريمة
              const Text(
                '﴿ وَقُل رَّبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا ﴾',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  height: 1.9,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                '(سورة الإسراء: ٢٤)',
                style: TextStyle(
                  color: gold,
                  fontSize: 14,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 34),
              // الصدقة الجارية
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: gold.withOpacity(0.85), width: 1.4),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.volunteer_activism, color: gold, size: 20),
                    SizedBox(width: 10),
                    Text(
                      'صدقة جارية على روح والديه',
                      style: TextStyle(
                        color: gold,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 3),
              // الدخول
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
                  child: const Text(
                    'اضغط للدخول',
                    style: TextStyle(
                      color: navy,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'د. أحمد نصر توفيق — أخصائي و استشاري أمراض باطنة وجراحة الحيوانات المنزلية',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.55),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
