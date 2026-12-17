import 'package:flutter/material.dart';
import '../l10n/lang.dart';
import '../data/navle_bank.dart';
import '../data/navle_questions.dart';
import '../widgets/ui.dart';
import 'books_screen.dart';

/// شاشة مراجعة امتحان النافلي (NAVLE)
class NavleScreen extends StatelessWidget {
  const NavleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cats = navleByCategory();
    return Scaffold(
      appBar: AppBar(
          title: Text(L('NAVLE Exam Review', 'مراجعة امتحان النافلي (NAVLE)'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          AppCard(
            color: const Color(0xFFE8EAF6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.school, color: Color(0xFF3949AB)),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        L('NAVLE — Veterinary Licensing Exam',
                            'NAVLE — امتحان الترخيص البيطري'),
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  L('${kNavleQuestions.length} practice questions across the exam '
                      'blueprint: canine, feline, equine, food animals, poultry, '
                      'exotics, public health, pharmacology, surgery & ethics.',
                      '${kNavleQuestions.length} سؤال مراجعة موزعة على مواضيع الامتحان: '
                      'الكلاب، القطط، الخيول، الحيوانات المنتجة، الدواجن، '
                      'الحيوانات الصغيرة، الصحة العامة، الأدوية، الجراحة، والمهن.'),
                  style: const TextStyle(fontSize: 12.5, height: 1.6),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kBrandColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NavleQuizScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.play_arrow),
                        label: Text(
                            L('Quick test (15 questions)', 'اختبار سريع (15 سؤال)')),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          SectionTitle(
              text: L('Topics (${cats.length})', 'المواضيع (${cats.length})'),
              icon: Icons.category),
          ...cats.entries.map((e) => Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE8EAF6),
                    child: Icon(Icons.quiz, color: Color(0xFF3949AB)),
                  ),
                  title: Text(
                    navleCatLabel(e.key),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14.5),
                  ),
                  subtitle: Text(
                      L('${e.value.length} questions',
                          '${e.value.length} سؤال'),
                      style: const TextStyle(fontSize: 12)),
                  trailing: const Icon(Icons.chevron_left),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => NavleQuizScreen(category: e.key),
                    ),
                  ),
                ),
              )),
          const SizedBox(height: 6),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFFF3E0),
                child: Icon(Icons.menu_book, color: Color(0xFFEF6C00)),
              ),
              title: Text(
                L('NAVLE review books (offline)', 'كتب مراجعة النافلي (أوفلاين)'),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
              ),
              subtitle: Text(
                  L('Full exam summaries offline', 'ملخصات كاملة للامتحان بدون إنترنت'),
                  style: const TextStyle(fontSize: 12)),
              trailing: const Icon(Icons.chevron_left),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const NavleBooksScreen(),
                ),
              ),
            ),
          ),
          DisclaimerBar(
            text: L(
                'Original practice questions for licensing-exam prep — review the official references.',
                'الأسئلة أصلية إرشادية للاستعداد لاختبارات الترخيص — '
                'راجع المراجع الرسمية للامتحان.'),
          ),
        ],
      ),
    );
  }
}

/// شاشة الاختبار
class NavleQuizScreen extends StatefulWidget {
  final String? category; // null = اختبار سريع من كل المواضيع

  const NavleQuizScreen({super.key, this.category});

  @override
  State<NavleQuizScreen> createState() => _NavleQuizScreenState();
}

class _NavleQuizScreenState extends State<NavleQuizScreen> {
  late List<NavleQuestion> _qs;
  int _i = 0;
  int _score = 0;
  int? _picked;
  final List<int> _wrong = []; // فهرس الأسئلة الخاطئة

  static const int _quickCount = 15;

  @override
  void initState() {
    super.initState();
    final pool = widget.category == null
        ? kNavleQuestions
        : navleByCategory()[widget.category]!;
    _qs = shuffleQuestions(pool);
    if (widget.category == null && _qs.length > _quickCount) {
      _qs = _qs.sublist(0, _quickCount);
    }
  }

  NavleQuestion get _q => _qs[_i];

  void _pick(int i) {
    if (_picked != null) return;
    setState(() {
      _picked = i;
      if (i == _q.ans) {
        _score++;
      } else {
        _wrong.add(_i);
      }
    });
  }

  void _next() {
    if (_i + 1 >= _qs.length) {
      setState(() => _i = _qs.length); // نهاية = شاشة النتيجة
      return;
    }
    setState(() {
      _i++;
      _picked = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(navleCatLabel(widget.category ?? L('Quick test', 'اختبار سريع'))),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 14),
              child: Text(
                _i >= _qs.length
                    ? L('Result', 'النتيجة')
                    : L('Q${_i + 1} / ${_qs.length}',
                        'س${_i + 1} / ${_qs.length}'),
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
      body: _i >= _qs.length ? _resultView() : _questionView(),
    );
  }

  Widget _questionView() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        // شريط تقدم
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: (_i + (_picked != null ? 1 : 0)) / _qs.length,
            minHeight: 8,
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation(kBrandColor),
          ),
        ),
        const SizedBox(height: 12),
        Pill(text: navleCatLabel(_q.cat), color: const Color(0xFF3949AB)),
        const SizedBox(height: 10),
        AppCard(
          child: Text(
            _q.q,
            style: const TextStyle(fontSize: 15, height: 1.7),
          ),
        ),
        const SizedBox(height: 10),
        ..._q.opts.asMap().entries.map((o) {
          final isAns = o.key == _q.ans;
          final isPicked = o.key == _picked;
          Color bg = Colors.white;
          Color border = Colors.grey.shade300;
          if (_picked != null) {
            if (isAns) {
              bg = const Color(0xFFE8F5E9);
              border = const Color(0xFF2E7D32);
            } else if (isPicked) {
              bg = const Color(0xFFFFEBEE);
              border = const Color(0xFFC62828);
            }
          }
          return Card(
            color: bg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: border),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _pick(o.key),
              child: Padding(
                padding: const EdgeInsets.all(13),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 13,
                      backgroundColor: _picked != null
                          ? (isAns
                              ? const Color(0xFF2E7D32)
                              : isPicked
                                  ? const Color(0xFFC62828)
                                  : Colors.grey.shade400)
                          : kBrandColor,
                      child: Text(
                        AppLang.isEn
                            ? String.fromCharCode(65 + o.key) // A B C D
                            : String.fromCharCode(1571 + o.key), // أ ب ج د
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        o.value,
                        style: const TextStyle(fontSize: 14, height: 1.5),
                      ),
                    ),
                    if (_picked != null && isAns)
                      const Icon(Icons.check_circle,
                          color: Color(0xFF2E7D32), size: 20),
                    if (_picked != null && isPicked && !isAns)
                      const Icon(Icons.cancel,
                          color: Color(0xFFC62828), size: 20),
                  ],
                ),
              ),
            ),
          );
        }),
        if (_picked != null) ...[
          const SizedBox(height: 8),
          AppCard(
            color: _picked == _q.ans
                ? const Color(0xFFE8F5E9)
                : const Color(0xFFFFF3E0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      _picked == _q.ans ? Icons.lightbulb : Icons.info,
                      color: _picked == _q.ans
                          ? const Color(0xFF2E7D32)
                          : kAccent,
                      size: 20,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _picked == _q.ans
                          ? L('Correct!', 'إجابة صحيحة!')
                          : L('Correct answer: ${_q.opts[_q.ans]}',
                              'الإجابة الصحيحة: ${_q.opts[_q.ans]}'),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13.5,
                        color: _picked == _q.ans
                            ? const Color(0xFF2E7D32)
                            : kBrandDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(_q.why, style: const TextStyle(fontSize: 13, height: 1.6)),
              ],
            ),
          ),
        ],
        const SizedBox(height: 8),
        if (_picked != null)
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kBrandColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: _next,
            child: Text(
              _i + 1 >= _qs.length
                  ? L('Show result', 'اعرض النتيجة')
                  : L('Next question', 'السؤال التالي'),
              style: const TextStyle(fontSize: 15),
            ),
          ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _resultView() {
    final total = _qs.length;
    final pct = total == 0 ? 0 : (_score * 100) ~/ total;
    final msg = pct >= 80
        ? L('Excellent — you are at a passing level!', 'ممتاز! أنت في مستوى النجاح 👏')
        : pct >= 60
            ? L('Good — review the missed questions and you will master them',
                'جيد — راجع الأسئلة الخاطئة وستتقنها')
            : L('Needs deeper review — retake the test after studying',
                'تحتاج مراجعة أعمق — أعد الاختبار بعد المراجعة');
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        AppCard(
          color: const Color(0xFFE8EAF6),
          child: Column(
            children: [
              const Icon(Icons.emoji_events,
                  color: Color(0xFFFFC107), size: 56),
              const SizedBox(height: 8),
              Text(
                '$_score / $total',
                style: const TextStyle(
                    fontSize: 34, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(L('Score: $pct%', 'النتيجة: $pct%'),
                  style: const TextStyle(
                      fontSize: 16, color: kBrandDark)),
              const SizedBox(height: 8),
              Text(msg,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, height: 1.6)),
            ],
          ),
        ),
        if (_wrong.isNotEmpty) ...[
          const SizedBox(height: 10),
          SectionTitle(
              text: L('Review mistakes (${_wrong.length})',
                  'مراجعة الأخطاء (${_wrong.length})'),
              icon: Icons.error_outline),
          ..._wrong.map((idx) {
            final w = _qs[idx];
            return AppCard(
              color: const Color(0xFFFFEBEE),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(w.q,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13.5)),
                  const SizedBox(height: 6),
                  Text('✔ ${w.opts[w.ans]}',
                      style: const TextStyle(
                          color: Color(0xFF2E7D32),
                          fontWeight: FontWeight.bold,
                          fontSize: 13.5)),
                  const SizedBox(height: 4),
                  Text(w.why,
                      style: const TextStyle(fontSize: 12.5, height: 1.5)),
                ],
              ),
            );
          }),
        ],
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kBrandColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                onPressed: () {
                  final pool = widget.category == null
                      ? kNavleQuestions
                      : navleByCategory()[widget.category]!;
                  setState(() {
                    _qs = shuffleQuestions(pool);
                    if (widget.category == null && _qs.length > _quickCount) {
                      _qs = _qs.sublist(0, _quickCount);
                    }
                    _i = 0;
                    _score = 0;
                    _picked = null;
                    _wrong.clear();
                  });
                },
                icon: const Icon(Icons.replay),
                label: Text(L('Retake test', 'إعادة الاختبار')),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                onPressed: () => Navigator.pop(context),
                child: Text(L('Back', 'رجوع')),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
