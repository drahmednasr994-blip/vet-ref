import '../data/diseases.dart';

/// نتيجة تشخيص مطابقة
class DiagnosisResult {
  final Disease disease;
  final double score; // نسبة المطابقة 0-100
  final List<String> matched; // الأعراض المتطابقة
  final List<String> missing; // الأعراض الناقصة

  const DiagnosisResult({
    required this.disease,
    required this.score,
    required this.matched,
    required this.missing,
  });
}

/// محرك التشخيص: يربط الأعراض المختارة بالأمراض ويرتبها حسب قوة المطابقة
List<DiagnosisResult> runDiagnosis({
  required List<String> selectedSymptoms,
  String? species,
  int top = 12,
}) {
  if (selectedSymptoms.isEmpty) return [];

  final selected = selectedSymptoms.toSet();
  final results = <DiagnosisResult>[];

  for (final d in kDiseases) {
    // تصفية حسب نوع الحيوان إن تم اختياره
    if (species != null && species.isNotEmpty && !d.species.contains(species)) {
      continue;
    }

    final matched = d.symptoms.where((s) => selected.contains(s)).toList();
    if (matched.isEmpty) continue;

    final missing = d.symptoms.where((s) => !selected.contains(s)).toList();

    // درجة المطابقة: نسبة تغطية أعراض المرض (70%) + دقة الاختيار (30%)
    final recall = matched.length / d.symptoms.length;
    final precision = matched.length / selected.length;
    double score = (recall * 0.7 + precision * 0.3) * 100;

    // مكافأة صغيرة للأعراض النموذجية (كثير الأعراض المتطابقة)
    if (matched.length >= 4) score += 5;

    // شرط الحد الأدنى: عرضطين متطابقين على الأقل، أو مطابقة واحدة عند قلة الاختيارات
    if (matched.length >= 2 || (matched.length == 1 && selected.length <= 3)) {
      if (score > 100) score = 100;
      results.add(DiagnosisResult(
        disease: d,
        score: score,
        matched: matched,
        missing: missing,
      ));
    }
  }

  results.sort((a, b) => b.score.compareTo(a.score));
  return results.take(top).toList();
}
