import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'med_drug.dart';
import 'human_drugs.dart';
import 'med_drops.dart';

/// مخزن قاعدة «أفضل دواء»: البذرة + تعديلات محلية + إصدار نسخة + تصدير/استيراد
/// يعمل أوفلاين بالكامل — التعديلات تُحفظ محلياً دون تحديث التطبيق
class BestDrugStore {
  static const _kVersion = 'bd_version';
  static const _kDate = 'bd_version_date';
  static const _kOverrides = 'bd_overrides';
  static const _kApproved = 'bd_approved';

  static List<MedDrug> get seed => [...kHumanDrugs, ...kMedDrops];

  static Future<List<MedDrug>> all() async {
    final prefs = await SharedPreferences.getInstance();
    final ov = _decodeOverrides(prefs.getString(_kOverrides));
    final byId = <String, MedDrug>{for (final d in seed) d.id: d};
    byId.addAll(ov);
    return byId.values.toList();
  }

  static Future<Set<String>> approvedIds() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kApproved);
    if (raw == null) return {};
    try {
      return ((jsonDecode(raw) as List).cast<String>()).toSet();
    } catch (_) {
      return {};
    }
  }

  static Future<String> version() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kVersion) ?? '1.0';
  }

  static Future<String> versionDate() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kDate) ?? '12/2026';
  }

  /// إصدار نسخة جديدة من القاعدة دون تحديث التطبيق
  static Future<String> bumpVersion() async {
    final prefs = await SharedPreferences.getInstance();
    final cur = prefs.getString(_kVersion) ?? '1.0';
    final parts = cur.split('.');
    var major = int.tryParse(parts[0]) ?? 1;
    var minor = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;
    minor += 1;
    if (minor > 99) {
      major += 1;
      minor = 0;
    }
    final next = '$major.$minor';
    final now = DateTime.now();
    final date =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
    await prefs.setString(_kVersion, next);
    await prefs.setString(_kDate, date);
    return next;
  }

  /// إضافة/تعديل دواء (يُحفظ كتعديل محلي فوق البذرة)
  static Future<void> upsert(MedDrug d) async {
    final prefs = await SharedPreferences.getInstance();
    final ov = _decodeOverrides(prefs.getString(_kOverrides));
    ov[d.id] = d;
    await prefs.setString(_kOverrides, jsonEncode(ov.map((k, v) => MapEntry(k, v.toJson()))));
  }

  /// اعتماد المصدر: يختم الدواء باليوم ويسجّله معتمداً
  static Future<void> approve(String id) async {
    final list = await all();
    final d = list.where((x) => x.id == id).firstOrNull;
    if (d == null) return;
    final now = DateTime.now();
    final date =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
    await upsert(MedDrug.fromJson({
      ...d.toJson(),
      'reviewed': date,
      'confirmed': true,
    }));
    final prefs = await SharedPreferences.getInstance();
    final ap = await approvedIds();
    ap.add(id);
    await prefs.setString(_kApproved, jsonEncode(ap.toList()));
  }

  /// تصدير القاعدة كاملة JSON (للنسخ الاحتياطي أو نقل نسخة جديدة)
  static Future<String> toJsonString() async {
    final drugs = await all();
    final map = {
      'app': 'Vet BestDrug DB',
      'version': await version(),
      'date': await versionDate(),
      'count': drugs.length,
      'drugs': drugs.map((d) => d.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(map);
  }

  /// تصدير CSV
  static Future<String> toCsvString() async {
    final drugs = await all();
    final head = [
      'id', 'ar', 'en', 'brand', 'active', 'domain', 'form', 'route',
      'indications', 'dose', 'frequency', 'duration', 'package', 'price',
      'rx', 'confirmed', 'source', 'reviewed'
    ];
    final buf = StringBuffer(head.join(','));
    for (final d in drugs) {
      final row = [
        d.id, d.ar, d.en, d.brand, d.active, d.domain, d.form, d.route,
        d.indications, d.dose, d.frequency, d.duration, d.package ?? '',
        d.price ?? '', d.rx ? 'yes' : 'no', d.confirmed ? 'yes' : 'no',
        d.source, d.reviewed,
      ];
      buf.writeln();
      buf.write(row.map((c) => '"${c.replaceAll('"', '""')}"').join(','));
    }
    return buf.toString();
  }

  /// استيراد نسخة JSON (تحديث القاعدة دون تحديث التطبيق)
  static Future<int> importJson(String raw) async {
    final data = jsonDecode(raw);
    final list = (data is Map && data['drugs'] is List)
        ? data['drugs'] as List
        : (data is List ? data : const []);
    var n = 0;
    for (final j in list) {
      try {
        await upsert(MedDrug.fromJson(Map<String, dynamic>.from(j as Map)));
        n++;
      } catch (_) {}
    }
    if (data is Map && data['version'] is String) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kVersion, data['version'] as String);
      if (data['date'] is String) {
        await prefs.setString(_kDate, data['date'] as String);
      }
    }
    return n;
  }

  static Map<String, MedDrug> _decodeOverrides(String? raw) {
    if (raw == null) return {};
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return m.map((k, v) =>
          MapEntry(k, MedDrug.fromJson(Map<String, dynamic>.from(v as Map))));
    } catch (_) {
      return {};
    }
  }
}
