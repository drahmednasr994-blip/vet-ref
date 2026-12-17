import 'navle_questions.dart';
import 'navle_questions2.dart';

/// البنك الكامل لأسئلة النافلي (NAVLE)
final List<NavleQuestion> kNavleQuestions = [...kNavleA, ...kNavleB];

/// تجميع الأسئلة حسب الموضوع
Map<String, List<NavleQuestion>> navleByCategory() {
  final map = <String, List<NavleQuestion>>{};
  for (final q in kNavleQuestions) {
    map.putIfAbsent(q.cat, () => []).add(q);
  }
  return map;
}

/// خلط عشوائي (Fisher-Yates)
List<NavleQuestion> shuffleQuestions(List<NavleQuestion> list) {
  final copy = List<NavleQuestion>.from(list);
  copy.shuffle();
  return copy;
}
