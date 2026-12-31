import 'package:material_ui/material_ui.dart';

import '../providers/progress_provider.dart';

class AchievementBadge {
  const AchievementBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.reward,
    required this.icon,
    required this.isUnlocked,
  });

  final String id;
  final String title;
  final String description;
  final String reward;
  final IconData icon;
  final bool Function(ProgressProvider progress) isUnlocked;
}

abstract final class AchievementsCatalog {
  static final List<AchievementBadge> badges = [
    AchievementBadge(
      id: 'first_story',
      title: 'Curious Traveler',
      description: 'Complete your first learning activity.',
      reward: '+50 XP Crest',
      icon: Icons.explore_rounded,
      isUnlocked: (p) => p.completedCount >= 1,
    ),
    AchievementBadge(
      id: 'first_quiz',
      title: 'Quiz Apprentice',
      description: 'Submit your first historic market quiz.',
      reward: 'Bronze Seal',
      icon: Icons.quiz_rounded,
      isUnlocked: (p) => p.quizzesCompleted >= 1,
    ),
    AchievementBadge(
      id: 'high_scorer',
      title: 'Market Scholar',
      description: 'Score 80% or higher on any quiz.',
      reward: 'Silver Medallion',
      icon: Icons.workspace_premium_rounded,
      isUnlocked: (p) => p.quizScores.values.any((score) => score >= 80),
    ),
    AchievementBadge(
      id: 'xp_collector',
      title: 'Heritage Collector',
      description: 'Earn 200 or more total XP points.',
      reward: 'Gold Emblem',
      icon: Icons.emoji_events_rounded,
      isUnlocked: (p) => p.totalPoints >= 200,
    ),
    AchievementBadge(
      id: 'bazaar_master',
      title: 'Master of Bazaars',
      description: 'Complete 4 activities and 2 quizzes.',
      reward: 'Royal Bazaar Crown',
      icon: Icons.auto_awesome_rounded,
      isUnlocked: (p) => p.completedCount >= 4 && p.quizzesCompleted >= 2,
    ),
  ];
}
