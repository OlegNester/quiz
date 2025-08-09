import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/quiz_result.dart';

class LocalStorageService {
  static const _key = 'quiz_results_history_v1';

  Future<List<QuizResult>> readHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? const [];
    return raw
        .map((s) => QuizResult.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  Future<void> addResult(QuizResult result) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    list.insert(0, jsonEncode(result.toJson()));
    await prefs.setStringList(_key, list);
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}