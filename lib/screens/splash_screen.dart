import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/lang.dart';
import 'lock_screen.dart';
import 'home_screen.dart';

/// شاشة الافتتاح — لوجو العيادة كبير + اسم الطبيب وتخصصه + صدقة جارية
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
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) _goHome();
    });
  }

  Future<void> _goHome() async {
    // إذا تم اختيار «افتح على الجهاز ده» سابقاً → تخطي شاشة القفل
    var goStraight = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      goStraight = prefs.getBool('device_unlocked') ?? false;
    } catch (_) {}
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => goStraight ? const HomeScreen() : const LockScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final logoSize = (size.width * 0.72).clamp(200.0, 300.0);

    return Scaffold(
      backgroundColor: navy,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF17324F), Color(0xFF12263F), Color(0xFF0B1A2B)],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 22),
              child: Column(
                children: [
                  const SizedBox(height: 6),

                  // ===== لوجو العيادة — كبير =====
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: gold.withOpacity(0.25),
                          blurRadius: 34,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: Image.asset(
                        'assets/logo/clinic.gif',
                        width: logoSize,
                        height: logoSize,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.pets,
                          color: gold,
                          size: logoSize * 0.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // ===== الاسم =====
                  Text(
                    L('Dr. Ahmed Nasr Tawfiq', 'د. أحمد نصر توفيق'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: gold,
                      fontSize: 24,
                      height: 1.4,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // ===== التيتل =====
                  Text(
                    L(
                      'Specialist & Consultant of Internal Medicine and Surgery of Companion Animals',
                      'أخصائي و استشاري أمراض باطنة وجراحة الحيوانات المنزلية',
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.82),
                      fontSize: 14.5,
                      height: 1.6,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: 90,
                    height: 2,
                    decoration: BoxDecoration(
                      color: gold.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ===== الصدقة الجارية =====
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(
                          color: gold.withOpacity(0.85), width: 1.4),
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
                  const SizedBox(height: 26),

                  // ===== زرار الدخول =====
                  InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: _goHome,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 13),
                      decoration: BoxDecoration(
                        color: gold,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: gold.withOpacity(0.35),
                            blurRadius: 18,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Text(
                        L('Tap to enter', 'اضغط للدخول'),
                        style: TextStyle(
                          color: navy,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
