import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../services/storage_service.dart';

class ProgressProvider extends ChangeNotifier {
  ProgressProvider({this.storage = const StorageService()});

  static const String _storageKey = 'bazario_learning_progress';
  static const int totalActivitiesTarget = 8;
  static const int totalQuizzesTarget = 4;

  final StorageService storage;
  final Set<String> _completedActivities = {};
  final Map<String, int> _quizScores = {}; // quiz title -> best percent
  int _totalPoints = 0;

  Set<String> get completedActivities => Set.unmodifiable(_completedActivities);
  Map<String, int> get quizScores => Map.unmodifiable(_quizScores);
  int get completedCount => _completedActivities.length;
  int get quizzesCompleted => _quizScores.length;
  int get totalPoints => _totalPoints;
  int get level => (_totalPoints ~/ 200) + 1;

  double get activitiesProgress =>
      (completedCount / totalActivitiesTarget).clamp(0.0, 1.0);

  double get quizzesProgress =>
      (quizzesCompleted / totalQuizzesTarget).clamp(0.0, 1.0);

  double get overallProgress =>
      ((completedCount + quizzesCompleted) /
              (totalActivitiesTarget + totalQuizzesTarget))
          .clamp(0.0, 1.0);

  Future<void> load() async {
    final raw = await storage.readString(_storageKey);
    if (raw == null || raw.isEmpty) return;
    final map = jsonDecode(raw) as Map<String, dynamic>;
    _completedActivities
      ..clear()
      ..addAll((map['completedActivities'] as List<dynamic>? ?? [])
          .cast<String>());
    _quizScores
      ..clear()
      ..addAll((map['quizScores'] as Map<String, dynamic>? ?? {})
          .map((k, v) => MapEntry(k, (v as num).toInt())));
    _totalPoints = (map['totalPoints'] as num?)?.toInt() ?? 0;
    notifyListeners();
  }

  Future<void> _persist() async {
    final encoded = jsonEncode({
      'completedActivities': _completedActivities.toList(),
      'quizScores': _quizScores,
      'totalPoints': _totalPoints,
    });
    await storage.saveString(_storageKey, encoded);
  }

  Future<void> completeActivity(String id, {int points = 60}) async {
    if (_completedActivities.add(id)) {
      _totalPoints += points;
      notifyListeners();
      await _persist();
    }
  }

  Future<void> recordQuizScore(String quizTitle, int score, int total) async {
    final percent = total == 0 ? 0 : (score / total * 100).round();
    final previous = _quizScores[quizTitle];
    if (previous == null || percent > previous) {
      _quizScores[quizTitle] = percent;
    }
    _totalPoints += score * 25;
    notifyListeners();
    await _persist();
  }
}
