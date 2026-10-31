import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'dosha_predictor.dart';

/// The Dosha quiz result together with when it was taken.
class SavedDoshaResult {
  final DoshaResult result;
  final DateTime takenAt;

  const SavedDoshaResult({required this.result, required this.takenAt});

  Map<String, dynamic> toJson() => {
        'result': result.toJson(),
        'takenAt': takenAt.toIso8601String(),
      };

  factory SavedDoshaResult.fromJson(Map<String, dynamic> json) =>
      SavedDoshaResult(
        result: DoshaResult.fromJson(json['result']),
        takenAt: DateTime.parse(json['takenAt']),
      );
}

/// A personalized plan submitted from the Report screen.
class PersonalizedPlan {
  final DoshaResult result;
  final int stressLevel; // 0 (Low) .. 4 (Very High)
  final List<String> dietPrefs;
  final String? goal;
  final DateTime createdAt;

  const PersonalizedPlan({
    required this.result,
    required this.stressLevel,
    required this.dietPrefs,
    required this.goal,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'result': result.toJson(),
        'stressLevel': stressLevel,
        'dietPrefs': dietPrefs,
        'goal': goal,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PersonalizedPlan.fromJson(Map<String, dynamic> json) =>
      PersonalizedPlan(
        result: DoshaResult.fromJson(json['result']),
        stressLevel: json['stressLevel'],
        dietPrefs: List<String>.from(json['dietPrefs']),
        goal: json['goal'],
        createdAt: DateTime.parse(json['createdAt']),
      );
}

/// Saves the quiz result and the last personalized plan on the phone,
/// as JSON files in the app's private documents folder.
class ReportStorage {
  static const _doshaFile = 'dosha_result.json';
  static const _planFile = 'personalized_plan.json';

  /// Reads and writes a named file. Tests replace these with in-memory ones.
  static Future<String?> Function(String name) readFile = _readFromDisk;
  static Future<void> Function(String name, String contents) writeFile =
      _writeToDisk;

  static Future<SavedDoshaResult?> loadDoshaResult() async {
    final json = await _read(_doshaFile);
    return json == null ? null : SavedDoshaResult.fromJson(json);
  }

  static Future<void> saveDoshaResult(SavedDoshaResult saved) =>
      _write(_doshaFile, saved.toJson());

  static Future<PersonalizedPlan?> loadPlan() async {
    final json = await _read(_planFile);
    return json == null ? null : PersonalizedPlan.fromJson(json);
  }

  static Future<void> savePlan(PersonalizedPlan plan) =>
      _write(_planFile, plan.toJson());

  static Future<Map<String, dynamic>?> _read(String name) async {
    final contents = await readFile(name);
    if (contents == null) return null;
    try {
      return jsonDecode(contents);
    } on FormatException {
      return null; // Ignore a damaged file; it is replaced on the next save.
    }
  }

  static Future<void> _write(String name, Map<String, dynamic> json) =>
      writeFile(name, jsonEncode(json));

  static Future<File> _file(String name) async =>
      File('${(await getApplicationDocumentsDirectory()).path}/$name');

  static Future<String?> _readFromDisk(String name) async {
    final file = await _file(name);
    return await file.exists() ? file.readAsString() : null;
  }

  static Future<void> _writeToDisk(String name, String contents) async {
    await (await _file(name)).writeAsString(contents);
  }
}
