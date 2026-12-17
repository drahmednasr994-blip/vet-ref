import 'package:flutter/material.dart';
import '../l10n/lang.dart';

const kBrandColor = Color(0xFF00695C);
const kBrandDark = Color(0xFF004D40);
const kAccent = Color(0xFFFF8F00);

/// بطاقة عامة موحدة
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Padding(padding: padding, child: child),
    );
  }
}

/// شارة صغيرة (Pill)
class Pill extends StatelessWidget {
  final String text;
  final Color color;

  const Pill({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// عنوان قسم داخلي
class SectionTitle extends StatelessWidget {
  final String text;
  final IconData? icon;

  const SectionTitle({super.key, required this.text, this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 6),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: kBrandColor),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: kBrandDark,
            ),
          ),
        ],
      ),
    );
  }
}

/// صف مفتاح/قيمة داخل البطاقات
class KeyValue extends StatelessWidget {
  final String k;
  final String v;
  final IconData? icon;

  const KeyValue({super.key, required this.k, required this.v, this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: kBrandColor),
            const SizedBox(width: 6),
          ],
          SizedBox(
            width: 95,
            child: Text(
              k,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              v,
              style: const TextStyle(fontSize: 13, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// نص تنبيه أسفل بعض الشاشات
class DisclaimerBar extends StatelessWidget {
  final String? text;

  const DisclaimerBar({
    super.key,
    this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kAccent.withOpacity(0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded, color: kAccent, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text ??
                  L(
                    'This app is a clinical reference and does not replace '
                    'consulting a licensed veterinarian before any treatment.',
                    'هذا التطبيق مرجع إرشادي ولا يغني عن استشارة طبيب بيطري معتمد قبل أي علاج.',
                  ),
              style: const TextStyle(fontSize: 12.5, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// حالة فارغة
class EmptyHint extends StatelessWidget {
  final String text;
  final IconData icon;

  const EmptyHint({super.key, required this.text, this.icon = Icons.info_outline});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
