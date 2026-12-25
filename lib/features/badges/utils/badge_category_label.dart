import 'package:lexday/l10n/app_localizations.dart';

/// Libellé traduit d'une catégorie de badge (colonne `badges.category`), ou
/// null si la catégorie est inconnue de cette version de l'app.
String? badgeCategoryLabel(AppLocalizations l10n, String? category) {
  switch (category) {
    case 'books_completed':
      return l10n.statsRecordBooksFinished;
    case 'reading_time':
      return l10n.badgeCatReadingTime;
    case 'habit':
      return l10n.badgeCatHabit;
    case 'streak':
      return 'Flows';
    case 'goals':
      return l10n.badgeCatGoals;
    case 'social':
      return l10n.badgeCatSocial;
    case 'genres':
      return l10n.badgeCatGenres;
    case 'engagement':
      return l10n.badgeCatEngagement;
    case 'animated':
      return l10n.badgeCatAnimated;
    case 'secret':
      return l10n.badgeCatSecret;
    case 'style':
      return l10n.badgeCatStyle;
    case 'monthly':
      return l10n.badgeCatMonthly;
    case 'yearly':
      return l10n.badgeCatYearly;
    case 'anniversary':
      return l10n.badgeCatAnniversary;
    case 'annual_books':
      return l10n.badgeCatAnnualBooks;
    case 'occasion':
      return l10n.badgeCatOccasion;
    default:
      return null;
  }
}
