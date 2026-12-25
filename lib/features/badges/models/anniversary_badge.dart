// lib/features/badges/models/anniversary_badge.dart

import 'package:flutter/material.dart';
import 'package:lexday/utils/device_l10n.dart';

class AnniversaryBadge {
  final String id;
  final String icon;
  final int years;
  final Color primaryColor;
  final Color secondaryColor;
  final Color ringColor;
  final bool isPremium;

  const AnniversaryBadge({
    required this.id,
    required this.icon,
    required this.years,
    required this.primaryColor,
    required this.secondaryColor,
    required this.ringColor,
    required this.isPremium,
  });

  String get name {
    final l = deviceL10n();
    switch (years) {
      case 1:
        return l.anniv1Name;
      case 2:
        return l.anniv2Name;
      case 3:
        return l.anniv3Name;
      case 4:
        return l.anniv4Name;
      default:
        return l.anniv5Name;
    }
  }

  String get description {
    final l = deviceL10n();
    switch (years) {
      case 1:
        return l.anniv1Desc;
      case 2:
        return l.anniv2Desc;
      case 3:
        return l.anniv3Desc;
      case 4:
        return l.anniv4Desc;
      default:
        return l.anniv5Desc;
    }
  }

  String get yearLabel => years == 1
      ? deviceL10n().anniversaryYearSingular
      : deviceL10n().anniversaryYearPlural;

  static const List<AnniversaryBadge> all = [
    AnniversaryBadge(
      id: 'anniversary_1',
      icon: '🌱',
      years: 1,
      primaryColor: Color(0xFF6B988D),
      secondaryColor: Color(0xFFA8C5B8),
      ringColor: Color(0xFF5A8377),
      isPremium: false,
    ),
    AnniversaryBadge(
      id: 'anniversary_2',
      icon: '📖',
      years: 2,
      primaryColor: Color(0xFFC4956A),
      secondaryColor: Color(0xFFE0C4A8),
      ringColor: Color(0xFFB07E52),
      isPremium: false,
    ),
    AnniversaryBadge(
      id: 'anniversary_3',
      icon: '🦉',
      years: 3,
      primaryColor: Color(0xFF8B7355),
      secondaryColor: Color(0xFFC4AD8F),
      ringColor: Color(0xFF74603F),
      isPremium: false,
    ),
    AnniversaryBadge(
      id: 'anniversary_4',
      icon: '✨',
      years: 4,
      primaryColor: Color(0xFF7A6FA0),
      secondaryColor: Color(0xFFB5AED0),
      ringColor: Color(0xFF655690),
      isPremium: true,
    ),
    AnniversaryBadge(
      id: 'anniversary_5',
      icon: '👑',
      years: 5,
      primaryColor: Color(0xFFC49A2A),
      secondaryColor: Color(0xFFE8D48B),
      ringColor: Color(0xFFA67F1A),
      isPremium: true,
    ),
  ];

  static AnniversaryBadge? getById(String id) {
    for (final badge in all) {
      if (badge.id == id) return badge;
    }
    return null;
  }

  static AnniversaryBadge? getByYears(int years) {
    for (final badge in all) {
      if (badge.years == years) return badge;
    }
    return null;
  }
}

class AnniversaryStats {
  final int booksFinished;
  final int hoursRead;
  final int bestFlow;
  final int commentsCount;

  const AnniversaryStats({
    required this.booksFinished,
    required this.hoursRead,
    required this.bestFlow,
    required this.commentsCount,
  });

  static const empty = AnniversaryStats(
    booksFinished: 0,
    hoursRead: 0,
    bestFlow: 0,
    commentsCount: 0,
  );
}
