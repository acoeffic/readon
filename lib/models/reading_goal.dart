// lib/models/reading_goal.dart

import '../utils/device_l10n.dart';

enum GoalCategory {
  quantity,
  regularity,
  quality;

  String get label {
    switch (this) {
      case GoalCategory.quantity:
        return 'Quantite';
      case GoalCategory.regularity:
        return 'Regularite';
      case GoalCategory.quality:
        return 'Qualite / Intention';
    }
  }

  String get dbValue {
    switch (this) {
      case GoalCategory.quantity:
        return 'quantity';
      case GoalCategory.regularity:
        return 'regularity';
      case GoalCategory.quality:
        return 'quality';
    }
  }

  static GoalCategory fromDb(String value) {
    switch (value) {
      case 'quantity':
        return GoalCategory.quantity;
      case 'regularity':
        return GoalCategory.regularity;
      case 'quality':
        return GoalCategory.quality;
      default:
        return GoalCategory.quantity;
    }
  }
}

enum GoalType {
  // Quantity
  booksPerYear('books_per_year', GoalCategory.quantity),
  // Regularity
  daysPerWeek('days_per_week', GoalCategory.regularity),
  streakTarget('streak_target', GoalCategory.regularity),
  minutesPerDay('minutes_per_day', GoalCategory.regularity),
  // Quality
  nonfictionBooks('nonfiction_books', GoalCategory.quality),
  fictionBooks('fiction_books', GoalCategory.quality),
  finishStarted('finish_started', GoalCategory.quality),
  differentGenres('different_genres', GoalCategory.quality);

  final String dbValue;
  final GoalCategory category;
  const GoalType(this.dbValue, this.category);

  static GoalType fromDb(String value) {
    return GoalType.values.firstWhere(
      (e) => e.dbValue == value,
      orElse: () => GoalType.booksPerYear,
    );
  }

  String get emoji {
    switch (this) {
      case GoalType.booksPerYear:
        return '📚';
      case GoalType.daysPerWeek:
        return '🔁';
      case GoalType.streakTarget:
        return '🔥';
      case GoalType.minutesPerDay:
        return '⏱';
      case GoalType.nonfictionBooks:
        return '🧠';
      case GoalType.fictionBooks:
        return '📖';
      case GoalType.finishStarted:
        return '🎯';
      case GoalType.differentGenres:
        return '🌍';
    }
  }

  String get label {
    switch (this) {
      case GoalType.booksPerYear:
        return deviceL10n().goalLabelBooksPerYear;
      case GoalType.daysPerWeek:
        return deviceL10n().goalLabelDaysPerWeek;
      case GoalType.streakTarget:
        return deviceL10n().goalLabelStreakTarget;
      case GoalType.minutesPerDay:
        return deviceL10n().goalLabelMinutesPerDay;
      case GoalType.nonfictionBooks:
        return deviceL10n().goalNonfiction;
      case GoalType.fictionBooks:
        return deviceL10n().goalFiction;
      case GoalType.finishStarted:
        return deviceL10n().goalFinishStarted;
      case GoalType.differentGenres:
        return deviceL10n().goalLabelDifferentGenres;
    }
  }

  String unitLabel(int value) {
    switch (this) {
      case GoalType.booksPerYear:
        return deviceL10n().goalUnitBooks(value);
      case GoalType.daysPerWeek:
        return deviceL10n().goalUnitDaysPerWeek(value);
      case GoalType.streakTarget:
        return deviceL10n().goalsDaysCount(value);
      case GoalType.minutesPerDay:
        return deviceL10n().goalsSummaryMinutes(value);
      case GoalType.nonfictionBooks:
        return deviceL10n().goalUnitBooks(value);
      case GoalType.fictionBooks:
        return deviceL10n().goalUnitNovels(value);
      case GoalType.finishStarted:
        return deviceL10n().goalUnitAll;
      case GoalType.differentGenres:
        return deviceL10n().goalUnitGenres(value);
    }
  }
}

class ReadingGoal {
  final int id;
  final String userId;
  final GoalCategory category;
  final GoalType goalType;
  final int targetValue;
  final int year;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int currentValue;
  final int? extraValue;

  ReadingGoal({
    required this.id,
    required this.userId,
    required this.category,
    required this.goalType,
    required this.targetValue,
    required this.year,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.currentValue = 0,
    this.extraValue,
  });

  factory ReadingGoal.fromJson(Map<String, dynamic> json) {
    return ReadingGoal(
      id: json['id'] as int,
      userId: json['user_id'] as String? ?? '',
      category: GoalCategory.fromDb(json['category'] as String),
      goalType: GoalType.fromDb(json['goal_type'] as String),
      targetValue: json['target_value'] as int,
      year: json['year'] as int? ?? DateTime.now().year,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? (DateTime.tryParse(json['created_at'].toString()) ?? DateTime.now())
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? (DateTime.tryParse(json['updated_at'].toString()) ?? DateTime.now())
          : DateTime.now(),
      currentValue: json['current_value'] as int? ?? 0,
      extraValue: json['extra_value'] as int?,
    );
  }

  Map<String, dynamic> toInsert() {
    return {
      'user_id': userId,
      'category': category.dbValue,
      'goal_type': goalType.dbValue,
      'target_value': targetValue,
      'year': year,
      'is_active': isActive,
    };
  }

  double get progressPercent {
    if (targetValue <= 0) return 0;
    if (goalType == GoalType.finishStarted) {
      if (extraValue == null || extraValue == 0) return 0;
      return (currentValue / extraValue!).clamp(0.0, 1.0);
    }
    return (currentValue / targetValue).clamp(0.0, 1.0);
  }

  String get progressText {
    if (goalType == GoalType.finishStarted) {
      return '$currentValue / ${extraValue ?? '?'} termines';
    }
    return '$currentValue / ${goalType.unitLabel(targetValue)}';
  }

  bool get isCompleted => progressPercent >= 1.0;

  ReadingGoal copyWith({
    int? currentValue,
    int? extraValue,
    int? targetValue,
    bool? isActive,
  }) {
    return ReadingGoal(
      id: id,
      userId: userId,
      category: category,
      goalType: goalType,
      targetValue: targetValue ?? this.targetValue,
      year: year,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
      currentValue: currentValue ?? this.currentValue,
      extraValue: extraValue ?? this.extraValue,
    );
  }
}
