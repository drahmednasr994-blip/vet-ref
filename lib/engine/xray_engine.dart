import '../data/xray.dart';

/// نتيجة تحليل صورة أشعة
class XrayResult {
  final String condition; // الاحتمال السريري
  final int hits; // عدد المؤشرات الداعمة
  final List<String> findingsAr; // المؤشرات التي تشير إليه

  const XrayResult({
    required this.condition,
    required this.hits,
    required this.findingsAr,
  });
}

/// محرك تحليل الأشعة: يجمع مؤشرات القراءة المختارة ويصنف الاحتمالات
List<XrayResult> analyzeXray({
  required XrayRegion region,
  required List<String> selectedFindingIds,
}) {
  if (selectedFindingIds.isEmpty) return [];

  final selected = selectedFindingIds.toSet();
  final map = <String, List<String>>{}; // الاحتمال -> المؤشرات الداعمة

  for (final f in region.findings) {
    if (!selected.contains(f.id)) continue;
    for (final c in f.conditions) {
      map.putIfAbsent(c, () => []).add(f.ar);
    }
  }

  final results = map.entries
      .map((e) => XrayResult(
            condition: e.key,
            hits: e.value.length,
            findingsAr: e.value,
          ))
      .toList();

  results.sort((a, b) => b.hits.compareTo(a.hits));
  return results;
}
