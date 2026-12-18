import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/lang.dart';
import '../widgets/ui.dart';
import 'home_screen.dart';

/// كلمة سر التطبيق
const String kAppPin = '2005';

/// شاشة القفل — تطلب كلمة السر عند فتح التطبيق
class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  String _entered = '';
  String _error = '';
  bool _unlocking = false;

  void _press(String d) {
    if (_unlocking || _entered.length >= 4) return;
    setState(() {
      _error = '';
      _entered += d;
    });
    if (_entered.length == 4) _check();
  }

  void _backspace() {
    if (_entered.isEmpty || _unlocking) return;
    setState(() {
      _entered = _entered.substring(0, _entered.length - 1);
      _error = '';
    });
  }

  /// زرار «افتح على الجهاز ده» — يحفظ الثقة في الجهاز فلا تُطلب كلمة السر مرة أخرى
  Future<void> _openOnThisDevice() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('device_unlocked', true);
    } catch (_) {}
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  void _check() {
    if (_entered == kAppPin) {
      setState(() => _unlocking = true);
      Future.delayed(const Duration(milliseconds: 350), () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      });
    } else {
      setState(() {
        _error = L('Incorrect password — try again',
            'كلمة السر غير صحيحة — حاول مرة أخرى');
        _entered = '';
      });
    }
  }

  Widget _dot(int i) {
    final filled = i < _entered.length;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? kAccent : Colors.transparent,
        border: Border.all(
          color: filled ? kAccent : Colors.white38,
          width: 2,
        ),
      ),
    );
  }

  Widget _key(String label, {VoidCallback? onTap, IconData? icon}) {
    return InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: Container(
        width: 72,
        height: 72,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.10),
        ),
        child: icon != null
            ? Icon(icon, color: Colors.white, size: 28)
            : Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                ),
              ),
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
            colors: [Color(0xFF12263F), Color(0xFF0B1A2B)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              // اللوجو
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  'assets/logo/clinic.gif',
                  width: 84,
                  height: 84,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 84,
                    height: 84,
                    color: Colors.white,
                    child: const Icon(Icons.pets,
                        color: kBrandColor, size: 44),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Vet',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                L('Enter your password to continue',
                    'أدخل كلمة السر للدخول'),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.75),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 18),
              // النقاط
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, _dot),
              ),
              SizedBox(
                height: 26,
                child: Center(
                  child: Text(
                    _error,
                    style: const TextStyle(
                      color: Color(0xFFEF9A9A),
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              // لوحة الأرقام
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 18,
                  runSpacing: 14,
                  children: [
                    for (final k in ['1', '2', '3', '4', '5', '6', '7', '8', '9'])
                      _key(k, onTap: () => _press(k)),
                    _key('', onTap: () {}),
                    _key('0', onTap: () => _press('0')),
                    _key('', icon: Icons.backspace_outlined, onTap: _backspace),
                  ],
                ),
              ),
              const Spacer(),
              // زرار فتح دائم على الجهاز ده
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _openOnThisDevice,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(
                          color: Colors.white.withOpacity(0.55)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.phone_iphone, size: 18),
                    label: Text(
                      L('Open on this device — no password next time',
                          'افتح على الجهاز ده — من غير كلمة سر بعد كده'),
                      style: const TextStyle(
                          fontSize: 13.5, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                L(
                  'Dr. Ahmed Nasr Tawfiq — Specialist & Consultant of Internal Medicine and Surgery of Companion Animals',
                  'د. أحمد نصر توفيق — أخصائي و استشاري أمراض باطنة وجراحة الحيوانات المنزلية',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.45),
                  fontSize: 11,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }
}
