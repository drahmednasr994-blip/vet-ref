import 'package:flutter/material.dart';
import '../data/books.dart';
import '../data/navle_books.dart';
import '../widgets/ui.dart';

/// كارت كتاب مشترك بين المكتبات
class BookCard extends StatelessWidget {
  final VetBook book;

  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => BookReaderScreen(book: book)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(14)),
              child: Image.asset(
                book.cover,
                height: 130,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 130,
                  color: kBrandColor,
                  child: const Icon(Icons.menu_book,
                      color: Colors.white, size: 48),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    book.subtitle,
                    style: TextStyle(
                        fontSize: 12.5, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 8),
                  Pill(
                    text: '${book.chapters.length} فصول',
                    color: kBrandColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// المكتبة الأوفلاين — كتب مدمجة تعمل بدون إنترنت
class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المكتبة البيطرية (أوفلاين)')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const AppCard(
            color: Color(0xFFE8EAF6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.wifi_off, color: Color(0xFF3949AB), size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'كتب كاملة مدمجة داخل التطبيق — تُقرأ في أي وقت بدون إنترنت ولا باقات.',
                    style: TextStyle(fontSize: 13, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          ...kBooks.map((b) => BookCard(book: b)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

/// كتب مراجعة النافلي
class NavleBooksScreen extends StatelessWidget {
  const NavleBooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('كتب مراجعة النافلي (أوفلاين)')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const AppCard(
            color: Color(0xFFFFF3E0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.school, color: Color(0xFFEF6C00), size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'ملخصات مراجعة امتحان الترخيص البيطري (NAVLE) — '
                    'موضوعات كاملة تُقرأ بدون إنترنت.',
                    style: TextStyle(fontSize: 13, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          ...kNavleBooks.map((b) => BookCard(book: b)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

/// قارئ الفصول
class BookReaderScreen extends StatelessWidget {
  final VetBook book;

  const BookReaderScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Text(
            book.subtitle,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
          const SizedBox(height: 10),
          ...book.chapters.asMap().entries.map((e) => AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: kBrandColor,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${e.key + 1}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            e.value.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    ...e.value.paragraphs.map((p) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            p,
                            style: const TextStyle(
                                fontSize: 13.5, height: 1.8),
                          ),
                        )),
                  ],
                ),
              )),
          const DisclaimerBar(
            text: 'المحتوى إرشادي ملخّص من المراجع البيطرية ولا يغني عن الكتب '
                'المجانية الكاملة (مرجع ميرك) والاستشارة السريرية.',
          ),
        ],
      ),
    );
  }
}
