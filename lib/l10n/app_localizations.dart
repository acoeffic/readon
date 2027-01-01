import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('fr'),
    Locale('en'),
    Locale('es'),
    Locale('de'),
    Locale('it'),
    Locale('pt'),
  ];

  /// No description provided for @navFeed.
  ///
  /// In fr, this message translates to:
  /// **'Feed'**
  String get navFeed;

  /// No description provided for @navLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Biblio'**
  String get navLibrary;

  /// No description provided for @navMuse.
  ///
  /// In fr, this message translates to:
  /// **'Muse'**
  String get navMuse;

  /// No description provided for @navClub.
  ///
  /// In fr, this message translates to:
  /// **'Club'**
  String get navClub;

  /// No description provided for @navProfile.
  ///
  /// In fr, this message translates to:
  /// **'Mon espace'**
  String get navProfile;

  /// No description provided for @tutorialDashboardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton résumé du jour'**
  String get tutorialDashboardTitle;

  /// No description provided for @tutorialDashboardDescription.
  ///
  /// In fr, this message translates to:
  /// **'Ta série, tes minutes du jour et tes pages de la semaine — un coup d\'œil pour suivre tes progrès.'**
  String get tutorialDashboardDescription;

  /// No description provided for @tutorialFeedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton feed'**
  String get tutorialFeedTitle;

  /// No description provided for @tutorialFeedDescription.
  ///
  /// In fr, this message translates to:
  /// **'Retrouve ici l\'activité de tes amis, les tendances et tes lectures en cours.'**
  String get tutorialFeedDescription;

  /// No description provided for @tutorialMuseTitle.
  ///
  /// In fr, this message translates to:
  /// **'Muse, ton coach IA'**
  String get tutorialMuseTitle;

  /// No description provided for @tutorialMuseDescription.
  ///
  /// In fr, this message translates to:
  /// **'Discute avec Muse pour des recommandations, des résumés ou parler de tes lectures.'**
  String get tutorialMuseDescription;

  /// No description provided for @tutorialFabTitle.
  ///
  /// In fr, this message translates to:
  /// **'Démarre une lecture'**
  String get tutorialFabTitle;

  /// No description provided for @tutorialFabDescription.
  ///
  /// In fr, this message translates to:
  /// **'Appuie ici pour lancer une session sur un livre — on s\'occupe de chronométrer pour toi.'**
  String get tutorialFabDescription;

  /// No description provided for @tutorialProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton espace'**
  String get tutorialProfileTitle;

  /// No description provided for @tutorialProfileDescription.
  ///
  /// In fr, this message translates to:
  /// **'Tes statistiques, tes badges, tes objectifs et tes paramètres se trouvent ici.'**
  String get tutorialProfileDescription;

  /// No description provided for @tutorialNext.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get tutorialNext;

  /// No description provided for @tutorialDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get tutorialDone;

  /// No description provided for @tutorialSkip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get tutorialSkip;

  /// No description provided for @kindleSyncedAutomatically.
  ///
  /// In fr, this message translates to:
  /// **'Kindle synchronisé automatiquement'**
  String get kindleSyncedAutomatically;

  /// No description provided for @kindleSessionExpired.
  ///
  /// In fr, this message translates to:
  /// **'Ta connexion Kindle a expiré, reconnecte-toi pour continuer la synchronisation'**
  String get kindleSessionExpired;

  /// No description provided for @kindleReconnect.
  ///
  /// In fr, this message translates to:
  /// **'Reconnecter'**
  String get kindleReconnect;

  /// No description provided for @kindleStopSyncing.
  ///
  /// In fr, this message translates to:
  /// **'Ne plus synchroniser'**
  String get kindleStopSyncing;

  /// No description provided for @kindleSyncDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Synchro Kindle désactivée. Tu peux la réactiver dans les réglages.'**
  String get kindleSyncDisabled;

  /// No description provided for @sessionSourceKindle.
  ///
  /// In fr, this message translates to:
  /// **'Lu sur Kindle · durée estimée'**
  String get sessionSourceKindle;

  /// No description provided for @kindleSessionsAdded.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Ta lecture Kindle a été ajoutée} other{{count} lectures Kindle ajoutées}}'**
  String kindleSessionsAdded(int count);

  /// No description provided for @enterEmailToReset.
  ///
  /// In fr, this message translates to:
  /// **'Entre ton email pour réinitialiser'**
  String get enterEmailToReset;

  /// No description provided for @emailSentCheckInbox.
  ///
  /// In fr, this message translates to:
  /// **'Email envoyé, vérifie ta boîte.'**
  String get emailSentCheckInbox;

  /// No description provided for @errorSendingEmail.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de l\'envoi de l\'email'**
  String get errorSendingEmail;

  /// No description provided for @tooManyAttemptsRetryIn.
  ///
  /// In fr, this message translates to:
  /// **'Trop de tentatives. Réessaie dans {seconds}s'**
  String tooManyAttemptsRetryIn(int seconds);

  /// No description provided for @emailAndPasswordRequired.
  ///
  /// In fr, this message translates to:
  /// **'Email et mot de passe requis'**
  String get emailAndPasswordRequired;

  /// No description provided for @loginFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion impossible'**
  String get loginFailed;

  /// No description provided for @unknownError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur inconnue'**
  String get unknownError;

  /// No description provided for @errorSignInApple.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la connexion avec Apple'**
  String get errorSignInApple;

  /// No description provided for @errorSignInGoogle.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la connexion avec Google'**
  String get errorSignInGoogle;

  /// No description provided for @welcomeBack.
  ///
  /// In fr, this message translates to:
  /// **'Welcome back,'**
  String get welcomeBack;

  /// No description provided for @reader.
  ///
  /// In fr, this message translates to:
  /// **'reader.'**
  String get reader;

  /// No description provided for @email.
  ///
  /// In fr, this message translates to:
  /// **'EMAIL'**
  String get email;

  /// No description provided for @emailLower.
  ///
  /// In fr, this message translates to:
  /// **'Email'**
  String get emailLower;

  /// No description provided for @password.
  ///
  /// In fr, this message translates to:
  /// **'PASSWORD'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In fr, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @continueReading.
  ///
  /// In fr, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// No description provided for @or.
  ///
  /// In fr, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @newToLexDay.
  ///
  /// In fr, this message translates to:
  /// **'New to LexDay? '**
  String get newToLexDay;

  /// No description provided for @createAnAccount.
  ///
  /// In fr, this message translates to:
  /// **'Create an account'**
  String get createAnAccount;

  /// No description provided for @continueWithoutAccount.
  ///
  /// In fr, this message translates to:
  /// **'Continuer sans compte'**
  String get continueWithoutAccount;

  /// No description provided for @guestModeBannerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mode invité'**
  String get guestModeBannerTitle;

  /// No description provided for @guestModeBannerSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Crée un compte pour profiter de toutes les fonctionnalités.'**
  String get guestModeBannerSubtitle;

  /// No description provided for @guestRequireAccountTitle.
  ///
  /// In fr, this message translates to:
  /// **'Crée un compte gratuit'**
  String get guestRequireAccountTitle;

  /// No description provided for @sessionExpiredReconnect.
  ///
  /// In fr, this message translates to:
  /// **'Ta session a expiré, reconnecte-toi pour continuer.'**
  String get sessionExpiredReconnect;

  /// No description provided for @guestRequireAccountSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Cette action nécessite un compte LexDay. Crée le tien en quelques secondes pour continuer.'**
  String get guestRequireAccountSubtitle;

  /// No description provided for @guestSignUpCta.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get guestSignUpCta;

  /// No description provided for @guestSignInCta.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai déjà un compte'**
  String get guestSignInCta;

  /// No description provided for @guestCancelCta.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get guestCancelCta;

  /// No description provided for @emailAlreadyUsed.
  ///
  /// In fr, this message translates to:
  /// **'Email déjà utilisé'**
  String get emailAlreadyUsed;

  /// No description provided for @emailAlreadyUsedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cette adresse email est déjà associée à un compte existant. Souhaitez-vous réinitialiser votre mot de passe ?'**
  String get emailAlreadyUsedMessage;

  /// No description provided for @back.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get back;

  /// No description provided for @reset.
  ///
  /// In fr, this message translates to:
  /// **'Réinitialiser'**
  String get reset;

  /// No description provided for @resetEmailSent.
  ///
  /// In fr, this message translates to:
  /// **'Email de réinitialisation envoyé. Vérifie ta boîte mail.'**
  String get resetEmailSent;

  /// No description provided for @passwordMin8Chars.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe doit contenir au moins 8 caractères'**
  String get passwordMin8Chars;

  /// No description provided for @passwordRequirements.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe doit contenir majuscule, minuscule et chiffre'**
  String get passwordRequirements;

  /// No description provided for @resetNewPasswordTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get resetNewPasswordTitle;

  /// No description provided for @resetNewPasswordHeading.
  ///
  /// In fr, this message translates to:
  /// **'Choisis un nouveau mot de passe'**
  String get resetNewPasswordHeading;

  /// No description provided for @resetNewPasswordSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Saisis ton nouveau mot de passe ci-dessous.'**
  String get resetNewPasswordSubtitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get newPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Confirme le mot de passe'**
  String get confirmPasswordLabel;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In fr, this message translates to:
  /// **'Les mots de passe ne correspondent pas'**
  String get passwordsDoNotMatch;

  /// No description provided for @updatePasswordButton.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour le mot de passe'**
  String get updatePasswordButton;

  /// No description provided for @passwordUpdatedSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe mis à jour.'**
  String get passwordUpdatedSuccess;

  /// No description provided for @mustAcceptTerms.
  ///
  /// In fr, this message translates to:
  /// **'Vous devez accepter les conditions d\'utilisation'**
  String get mustAcceptTerms;

  /// No description provided for @accountCreatedCheckEmail.
  ///
  /// In fr, this message translates to:
  /// **'Compte créé, vérifie tes emails.'**
  String get accountCreatedCheckEmail;

  /// No description provided for @createAccountTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get createAccountTitle;

  /// No description provided for @joinLexDay.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins LexDay'**
  String get joinLexDay;

  /// No description provided for @enterInfoToStart.
  ///
  /// In fr, this message translates to:
  /// **'Entre tes informations pour commencer à lire'**
  String get enterInfoToStart;

  /// No description provided for @name.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get name;

  /// No description provided for @yourName.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom'**
  String get yourName;

  /// No description provided for @yourEmail.
  ///
  /// In fr, this message translates to:
  /// **'ton.email@mail.com'**
  String get yourEmail;

  /// No description provided for @passwordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get passwordLabel;

  /// No description provided for @createAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get createAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ? Se connecter'**
  String get alreadyHaveAccount;

  /// No description provided for @legalNotices.
  ///
  /// In fr, this message translates to:
  /// **'Mentions légales'**
  String get legalNotices;

  /// No description provided for @emailSent.
  ///
  /// In fr, this message translates to:
  /// **'Email envoyé'**
  String get emailSent;

  /// No description provided for @checkYourEmail.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie ta boîte mail'**
  String get checkYourEmail;

  /// No description provided for @confirmEmailSent.
  ///
  /// In fr, this message translates to:
  /// **'Nous t\'avons envoyé un lien pour confirmer ton adresse email.'**
  String get confirmEmailSent;

  /// No description provided for @confirmEmailSentTo.
  ///
  /// In fr, this message translates to:
  /// **'Nous avons envoyé un lien à {email}. Clique dessus pour activer ton compte.'**
  String confirmEmailSentTo(String email);

  /// No description provided for @iConfirmedMyEmail.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai confirmé mon email'**
  String get iConfirmedMyEmail;

  /// No description provided for @resendConfirmationEmail.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer l\'email de confirmation'**
  String get resendConfirmationEmail;

  /// No description provided for @resendConfirmationCooldown.
  ///
  /// In fr, this message translates to:
  /// **'Réessaie dans {seconds}s'**
  String resendConfirmationCooldown(int seconds);

  /// No description provided for @resendConfirmationSent.
  ///
  /// In fr, this message translates to:
  /// **'Email de confirmation renvoyé. Vérifie ta boîte.'**
  String get resendConfirmationSent;

  /// No description provided for @resendConfirmationError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de renvoyer l\'email : {message}'**
  String resendConfirmationError(String message);

  /// No description provided for @emailNotConfirmedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Email non confirmé'**
  String get emailNotConfirmedTitle;

  /// No description provided for @emailNotConfirmedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Ton compte n\'est pas encore activé. Clique sur le lien reçu par email, ou demande un nouveau lien.'**
  String get emailNotConfirmedMessage;

  /// No description provided for @suggestionsForYou.
  ///
  /// In fr, this message translates to:
  /// **'Suggestions pour toi'**
  String get suggestionsForYou;

  /// No description provided for @bookAddedToLibrary.
  ///
  /// In fr, this message translates to:
  /// **'{title} ajouté à votre bibliothèque'**
  String bookAddedToLibrary(String title);

  /// No description provided for @errorAddingBook.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de l\'ajout du livre'**
  String get errorAddingBook;

  /// No description provided for @recentSessions.
  ///
  /// In fr, this message translates to:
  /// **'Sessions récentes'**
  String get recentSessions;

  /// No description provided for @recentBadges.
  ///
  /// In fr, this message translates to:
  /// **'Badges récents'**
  String get recentBadges;

  /// No description provided for @friendsActivity.
  ///
  /// In fr, this message translates to:
  /// **'Activité de tes amis'**
  String get friendsActivity;

  /// No description provided for @refresh.
  ///
  /// In fr, this message translates to:
  /// **'Rafraîchir'**
  String get refresh;

  /// No description provided for @friendsNotReadToday.
  ///
  /// In fr, this message translates to:
  /// **'Tes amis n\'ont pas encore lu aujourd\'hui'**
  String get friendsNotReadToday;

  /// No description provided for @noActivityYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore d\'activité'**
  String get noActivityYet;

  /// No description provided for @addFriendsToSeeActivity.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez des amis pour voir leurs lectures!'**
  String get addFriendsToSeeActivity;

  /// No description provided for @shareInviteText.
  ///
  /// In fr, this message translates to:
  /// **'📖 Rejoins-moi sur LexDay !\n\nTu lis quoi en ce moment ? 👀\nhttps://apps.apple.com/fr/app/lexday/id6760492023'**
  String get shareInviteText;

  /// No description provided for @errorGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Erreur: {message}'**
  String errorGeneric(String message);

  /// No description provided for @myLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Ma Bibliothèque'**
  String get myLibrary;

  /// No description provided for @refreshTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Rafraîchir'**
  String get refreshTooltip;

  /// No description provided for @searchBook.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un livre...'**
  String get searchBook;

  /// No description provided for @statusLabel.
  ///
  /// In fr, this message translates to:
  /// **'Statut'**
  String get statusLabel;

  /// No description provided for @genreLabel.
  ///
  /// In fr, this message translates to:
  /// **'Genre'**
  String get genreLabel;

  /// No description provided for @noBooksInLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre dans votre bibliothèque'**
  String get noBooksInLibrary;

  /// No description provided for @scanOrSyncBooks.
  ///
  /// In fr, this message translates to:
  /// **'Scannez une couverture ou synchronisez vos livres Kindle'**
  String get scanOrSyncBooks;

  /// No description provided for @authorFoundForBooks.
  ///
  /// In fr, this message translates to:
  /// **'Auteur trouvé pour {count} livre{count, plural, =1{} other{s}}'**
  String authorFoundForBooks(int count);

  /// No description provided for @noAuthorFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun auteur trouvé'**
  String get noAuthorFound;

  /// No description provided for @errorSearchingAuthors.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la recherche des auteurs'**
  String get errorSearchingAuthors;

  /// No description provided for @searchingInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Recherche en cours...'**
  String get searchingInProgress;

  /// No description provided for @searchMissingAuthors.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher les auteurs manquants'**
  String get searchMissingAuthors;

  /// No description provided for @settings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings;

  /// No description provided for @profileSection.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profileSection;

  /// No description provided for @editName.
  ///
  /// In fr, this message translates to:
  /// **'✏️ Modifier le nom'**
  String get editName;

  /// No description provided for @uploadingPhoto.
  ///
  /// In fr, this message translates to:
  /// **'📸 Upload en cours...'**
  String get uploadingPhoto;

  /// No description provided for @changeProfilePicture.
  ///
  /// In fr, this message translates to:
  /// **'📸 Changer la photo de profil'**
  String get changeProfilePicture;

  /// No description provided for @subscriptionSection.
  ///
  /// In fr, this message translates to:
  /// **'Abonnement'**
  String get subscriptionSection;

  /// No description provided for @upgradeToPremium.
  ///
  /// In fr, this message translates to:
  /// **'Passer à Premium'**
  String get upgradeToPremium;

  /// No description provided for @freeTrial.
  ///
  /// In fr, this message translates to:
  /// **'Essai gratuit'**
  String get freeTrial;

  /// No description provided for @freeTrialUntil.
  ///
  /// In fr, this message translates to:
  /// **'Essai gratuit (jusqu\'au {date})'**
  String freeTrialUntil(String date);

  /// No description provided for @premiumActive.
  ///
  /// In fr, this message translates to:
  /// **'Premium actif'**
  String get premiumActive;

  /// No description provided for @premiumActiveUntil.
  ///
  /// In fr, this message translates to:
  /// **'Premium actif (jusqu\'au {date})'**
  String premiumActiveUntil(String date);

  /// No description provided for @manageSubscriptionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Gérer mon abonnement'**
  String get manageSubscriptionTitle;

  /// No description provided for @manageSubscriptionButton.
  ///
  /// In fr, this message translates to:
  /// **'Gérer sur {store}'**
  String manageSubscriptionButton(String store);

  /// No description provided for @manageSubscriptionHint.
  ///
  /// In fr, this message translates to:
  /// **'Pour modifier ou annuler ton abonnement, ouvre la gestion des abonnements de {store}. L\'annulation prend effet à la fin de la période en cours.'**
  String manageSubscriptionHint(String store);

  /// No description provided for @subPlanLabel.
  ///
  /// In fr, this message translates to:
  /// **'Formule'**
  String get subPlanLabel;

  /// No description provided for @subPriceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Prix'**
  String get subPriceLabel;

  /// No description provided for @subStartDateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Abonné depuis'**
  String get subStartDateLabel;

  /// No description provided for @subNextRenewalLabel.
  ///
  /// In fr, this message translates to:
  /// **'Prochain renouvellement'**
  String get subNextRenewalLabel;

  /// No description provided for @subEndsOnLabel.
  ///
  /// In fr, this message translates to:
  /// **'Se termine le'**
  String get subEndsOnLabel;

  /// No description provided for @subAutoRenewLabel.
  ///
  /// In fr, this message translates to:
  /// **'Renouvellement automatique'**
  String get subAutoRenewLabel;

  /// No description provided for @enabled.
  ///
  /// In fr, this message translates to:
  /// **'Activé'**
  String get enabled;

  /// No description provided for @disabled.
  ///
  /// In fr, this message translates to:
  /// **'Désactivé'**
  String get disabled;

  /// No description provided for @noActiveSubscription.
  ///
  /// In fr, this message translates to:
  /// **'Aucun abonnement actif'**
  String get noActiveSubscription;

  /// No description provided for @noActiveSubscriptionHint.
  ///
  /// In fr, this message translates to:
  /// **'Tu utilises LexDay dans sa version gratuite. Passe à Premium pour débloquer toutes les fonctionnalités.'**
  String get noActiveSubscriptionHint;

  /// No description provided for @purchasesRestored.
  ///
  /// In fr, this message translates to:
  /// **'Achats restaurés avec succès'**
  String get purchasesRestored;

  /// No description provided for @noPurchasesToRestore.
  ///
  /// In fr, this message translates to:
  /// **'Aucun achat à restaurer'**
  String get noPurchasesToRestore;

  /// No description provided for @privacySection.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité'**
  String get privacySection;

  /// No description provided for @privateProfile.
  ///
  /// In fr, this message translates to:
  /// **'🔒 Profil privé'**
  String get privateProfile;

  /// No description provided for @statsHidden.
  ///
  /// In fr, this message translates to:
  /// **'Tes statistiques sont cachées'**
  String get statsHidden;

  /// No description provided for @statsPublic.
  ///
  /// In fr, this message translates to:
  /// **'Tes statistiques sont publiques'**
  String get statsPublic;

  /// No description provided for @privateProfileInfoOn.
  ///
  /// In fr, this message translates to:
  /// **'Les autres utilisateurs ne verront que ton nom et ta photo de profil.'**
  String get privateProfileInfoOn;

  /// No description provided for @privateProfileInfoOff.
  ///
  /// In fr, this message translates to:
  /// **'Les autres utilisateurs pourront voir tes badges, livres, flow et statistiques.'**
  String get privateProfileInfoOff;

  /// No description provided for @hideReadingHours.
  ///
  /// In fr, this message translates to:
  /// **'⏱️ Masquer les heures de lecture'**
  String get hideReadingHours;

  /// No description provided for @readingHoursHidden.
  ///
  /// In fr, this message translates to:
  /// **'Tes heures de lecture sont cachées'**
  String get readingHoursHidden;

  /// No description provided for @readingHoursVisible.
  ///
  /// In fr, this message translates to:
  /// **'Tes heures de lecture sont visibles'**
  String get readingHoursVisible;

  /// No description provided for @readingHoursInfo.
  ///
  /// In fr, this message translates to:
  /// **'Les autres utilisateurs ne verront pas ton temps de lecture total.'**
  String get readingHoursInfo;

  /// No description provided for @profilePrivateEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Profil privé activé. Seuls tes amis verront tes statistiques.'**
  String get profilePrivateEnabled;

  /// No description provided for @profilePublicEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Profil public activé. Tout le monde peut voir tes statistiques.'**
  String get profilePublicEnabled;

  /// No description provided for @readingHoursHiddenSnack.
  ///
  /// In fr, this message translates to:
  /// **'Heures de lecture masquées.'**
  String get readingHoursHiddenSnack;

  /// No description provided for @readingHoursVisibleSnack.
  ///
  /// In fr, this message translates to:
  /// **'Heures de lecture visibles.'**
  String get readingHoursVisibleSnack;

  /// No description provided for @readingSection.
  ///
  /// In fr, this message translates to:
  /// **'Lecture'**
  String get readingSection;

  /// No description provided for @editReadingGoal.
  ///
  /// In fr, this message translates to:
  /// **'🎯 Modifier l\'objectif de lecture'**
  String get editReadingGoal;

  /// No description provided for @flowNotifications.
  ///
  /// In fr, this message translates to:
  /// **'🔔 Notifications de flow'**
  String get flowNotifications;

  /// No description provided for @kindleSection.
  ///
  /// In fr, this message translates to:
  /// **'Kindle'**
  String get kindleSection;

  /// No description provided for @resyncKindle.
  ///
  /// In fr, this message translates to:
  /// **'📚 Resynchroniser Kindle'**
  String get resyncKindle;

  /// No description provided for @connectKindle.
  ///
  /// In fr, this message translates to:
  /// **'📚 Connecter Kindle'**
  String get connectKindle;

  /// No description provided for @lastSync.
  ///
  /// In fr, this message translates to:
  /// **'✅ Dernière sync: {date}'**
  String lastSync(String date);

  /// No description provided for @autoSync.
  ///
  /// In fr, this message translates to:
  /// **'Sync automatique'**
  String get autoSync;

  /// No description provided for @kindleAutoSyncDescription.
  ///
  /// In fr, this message translates to:
  /// **'Synchronise tes livres Kindle à chaque ouverture'**
  String get kindleAutoSyncDescription;

  /// No description provided for @kindleSyncedSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Kindle synchronisé avec succès !'**
  String get kindleSyncedSuccess;

  /// No description provided for @kindleDisconnect.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecter mon Kindle'**
  String get kindleDisconnect;

  /// No description provided for @kindleDisconnectConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecter le compte Kindle ?'**
  String get kindleDisconnectConfirmTitle;

  /// No description provided for @kindleDisconnectConfirmMessage.
  ///
  /// In fr, this message translates to:
  /// **'Tes livres déjà importés seront conservés dans ta bibliothèque LexDay. Les cookies de connexion, le cache local et tes statistiques Kindle seront supprimés.'**
  String get kindleDisconnectConfirmMessage;

  /// No description provided for @kindleDisconnectedSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Compte Kindle déconnecté'**
  String get kindleDisconnectedSuccess;

  /// No description provided for @notionSection.
  ///
  /// In fr, this message translates to:
  /// **'Notion'**
  String get notionSection;

  /// No description provided for @connectedTo.
  ///
  /// In fr, this message translates to:
  /// **'Connecté à {name}'**
  String connectedTo(String name);

  /// No description provided for @notionSheetsDescription.
  ///
  /// In fr, this message translates to:
  /// **'Tes fiches de lecture peuvent être envoyées vers Notion'**
  String get notionSheetsDescription;

  /// No description provided for @reconnect.
  ///
  /// In fr, this message translates to:
  /// **'Reconnecter'**
  String get reconnect;

  /// No description provided for @disconnect.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecter'**
  String get disconnect;

  /// No description provided for @connectNotion.
  ///
  /// In fr, this message translates to:
  /// **'📝 Connecter Notion'**
  String get connectNotion;

  /// No description provided for @notionSyncDescription.
  ///
  /// In fr, this message translates to:
  /// **'Synchronise tes fiches de lecture IA vers une base Notion'**
  String get notionSyncDescription;

  /// No description provided for @disconnectNotionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecter Notion ?'**
  String get disconnectNotionTitle;

  /// No description provided for @disconnectNotionMessage.
  ///
  /// In fr, this message translates to:
  /// **'Tes fiches déjà synchronisées resteront dans Notion.'**
  String get disconnectNotionMessage;

  /// No description provided for @notionDisconnected.
  ///
  /// In fr, this message translates to:
  /// **'Notion déconnecté'**
  String get notionDisconnected;

  /// No description provided for @appearanceSection.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get appearanceSection;

  /// No description provided for @lightTheme.
  ///
  /// In fr, this message translates to:
  /// **'🌞 Thème clair'**
  String get lightTheme;

  /// No description provided for @lightThemeActive.
  ///
  /// In fr, this message translates to:
  /// **'🌞 Thème clair (actif)'**
  String get lightThemeActive;

  /// No description provided for @darkTheme.
  ///
  /// In fr, this message translates to:
  /// **'🌙 Thème sombre'**
  String get darkTheme;

  /// No description provided for @darkThemeActive.
  ///
  /// In fr, this message translates to:
  /// **'🌙 Thème sombre (actif)'**
  String get darkThemeActive;

  /// No description provided for @systemTheme.
  ///
  /// In fr, this message translates to:
  /// **'📱 Automatique'**
  String get systemTheme;

  /// No description provided for @systemThemeActive.
  ///
  /// In fr, this message translates to:
  /// **'📱 Automatique (actif)'**
  String get systemThemeActive;

  /// No description provided for @languageSection.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get languageSection;

  /// No description provided for @frenchActive.
  ///
  /// In fr, this message translates to:
  /// **'🇫🇷 Français (actif)'**
  String get frenchActive;

  /// No description provided for @french.
  ///
  /// In fr, this message translates to:
  /// **'🇫🇷 Français'**
  String get french;

  /// No description provided for @english.
  ///
  /// In fr, this message translates to:
  /// **'🇬🇧 English'**
  String get english;

  /// No description provided for @englishActive.
  ///
  /// In fr, this message translates to:
  /// **'🇬🇧 English (active)'**
  String get englishActive;

  /// No description provided for @spanish.
  ///
  /// In fr, this message translates to:
  /// **'🇪🇸 Español'**
  String get spanish;

  /// No description provided for @spanishActive.
  ///
  /// In fr, this message translates to:
  /// **'🇪🇸 Español (activo)'**
  String get spanishActive;

  /// No description provided for @accountSection.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get accountSection;

  /// No description provided for @manageConnections.
  ///
  /// In fr, this message translates to:
  /// **'🖥️ Gérer connexions & appareils'**
  String get manageConnections;

  /// No description provided for @legalSection.
  ///
  /// In fr, this message translates to:
  /// **'Légal'**
  String get legalSection;

  /// No description provided for @termsOfService.
  ///
  /// In fr, this message translates to:
  /// **'📜 Conditions d\'utilisation'**
  String get termsOfService;

  /// No description provided for @privacyPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get privacyPolicy;

  /// No description provided for @legalNoticesItem.
  ///
  /// In fr, this message translates to:
  /// **'⚖️ Mentions légales'**
  String get legalNoticesItem;

  /// No description provided for @logoutTitle.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter ?'**
  String get logoutTitle;

  /// No description provided for @logoutMessage.
  ///
  /// In fr, this message translates to:
  /// **'Tu vas être déconnecté. Continuer ?'**
  String get logoutMessage;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirm;

  /// No description provided for @logout.
  ///
  /// In fr, this message translates to:
  /// **'❌ Se déconnecter'**
  String get logout;

  /// No description provided for @dangerZone.
  ///
  /// In fr, this message translates to:
  /// **'Zone de danger'**
  String get dangerZone;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In fr, this message translates to:
  /// **'La suppression du compte est irréversible.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteMyAccount.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get deleteMyAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ton compte ?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cette action est irréversible. Toutes tes données (livres, sessions de lecture, badges, amis, groupes) seront définitivement supprimées.'**
  String get deleteAccountMessage;

  /// No description provided for @continueButton.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continueButton;

  /// No description provided for @confirmDeletion.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la suppression'**
  String get confirmDeletion;

  /// No description provided for @typeDeleteToConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Pour confirmer, tape SUPPRIMER ci-dessous :'**
  String get typeDeleteToConfirm;

  /// No description provided for @deleteKeyword.
  ///
  /// In fr, this message translates to:
  /// **'SUPPRIMER'**
  String get deleteKeyword;

  /// No description provided for @deleteForever.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement'**
  String get deleteForever;

  /// No description provided for @errorDeletingAccount.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la suppression : {error}'**
  String errorDeletingAccount(String error);

  /// No description provided for @editNameTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le nom'**
  String get editNameTitle;

  /// No description provided for @displayName.
  ///
  /// In fr, this message translates to:
  /// **'Nom d\'affichage'**
  String get displayName;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @nameMinLength.
  ///
  /// In fr, this message translates to:
  /// **'Le nom doit contenir au moins 2 caractères'**
  String get nameMinLength;

  /// No description provided for @nameMaxLength.
  ///
  /// In fr, this message translates to:
  /// **'Le nom ne doit pas dépasser 50 caractères'**
  String get nameMaxLength;

  /// No description provided for @nameUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Nom mis à jour!'**
  String get nameUpdated;

  /// No description provided for @takePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans la galerie'**
  String get chooseFromGallery;

  /// No description provided for @imageTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'Image trop grande. Taille maximum: 5MB'**
  String get imageTooLarge;

  /// No description provided for @unsupportedFormat.
  ///
  /// In fr, this message translates to:
  /// **'Format non supporté. Utilisez JPG, PNG ou WebP'**
  String get unsupportedFormat;

  /// No description provided for @notConnected.
  ///
  /// In fr, this message translates to:
  /// **'Non connecté'**
  String get notConnected;

  /// No description provided for @profilePictureUpdated.
  ///
  /// In fr, this message translates to:
  /// **'✅ Photo de profil mise à jour!'**
  String get profilePictureUpdated;

  /// No description provided for @timeAgoMinutes.
  ///
  /// In fr, this message translates to:
  /// **'il y a {minutes} min'**
  String timeAgoMinutes(int minutes);

  /// No description provided for @timeAgoHours.
  ///
  /// In fr, this message translates to:
  /// **'il y a {hours}h'**
  String timeAgoHours(int hours);

  /// No description provided for @timeAgoDays.
  ///
  /// In fr, this message translates to:
  /// **'il y a {days}j'**
  String timeAgoDays(int days);

  /// No description provided for @libraryEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Votre bibliothèque est vide'**
  String get libraryEmpty;

  /// No description provided for @sessionAbandoned.
  ///
  /// In fr, this message translates to:
  /// **'Session abandonnée'**
  String get sessionAbandoned;

  /// No description provided for @muse.
  ///
  /// In fr, this message translates to:
  /// **'💡 Muse'**
  String get muse;

  /// No description provided for @newBook.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau livre'**
  String get newBook;

  /// No description provided for @myLibraryFab.
  ///
  /// In fr, this message translates to:
  /// **'Ma bibliothèque'**
  String get myLibraryFab;

  /// No description provided for @searchEllipsis.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher...'**
  String get searchEllipsis;

  /// No description provided for @noBookFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre trouvé'**
  String get noBookFound;

  /// No description provided for @abandonSessionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner la session'**
  String get abandonSessionTitle;

  /// No description provided for @abandonSessionMessage.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment abandonner cette session de lecture ?'**
  String get abandonSessionMessage;

  /// No description provided for @no.
  ///
  /// In fr, this message translates to:
  /// **'Non'**
  String get no;

  /// No description provided for @yes.
  ///
  /// In fr, this message translates to:
  /// **'Oui'**
  String get yes;

  /// No description provided for @leaveSessionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter la session'**
  String get leaveSessionTitle;

  /// No description provided for @leaveSessionMessage.
  ///
  /// In fr, this message translates to:
  /// **'La session reste active. Vous pourrez la terminer plus tard.'**
  String get leaveSessionMessage;

  /// No description provided for @stay.
  ///
  /// In fr, this message translates to:
  /// **'Rester'**
  String get stay;

  /// No description provided for @leave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter'**
  String get leave;

  /// No description provided for @sessionInProgress.
  ///
  /// In fr, this message translates to:
  /// **'SESSION EN COURS'**
  String get sessionInProgress;

  /// No description provided for @cancelSessionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la session'**
  String get cancelSessionTitle;

  /// No description provided for @cancelSessionMessage.
  ///
  /// In fr, this message translates to:
  /// **'Êtes-vous sûr de vouloir annuler cette session de lecture ?'**
  String get cancelSessionMessage;

  /// No description provided for @errorCapture.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la capture: {error}'**
  String errorCapture(String error);

  /// No description provided for @errorGoogleBooks.
  ///
  /// In fr, this message translates to:
  /// **'Erreur recherche Google Books'**
  String get errorGoogleBooks;

  /// No description provided for @termsOfServiceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get termsOfServiceTitle;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get privacyPolicyTitle;

  /// No description provided for @legalNoticesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mentions légales'**
  String get legalNoticesTitle;

  /// No description provided for @iAcceptTerms.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte les conditions'**
  String get iAcceptTerms;

  /// No description provided for @sessionDuration.
  ///
  /// In fr, this message translates to:
  /// **'DURÉE DE SESSION'**
  String get sessionDuration;

  /// No description provided for @startPage.
  ///
  /// In fr, this message translates to:
  /// **'Page de départ'**
  String get startPage;

  /// No description provided for @streakLabel.
  ///
  /// In fr, this message translates to:
  /// **'Série'**
  String get streakLabel;

  /// No description provided for @streakDays.
  ///
  /// In fr, this message translates to:
  /// **'{days} jours'**
  String streakDays(int days);

  /// No description provided for @endSessionSlide.
  ///
  /// In fr, this message translates to:
  /// **'Terminer la session'**
  String get endSessionSlide;

  /// No description provided for @abandonButton.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner'**
  String get abandonButton;

  /// Bandeau affiché quelques secondes après un démarrage en un tap
  ///
  /// In fr, this message translates to:
  /// **'Lecture de {title}, p. {page}'**
  String quickStartBanner(String title, int page);

  /// No description provided for @quickStartChange.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get quickStartChange;

  /// No description provided for @newAnnotation.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle annotation'**
  String get newAnnotation;

  /// No description provided for @annotationText.
  ///
  /// In fr, this message translates to:
  /// **'Texte'**
  String get annotationText;

  /// No description provided for @annotationPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo'**
  String get annotationPhoto;

  /// No description provided for @annotationVoice.
  ///
  /// In fr, this message translates to:
  /// **'Vocal'**
  String get annotationVoice;

  /// No description provided for @retakePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre la photo'**
  String get retakePhoto;

  /// No description provided for @extractingText.
  ///
  /// In fr, this message translates to:
  /// **'Extraction du texte...'**
  String get extractingText;

  /// No description provided for @micPermissionRequired.
  ///
  /// In fr, this message translates to:
  /// **'Permission microphone requise'**
  String get micPermissionRequired;

  /// No description provided for @tapToRecord.
  ///
  /// In fr, this message translates to:
  /// **'Appuyez pour enregistrer'**
  String get tapToRecord;

  /// No description provided for @recordingInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement en cours...'**
  String get recordingInProgress;

  /// No description provided for @retakeRecording.
  ///
  /// In fr, this message translates to:
  /// **'Refaire'**
  String get retakeRecording;

  /// No description provided for @transcriptionInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Transcription en cours...'**
  String get transcriptionInProgress;

  /// No description provided for @hintExtractedText.
  ///
  /// In fr, this message translates to:
  /// **'Texte extrait (modifiable)...'**
  String get hintExtractedText;

  /// No description provided for @hintTranscription.
  ///
  /// In fr, this message translates to:
  /// **'Transcription (modifiable)...'**
  String get hintTranscription;

  /// No description provided for @hintAnnotation.
  ///
  /// In fr, this message translates to:
  /// **'Notez votre pensée, une citation...'**
  String get hintAnnotation;

  /// No description provided for @voiceAnnotationSaved.
  ///
  /// In fr, this message translates to:
  /// **'Annotation vocale sauvegardée !'**
  String get voiceAnnotationSaved;

  /// No description provided for @annotationSaved.
  ///
  /// In fr, this message translates to:
  /// **'Annotation sauvegardée !'**
  String get annotationSaved;

  /// No description provided for @transcribing.
  ///
  /// In fr, this message translates to:
  /// **'Transcription...'**
  String get transcribing;

  /// No description provided for @pageHint.
  ///
  /// In fr, this message translates to:
  /// **'Page'**
  String get pageHint;

  /// No description provided for @errorSelection.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la sélection: {error}'**
  String errorSelection(String error);

  /// No description provided for @pageNotDetected.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de page non détecté. Saisissez-le manuellement.'**
  String get pageNotDetected;

  /// No description provided for @pageNotDetectedManual.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de page non détecté. Vous pouvez le saisir manuellement ci-dessous.'**
  String get pageNotDetectedManual;

  /// No description provided for @endPageBeforeStartDetailed.
  ///
  /// In fr, this message translates to:
  /// **'La page de fin ({endPage}) ne peut pas être avant la page de début ({startPage}).'**
  String endPageBeforeStartDetailed(int endPage, int startPage);

  /// No description provided for @ocrError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur OCR: {error}'**
  String ocrError(String error);

  /// No description provided for @invalidPageNumber.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir un numéro de page valide.'**
  String get invalidPageNumber;

  /// No description provided for @captureOrEnterPage.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez capturer une photo ou saisir un numéro de page.'**
  String get captureOrEnterPage;

  /// No description provided for @endPageBeforeStart.
  ///
  /// In fr, this message translates to:
  /// **'La page de fin ne peut pas être avant la page de début.'**
  String get endPageBeforeStart;

  /// No description provided for @finishBookTitle.
  ///
  /// In fr, this message translates to:
  /// **'Terminer le livre'**
  String get finishBookTitle;

  /// No description provided for @finishBookConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Félicitations! Avez-vous terminé ce livre ?'**
  String get finishBookConfirm;

  /// No description provided for @yesFinished.
  ///
  /// In fr, this message translates to:
  /// **'Oui, terminé!'**
  String get yesFinished;

  /// No description provided for @endReading.
  ///
  /// In fr, this message translates to:
  /// **'Terminer la lecture'**
  String get endReading;

  /// No description provided for @currentSession.
  ///
  /// In fr, this message translates to:
  /// **'Session en cours'**
  String get currentSession;

  /// No description provided for @startedAtPage.
  ///
  /// In fr, this message translates to:
  /// **'Commencée à la page {page}'**
  String startedAtPage(int page);

  /// No description provided for @durationValue.
  ///
  /// In fr, this message translates to:
  /// **'Durée: {duration}'**
  String durationValue(String duration);

  /// No description provided for @instructions.
  ///
  /// In fr, this message translates to:
  /// **'Instructions'**
  String get instructions;

  /// No description provided for @instructionEndPhoto.
  ///
  /// In fr, this message translates to:
  /// **'1. Photographiez votre dernière page lue'**
  String get instructionEndPhoto;

  /// No description provided for @instructionEndVisible.
  ///
  /// In fr, this message translates to:
  /// **'2. Assurez-vous que le numéro est visible'**
  String get instructionEndVisible;

  /// No description provided for @instructionEndValidate.
  ///
  /// In fr, this message translates to:
  /// **'3. Validez pour enregistrer votre progression'**
  String get instructionEndValidate;

  /// No description provided for @instructionStartPhoto.
  ///
  /// In fr, this message translates to:
  /// **'1. Photographiez la page où vous commencez'**
  String get instructionStartPhoto;

  /// No description provided for @instructionStartVisible.
  ///
  /// In fr, this message translates to:
  /// **'2. Assurez-vous que le numéro de page est visible'**
  String get instructionStartVisible;

  /// No description provided for @instructionStartOcr.
  ///
  /// In fr, this message translates to:
  /// **'3. L\'OCR détectera automatiquement le numéro'**
  String get instructionStartOcr;

  /// No description provided for @takePhotoBtn.
  ///
  /// In fr, this message translates to:
  /// **'Prendre Photo'**
  String get takePhotoBtn;

  /// No description provided for @galleryBtn.
  ///
  /// In fr, this message translates to:
  /// **'Galerie'**
  String get galleryBtn;

  /// No description provided for @analyzing.
  ///
  /// In fr, this message translates to:
  /// **'Analyse en cours...'**
  String get analyzing;

  /// No description provided for @photoCaptured.
  ///
  /// In fr, this message translates to:
  /// **'Photo capturée:'**
  String get photoCaptured;

  /// No description provided for @pageCorrected.
  ///
  /// In fr, this message translates to:
  /// **'Page corrigée:'**
  String get pageCorrected;

  /// No description provided for @pageDetected.
  ///
  /// In fr, this message translates to:
  /// **'Page détectée:'**
  String get pageDetected;

  /// No description provided for @pagesReadCount.
  ///
  /// In fr, this message translates to:
  /// **'Pages lues: {count}'**
  String pagesReadCount(int count);

  /// No description provided for @correctNumber.
  ///
  /// In fr, this message translates to:
  /// **'Corriger le numéro'**
  String get correctNumber;

  /// No description provided for @pageNumberLabel.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de page'**
  String get pageNumberLabel;

  /// No description provided for @startPagePrefix.
  ///
  /// In fr, this message translates to:
  /// **'Page de début: {page}'**
  String startPagePrefix(int page);

  /// No description provided for @validate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get validate;

  /// No description provided for @orEnterManually.
  ///
  /// In fr, this message translates to:
  /// **'Ou saisissez le numéro directement:'**
  String get orEnterManually;

  /// No description provided for @startReadingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer une lecture'**
  String get startReadingTitle;

  /// No description provided for @sessionAlreadyActive.
  ///
  /// In fr, this message translates to:
  /// **'Une session est déjà en cours'**
  String get sessionAlreadyActive;

  /// No description provided for @resumeSession.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre la session'**
  String get resumeSession;

  /// No description provided for @startReadingSession.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer la session de lecture'**
  String get startReadingSession;

  /// No description provided for @congratulations.
  ///
  /// In fr, this message translates to:
  /// **'Félicitations!'**
  String get congratulations;

  /// No description provided for @bookFinishedExcl.
  ///
  /// In fr, this message translates to:
  /// **'Livre terminé!'**
  String get bookFinishedExcl;

  /// No description provided for @continueExcl.
  ///
  /// In fr, this message translates to:
  /// **'Continuer!'**
  String get continueExcl;

  /// No description provided for @flowBadgeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Badge Flow!'**
  String get flowBadgeTitle;

  /// No description provided for @consecutiveDays.
  ///
  /// In fr, this message translates to:
  /// **'{days} jour{days, plural, =1{} other{s}} consécutif{days, plural, =1{} other{s}}!'**
  String consecutiveDays(int days);

  /// No description provided for @museBookFinished.
  ///
  /// In fr, this message translates to:
  /// **'Bravo pour {title} ! Envie que Muse te conseille ta prochaine lecture ?'**
  String museBookFinished(String title);

  /// No description provided for @later.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get later;

  /// No description provided for @chatWithMuse.
  ///
  /// In fr, this message translates to:
  /// **'Discuter avec Muse'**
  String get chatWithMuse;

  /// No description provided for @defaultUser.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur'**
  String get defaultUser;

  /// No description provided for @mySessions.
  ///
  /// In fr, this message translates to:
  /// **'Mes Sessions'**
  String get mySessions;

  /// No description provided for @myStatistics.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques'**
  String get myStatistics;

  /// No description provided for @myLists.
  ///
  /// In fr, this message translates to:
  /// **'Mes Listes'**
  String get myLists;

  /// No description provided for @statistics.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques'**
  String get statistics;

  /// No description provided for @readingStatistics.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques de lecture'**
  String get readingStatistics;

  /// No description provided for @featureComingSoon.
  ///
  /// In fr, this message translates to:
  /// **'Fonctionnalité à venir'**
  String get featureComingSoon;

  /// No description provided for @cannotAddBook.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ajouter ce livre'**
  String get cannotAddBook;

  /// No description provided for @titleAuthorPagesRequired.
  ///
  /// In fr, this message translates to:
  /// **'Titre, auteur et pages requis'**
  String get titleAuthorPagesRequired;

  /// No description provided for @bookAdded.
  ///
  /// In fr, this message translates to:
  /// **'Livre ajouté'**
  String get bookAdded;

  /// No description provided for @errorAdding.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de l\'ajout'**
  String get errorAdding;

  /// No description provided for @addBookTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un livre'**
  String get addBookTitle;

  /// No description provided for @googleBooksSearchTitle.
  ///
  /// In fr, this message translates to:
  /// **'Recherche Google Books'**
  String get googleBooksSearchTitle;

  /// No description provided for @titleAuthorIsbn.
  ///
  /// In fr, this message translates to:
  /// **'Titre, auteur ou ISBN'**
  String get titleAuthorIsbn;

  /// No description provided for @noTitleDefault.
  ///
  /// In fr, this message translates to:
  /// **'Sans titre'**
  String get noTitleDefault;

  /// No description provided for @addButton.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get addButton;

  /// No description provided for @manualAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajout manuel'**
  String get manualAdd;

  /// No description provided for @titleHint.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get titleHint;

  /// No description provided for @authorHint.
  ///
  /// In fr, this message translates to:
  /// **'Auteur'**
  String get authorHint;

  /// No description provided for @totalPages.
  ///
  /// In fr, this message translates to:
  /// **'Pages totales'**
  String get totalPages;

  /// No description provided for @activeSessionDialogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Session en cours'**
  String get activeSessionDialogTitle;

  /// No description provided for @activeSessionDialogMessage.
  ///
  /// In fr, this message translates to:
  /// **'Une session de lecture est déjà en cours pour ce livre.'**
  String get activeSessionDialogMessage;

  /// No description provided for @pageAtNumber.
  ///
  /// In fr, this message translates to:
  /// **'Page {page}'**
  String pageAtNumber(int page);

  /// No description provided for @whatDoYouWant.
  ///
  /// In fr, this message translates to:
  /// **'Que voulez-vous faire ?'**
  String get whatDoYouWant;

  /// No description provided for @resume.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre'**
  String get resume;

  /// No description provided for @sessionCompleted.
  ///
  /// In fr, this message translates to:
  /// **'SESSION TERMINÉE'**
  String get sessionCompleted;

  /// No description provided for @sessionCompletedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Session terminée !'**
  String get sessionCompletedTitle;

  /// No description provided for @myReadingDefault.
  ///
  /// In fr, this message translates to:
  /// **'Ma lecture'**
  String get myReadingDefault;

  /// No description provided for @durationStatLabel.
  ///
  /// In fr, this message translates to:
  /// **'durée'**
  String get durationStatLabel;

  /// No description provided for @pagesReadStatLabel.
  ///
  /// In fr, this message translates to:
  /// **'pages lues'**
  String get pagesReadStatLabel;

  /// No description provided for @streakStatLabel.
  ///
  /// In fr, this message translates to:
  /// **'série'**
  String get streakStatLabel;

  /// No description provided for @streakDaysShort.
  ///
  /// In fr, this message translates to:
  /// **'{days} j.'**
  String streakDaysShort(int days);

  /// No description provided for @readingPace.
  ///
  /// In fr, this message translates to:
  /// **'Rythme de lecture'**
  String get readingPace;

  /// No description provided for @avgTimePerPage.
  ///
  /// In fr, this message translates to:
  /// **'Temps moyen par page'**
  String get avgTimePerPage;

  /// No description provided for @estimatedBookEnd.
  ///
  /// In fr, this message translates to:
  /// **'Fin estimée du livre'**
  String get estimatedBookEnd;

  /// No description provided for @vsYourAverage.
  ///
  /// In fr, this message translates to:
  /// **'vs. ta moyenne'**
  String get vsYourAverage;

  /// No description provided for @fasterPercent.
  ///
  /// In fr, this message translates to:
  /// **'+{percent}% plus rapide'**
  String fasterPercent(int percent);

  /// No description provided for @slowerPercent.
  ///
  /// In fr, this message translates to:
  /// **'{percent}% plus lent'**
  String slowerPercent(int percent);

  /// No description provided for @withinAverage.
  ///
  /// In fr, this message translates to:
  /// **'Dans ta moyenne'**
  String get withinAverage;

  /// No description provided for @sessionInsights.
  ///
  /// In fr, this message translates to:
  /// **'Insights de la session'**
  String get sessionInsights;

  /// No description provided for @viewFullReport.
  ///
  /// In fr, this message translates to:
  /// **'✨ Voir le bilan complet'**
  String get viewFullReport;

  /// No description provided for @paceAndTrends.
  ///
  /// In fr, this message translates to:
  /// **'Rythme, tendances, estimation de fin et plus'**
  String get paceAndTrends;

  /// No description provided for @tryPremium.
  ///
  /// In fr, this message translates to:
  /// **'Essayer'**
  String get tryPremium;

  /// No description provided for @shareSession.
  ///
  /// In fr, this message translates to:
  /// **'Partager la session'**
  String get shareSession;

  /// No description provided for @hideSession.
  ///
  /// In fr, this message translates to:
  /// **'Masquer cette session'**
  String get hideSession;

  /// No description provided for @sessionHiddenFromRankings.
  ///
  /// In fr, this message translates to:
  /// **'Session masquée des classements'**
  String get sessionHiddenFromRankings;

  /// No description provided for @errorHidingSession.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors du masquage'**
  String get errorHidingSession;

  /// No description provided for @skip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get skip;

  /// No description provided for @nPages.
  ///
  /// In fr, this message translates to:
  /// **'{count} pages'**
  String nPages(int count);

  /// No description provided for @bookCompletedHeader.
  ///
  /// In fr, this message translates to:
  /// **'LIVRE TERMINÉ'**
  String get bookCompletedHeader;

  /// No description provided for @bookCompletedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Livre terminé !'**
  String get bookCompletedTitle;

  /// No description provided for @congratsFinished.
  ///
  /// In fr, this message translates to:
  /// **'Félicitations, tu as terminé'**
  String get congratsFinished;

  /// No description provided for @completed.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get completed;

  /// No description provided for @ofReading.
  ///
  /// In fr, this message translates to:
  /// **'de lecture'**
  String get ofReading;

  /// No description provided for @sessions.
  ///
  /// In fr, this message translates to:
  /// **'sessions'**
  String get sessions;

  /// No description provided for @readingDaysCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} jours de lecture'**
  String readingDaysCount(int count);

  /// No description provided for @bookReport.
  ///
  /// In fr, this message translates to:
  /// **'Bilan du livre'**
  String get bookReport;

  /// No description provided for @avgPace.
  ///
  /// In fr, this message translates to:
  /// **'Rythme moyen'**
  String get avgPace;

  /// No description provided for @preferredSlot.
  ///
  /// In fr, this message translates to:
  /// **'Créneau préféré'**
  String get preferredSlot;

  /// No description provided for @bestSession.
  ///
  /// In fr, this message translates to:
  /// **'Meilleure session'**
  String get bestSession;

  /// No description provided for @readingRegularity.
  ///
  /// In fr, this message translates to:
  /// **'Régularité de lecture'**
  String get readingRegularity;

  /// No description provided for @morningSlot.
  ///
  /// In fr, this message translates to:
  /// **'Matin (6h–12h)'**
  String get morningSlot;

  /// No description provided for @afternoonSlot.
  ///
  /// In fr, this message translates to:
  /// **'Après-midi (12h–18h)'**
  String get afternoonSlot;

  /// No description provided for @eveningSlot.
  ///
  /// In fr, this message translates to:
  /// **'Soir (18h–22h)'**
  String get eveningSlot;

  /// No description provided for @nightSlot.
  ///
  /// In fr, this message translates to:
  /// **'Nuit (22h–6h)'**
  String get nightSlot;

  /// No description provided for @unknownSlot.
  ///
  /// In fr, this message translates to:
  /// **'Inconnu'**
  String get unknownSlot;

  /// No description provided for @pagesInDuration.
  ///
  /// In fr, this message translates to:
  /// **'{pages} pages en {duration}'**
  String pagesInDuration(int pages, String duration);

  /// No description provided for @daysPerWeek.
  ///
  /// In fr, this message translates to:
  /// **'{count} j/sem'**
  String daysPerWeek(String count);

  /// No description provided for @unlockedBadges.
  ///
  /// In fr, this message translates to:
  /// **'Badges débloqués'**
  String get unlockedBadges;

  /// No description provided for @share.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get share;

  /// No description provided for @backToHome.
  ///
  /// In fr, this message translates to:
  /// **'Retour à l\'accueil'**
  String get backToHome;

  /// No description provided for @paceAndSlots.
  ///
  /// In fr, this message translates to:
  /// **'Rythme, créneaux, régularité et plus'**
  String get paceAndSlots;

  /// No description provided for @clubSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'communauté'**
  String get clubSubtitle;

  /// No description provided for @readingClubs.
  ///
  /// In fr, this message translates to:
  /// **'Clubs de lecture'**
  String get readingClubs;

  /// No description provided for @readingClub.
  ///
  /// In fr, this message translates to:
  /// **'Club de lecture'**
  String get readingClub;

  /// No description provided for @myClubs.
  ///
  /// In fr, this message translates to:
  /// **'Mes clubs'**
  String get myClubs;

  /// No description provided for @myGroups.
  ///
  /// In fr, this message translates to:
  /// **'Mes groupes'**
  String get myGroups;

  /// No description provided for @discover.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir'**
  String get discover;

  /// No description provided for @discoverReadersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir des lecteurs'**
  String get discoverReadersTitle;

  /// No description provided for @discoverReadersSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Trouve des profils qui te ressemblent'**
  String get discoverReadersSubtitle;

  /// No description provided for @createClub.
  ///
  /// In fr, this message translates to:
  /// **'Créer un Club'**
  String get createClub;

  /// No description provided for @noGroups.
  ///
  /// In fr, this message translates to:
  /// **'Aucun groupe'**
  String get noGroups;

  /// No description provided for @createOrJoinGroup.
  ///
  /// In fr, this message translates to:
  /// **'Créez ou rejoignez un groupe de lecture'**
  String get createOrJoinGroup;

  /// No description provided for @noPublicGroups.
  ///
  /// In fr, this message translates to:
  /// **'Aucun groupe public'**
  String get noPublicGroups;

  /// No description provided for @beFirstToCreate.
  ///
  /// In fr, this message translates to:
  /// **'Soyez le premier à créer un groupe public !'**
  String get beFirstToCreate;

  /// No description provided for @privateTag.
  ///
  /// In fr, this message translates to:
  /// **'Privé'**
  String get privateTag;

  /// No description provided for @adminTag.
  ///
  /// In fr, this message translates to:
  /// **'Admin'**
  String get adminTag;

  /// No description provided for @memberCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} membre{count, plural, =1{} other{s}}'**
  String memberCount(int count);

  /// No description provided for @byCreator.
  ///
  /// In fr, this message translates to:
  /// **'par {name}'**
  String byCreator(String name);

  /// No description provided for @limitReached.
  ///
  /// In fr, this message translates to:
  /// **'Limite atteinte'**
  String get limitReached;

  /// No description provided for @groupLimitMessage.
  ///
  /// In fr, this message translates to:
  /// **'Tu as atteint la limite de {max} clubs de lecture. Passe à Premium pour en rejoindre autant que tu veux !'**
  String groupLimitMessage(int max);

  /// No description provided for @becomePremium.
  ///
  /// In fr, this message translates to:
  /// **'Devenir Premium'**
  String get becomePremium;

  /// No description provided for @leaveGroupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter le groupe ?'**
  String get leaveGroupTitle;

  /// No description provided for @leaveGroupMessage.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment quitter ce groupe ?'**
  String get leaveGroupMessage;

  /// No description provided for @leftGroup.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez quitté le groupe'**
  String get leftGroup;

  /// No description provided for @groupNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Groupe introuvable'**
  String get groupNotFound;

  /// No description provided for @members.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get members;

  /// No description provided for @activities.
  ///
  /// In fr, this message translates to:
  /// **'Activités'**
  String get activities;

  /// No description provided for @activeChallenges.
  ///
  /// In fr, this message translates to:
  /// **'Défis actifs'**
  String get activeChallenges;

  /// No description provided for @createChallenge.
  ///
  /// In fr, this message translates to:
  /// **'Créer un défi'**
  String get createChallenge;

  /// No description provided for @noChallengeActive.
  ///
  /// In fr, this message translates to:
  /// **'Aucun défi actif'**
  String get noChallengeActive;

  /// No description provided for @groupActivities.
  ///
  /// In fr, this message translates to:
  /// **'Activités du groupe'**
  String get groupActivities;

  /// No description provided for @noActivity.
  ///
  /// In fr, this message translates to:
  /// **'Aucune activité'**
  String get noActivity;

  /// No description provided for @activitiesWillAppear.
  ///
  /// In fr, this message translates to:
  /// **'Les activités des membres apparaîtront ici'**
  String get activitiesWillAppear;

  /// No description provided for @readPagesOf.
  ///
  /// In fr, this message translates to:
  /// **'a lu {pages} pages de \"{title}\"'**
  String readPagesOf(int pages, String title);

  /// No description provided for @finishedBook.
  ///
  /// In fr, this message translates to:
  /// **'a terminé \"{title}\" 🎉'**
  String finishedBook(String title);

  /// No description provided for @joinedGroup.
  ///
  /// In fr, this message translates to:
  /// **'a rejoint le groupe'**
  String get joinedGroup;

  /// No description provided for @recommendsBook.
  ///
  /// In fr, this message translates to:
  /// **'recommande \"{title}\"'**
  String recommendsBook(String title);

  /// No description provided for @unknownActivity.
  ///
  /// In fr, this message translates to:
  /// **'activité inconnue'**
  String get unknownActivity;

  /// No description provided for @justNow.
  ///
  /// In fr, this message translates to:
  /// **'À l\'instant'**
  String get justNow;

  /// No description provided for @createGroupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer un groupe'**
  String get createGroupTitle;

  /// No description provided for @addPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo'**
  String get addPhoto;

  /// No description provided for @groupNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nom du groupe *'**
  String get groupNameRequired;

  /// No description provided for @groupNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Club des lecteurs SF'**
  String get groupNameHint;

  /// No description provided for @nameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le nom est requis'**
  String get nameRequired;

  /// No description provided for @descriptionOptional.
  ///
  /// In fr, this message translates to:
  /// **'Description (optionnel)'**
  String get descriptionOptional;

  /// No description provided for @describeGroup.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez votre groupe de lecture...'**
  String get describeGroup;

  /// No description provided for @privateGroup.
  ///
  /// In fr, this message translates to:
  /// **'Groupe privé'**
  String get privateGroup;

  /// No description provided for @inviteOnly.
  ///
  /// In fr, this message translates to:
  /// **'Uniquement accessible sur invitation'**
  String get inviteOnly;

  /// No description provided for @visibleToAll.
  ///
  /// In fr, this message translates to:
  /// **'Visible par tous les utilisateurs'**
  String get visibleToAll;

  /// No description provided for @creatorAdminInfo.
  ///
  /// In fr, this message translates to:
  /// **'En tant que créateur, vous serez automatiquement administrateur du groupe et pourrez inviter d\'autres membres.'**
  String get creatorAdminInfo;

  /// No description provided for @createGroup.
  ///
  /// In fr, this message translates to:
  /// **'Créer le groupe'**
  String get createGroup;

  /// No description provided for @groupCreated.
  ///
  /// In fr, this message translates to:
  /// **'Groupe créé avec succès!'**
  String get groupCreated;

  /// No description provided for @allFriendsInGroup.
  ///
  /// In fr, this message translates to:
  /// **'Tous vos amis sont déjà membres du groupe'**
  String get allFriendsInGroup;

  /// No description provided for @inviteFriend.
  ///
  /// In fr, this message translates to:
  /// **'Inviter un ami'**
  String get inviteFriend;

  /// No description provided for @invitationSent.
  ///
  /// In fr, this message translates to:
  /// **'✅ Invitation envoyée à {name}'**
  String invitationSent(String name);

  /// No description provided for @roleUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Rôle de {name} mis à jour'**
  String roleUpdated(String name);

  /// No description provided for @removeFromGroupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer du groupe ?'**
  String get removeFromGroupTitle;

  /// No description provided for @removeFromGroupMessage.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous retirer {name} du groupe ?'**
  String removeFromGroupMessage(String name);

  /// No description provided for @removeButton.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get removeButton;

  /// No description provided for @memberRemoved.
  ///
  /// In fr, this message translates to:
  /// **'{name} a été retiré du groupe'**
  String memberRemoved(String name);

  /// No description provided for @demoteToMember.
  ///
  /// In fr, this message translates to:
  /// **'Rétrograder en membre'**
  String get demoteToMember;

  /// No description provided for @promoteAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Promouvoir admin'**
  String get promoteAdmin;

  /// No description provided for @removeFromGroup.
  ///
  /// In fr, this message translates to:
  /// **'Retirer du groupe'**
  String get removeFromGroup;

  /// No description provided for @membersCount.
  ///
  /// In fr, this message translates to:
  /// **'Membres ({count})'**
  String membersCount(int count);

  /// No description provided for @noMembers.
  ///
  /// In fr, this message translates to:
  /// **'Aucun membre'**
  String get noMembers;

  /// No description provided for @youTag.
  ///
  /// In fr, this message translates to:
  /// **'Vous'**
  String get youTag;

  /// No description provided for @administrator.
  ///
  /// In fr, this message translates to:
  /// **'Administrateur'**
  String get administrator;

  /// No description provided for @memberRole.
  ///
  /// In fr, this message translates to:
  /// **'Membre'**
  String get memberRole;

  /// No description provided for @photoUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Photo mise à jour'**
  String get photoUpdated;

  /// No description provided for @changesSaved.
  ///
  /// In fr, this message translates to:
  /// **'Modifications enregistrées'**
  String get changesSaved;

  /// No description provided for @deleteGroupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le groupe ?'**
  String get deleteGroupTitle;

  /// No description provided for @deleteGroupMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cette action est irréversible. Tous les membres seront retirés et les données du groupe seront perdues.'**
  String get deleteGroupMessage;

  /// No description provided for @deleteButton.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get deleteButton;

  /// No description provided for @confirmDeleteGroupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la suppression'**
  String get confirmDeleteGroupTitle;

  /// No description provided for @confirmDeleteGroupMessage.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment supprimer \"{name}\" définitivement ?'**
  String confirmDeleteGroupMessage(String name);

  /// No description provided for @groupDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Groupe supprimé'**
  String get groupDeleted;

  /// No description provided for @currentReading.
  ///
  /// In fr, this message translates to:
  /// **'Lecture du moment'**
  String get currentReading;

  /// No description provided for @noCurrentReading.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre en cours'**
  String get noCurrentReading;

  /// No description provided for @setCurrentReading.
  ///
  /// In fr, this message translates to:
  /// **'Définir la lecture du groupe'**
  String get setCurrentReading;

  /// No description provided for @inviteMembers.
  ///
  /// In fr, this message translates to:
  /// **'Inviter des membres'**
  String get inviteMembers;

  /// No description provided for @changeImage.
  ///
  /// In fr, this message translates to:
  /// **'Changer l\'image'**
  String get changeImage;

  /// No description provided for @groupSettings.
  ///
  /// In fr, this message translates to:
  /// **'Réglages du groupe'**
  String get groupSettings;

  /// No description provided for @groupPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo du groupe'**
  String get groupPhoto;

  /// No description provided for @information.
  ///
  /// In fr, this message translates to:
  /// **'Informations'**
  String get information;

  /// No description provided for @description.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @visibility.
  ///
  /// In fr, this message translates to:
  /// **'Visibilité'**
  String get visibility;

  /// No description provided for @publicGroup.
  ///
  /// In fr, this message translates to:
  /// **'Groupe public'**
  String get publicGroup;

  /// No description provided for @saveChanges.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer les modifications'**
  String get saveChanges;

  /// No description provided for @manageMembers.
  ///
  /// In fr, this message translates to:
  /// **'Gérer les membres'**
  String get manageMembers;

  /// No description provided for @manageMembersSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Voir, inviter et gérer les rôles'**
  String get manageMembersSubtitle;

  /// No description provided for @deleteChallengeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le défi ?'**
  String get deleteChallengeTitle;

  /// No description provided for @deleteChallengeMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cette action est irréversible.'**
  String get deleteChallengeMessage;

  /// No description provided for @challengeDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Défi supprimé'**
  String get challengeDeleted;

  /// No description provided for @expired.
  ///
  /// In fr, this message translates to:
  /// **'Expiré'**
  String get expired;

  /// No description provided for @daysRemaining.
  ///
  /// In fr, this message translates to:
  /// **'{days}j restants'**
  String daysRemaining(int days);

  /// No description provided for @hoursRemaining.
  ///
  /// In fr, this message translates to:
  /// **'{hours}h restantes'**
  String hoursRemaining(int hours);

  /// No description provided for @minutesRemaining.
  ///
  /// In fr, this message translates to:
  /// **'{minutes}min restantes'**
  String minutesRemaining(int minutes);

  /// No description provided for @readABook.
  ///
  /// In fr, this message translates to:
  /// **'Lire un livre'**
  String get readABook;

  /// No description provided for @pagesToRead.
  ///
  /// In fr, this message translates to:
  /// **'{count} pages à lire'**
  String pagesToRead(int count);

  /// No description provided for @dailyChallenge.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min/jour pendant {days} jours'**
  String dailyChallenge(int minutes, int days);

  /// No description provided for @challengeDetail.
  ///
  /// In fr, this message translates to:
  /// **'Détail du défi'**
  String get challengeDetail;

  /// No description provided for @leaveChallenge.
  ///
  /// In fr, this message translates to:
  /// **'Quitter le défi'**
  String get leaveChallenge;

  /// No description provided for @joinChallenge.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre le défi'**
  String get joinChallenge;

  /// No description provided for @leftChallenge.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez quitté le défi'**
  String get leftChallenge;

  /// No description provided for @joinedChallenge.
  ///
  /// In fr, this message translates to:
  /// **'Vous participez au défi !'**
  String get joinedChallenge;

  /// No description provided for @participantsCount.
  ///
  /// In fr, this message translates to:
  /// **'Participants ({count})'**
  String participantsCount(int count);

  /// No description provided for @noParticipants.
  ///
  /// In fr, this message translates to:
  /// **'Aucun participant'**
  String get noParticipants;

  /// No description provided for @challengeCompleted.
  ///
  /// In fr, this message translates to:
  /// **'Terminé !'**
  String get challengeCompleted;

  /// No description provided for @challengeInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours...'**
  String get challengeInProgress;

  /// No description provided for @progressPages.
  ///
  /// In fr, this message translates to:
  /// **'{progress} / {target} pages'**
  String progressPages(int progress, int target);

  /// No description provided for @progressDays.
  ///
  /// In fr, this message translates to:
  /// **'{progress} / {target} jours'**
  String progressDays(int progress, int target);

  /// No description provided for @myProgress.
  ///
  /// In fr, this message translates to:
  /// **'Ma progression'**
  String get myProgress;

  /// No description provided for @completedTag.
  ///
  /// In fr, this message translates to:
  /// **'Complété'**
  String get completedTag;

  /// No description provided for @newChallenge.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau défi'**
  String get newChallenge;

  /// No description provided for @challengeType.
  ///
  /// In fr, this message translates to:
  /// **'Type de défi'**
  String get challengeType;

  /// No description provided for @challengeTitleRequired.
  ///
  /// In fr, this message translates to:
  /// **'Titre du défi *'**
  String get challengeTitleRequired;

  /// No description provided for @challengeTitleHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Marathon de lecture'**
  String get challengeTitleHint;

  /// No description provided for @titleRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le titre est requis'**
  String get titleRequired;

  /// No description provided for @startDate.
  ///
  /// In fr, this message translates to:
  /// **'Date de début'**
  String get startDate;

  /// No description provided for @startsOn.
  ///
  /// In fr, this message translates to:
  /// **'Commence le'**
  String get startsOn;

  /// No description provided for @startsToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get startsToday;

  /// No description provided for @upcoming.
  ///
  /// In fr, this message translates to:
  /// **'À venir'**
  String get upcoming;

  /// No description provided for @daysUntilStart.
  ///
  /// In fr, this message translates to:
  /// **'Dans {days}j'**
  String daysUntilStart(int days);

  /// No description provided for @challengeStartNotifTitle.
  ///
  /// In fr, this message translates to:
  /// **'Le défi commence aujourd\'hui !'**
  String get challengeStartNotifTitle;

  /// No description provided for @deadline.
  ///
  /// In fr, this message translates to:
  /// **'Date limite'**
  String get deadline;

  /// No description provided for @createChallengeBtn.
  ///
  /// In fr, this message translates to:
  /// **'Créer le défi'**
  String get createChallengeBtn;

  /// No description provided for @challengeCreated.
  ///
  /// In fr, this message translates to:
  /// **'Défi créé !'**
  String get challengeCreated;

  /// No description provided for @pagesType.
  ///
  /// In fr, this message translates to:
  /// **'Pages'**
  String get pagesType;

  /// No description provided for @bookType.
  ///
  /// In fr, this message translates to:
  /// **'Livre'**
  String get bookType;

  /// No description provided for @dailyType.
  ///
  /// In fr, this message translates to:
  /// **'Quotidien'**
  String get dailyType;

  /// No description provided for @bookToRead.
  ///
  /// In fr, this message translates to:
  /// **'Livre à lire'**
  String get bookToRead;

  /// No description provided for @goalLabel.
  ///
  /// In fr, this message translates to:
  /// **'Objectif'**
  String get goalLabel;

  /// No description provided for @pagesCountRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de pages *'**
  String get pagesCountRequired;

  /// No description provided for @pagesCountHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 200'**
  String get pagesCountHint;

  /// No description provided for @pagesUnit.
  ///
  /// In fr, this message translates to:
  /// **'pages'**
  String get pagesUnit;

  /// No description provided for @required.
  ///
  /// In fr, this message translates to:
  /// **'Requis'**
  String get required;

  /// No description provided for @invalidNumber.
  ///
  /// In fr, this message translates to:
  /// **'Nombre invalide'**
  String get invalidNumber;

  /// No description provided for @dailyGoal.
  ///
  /// In fr, this message translates to:
  /// **'Objectif quotidien'**
  String get dailyGoal;

  /// No description provided for @dailyMinutesRequired.
  ///
  /// In fr, this message translates to:
  /// **'Minutes de lecture par jour *'**
  String get dailyMinutesRequired;

  /// No description provided for @dailyMinutesHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 30'**
  String get dailyMinutesHint;

  /// No description provided for @minPerDay.
  ///
  /// In fr, this message translates to:
  /// **'min/jour'**
  String get minPerDay;

  /// No description provided for @daysCountRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de jours *'**
  String get daysCountRequired;

  /// No description provided for @daysCountHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 7'**
  String get daysCountHint;

  /// No description provided for @daysUnit.
  ///
  /// In fr, this message translates to:
  /// **'jours'**
  String get daysUnit;

  /// No description provided for @oneWeek.
  ///
  /// In fr, this message translates to:
  /// **'1 sem.'**
  String get oneWeek;

  /// No description provided for @twoWeeks.
  ///
  /// In fr, this message translates to:
  /// **'2 sem.'**
  String get twoWeeks;

  /// No description provided for @oneMonth.
  ///
  /// In fr, this message translates to:
  /// **'1 mois'**
  String get oneMonth;

  /// No description provided for @expiresOn.
  ///
  /// In fr, this message translates to:
  /// **'Expire le'**
  String get expiresOn;

  /// No description provided for @chooseBook.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un livre'**
  String get chooseBook;

  /// No description provided for @searchBookHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un livre...'**
  String get searchBookHint;

  /// No description provided for @noResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get noResult;

  /// No description provided for @selectBookPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner un livre'**
  String get selectBookPrompt;

  /// No description provided for @readBookTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lire \"{title}\"'**
  String readBookTitle(String title);

  /// No description provided for @privateProfileLabel.
  ///
  /// In fr, this message translates to:
  /// **'Profil privé'**
  String get privateProfileLabel;

  /// No description provided for @privateProfileMessage.
  ///
  /// In fr, this message translates to:
  /// **'Ce profil est privé. Ajoutez {name} en ami pour voir ses statistiques.'**
  String privateProfileMessage(String name);

  /// No description provided for @books.
  ///
  /// In fr, this message translates to:
  /// **'Livres'**
  String get books;

  /// No description provided for @viewFullProfile.
  ///
  /// In fr, this message translates to:
  /// **'Voir le profil complet'**
  String get viewFullProfile;

  /// No description provided for @followLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter cet ami'**
  String get followLabel;

  /// No description provided for @pagesLabel.
  ///
  /// In fr, this message translates to:
  /// **'Pages'**
  String get pagesLabel;

  /// No description provided for @readingLabel.
  ///
  /// In fr, this message translates to:
  /// **'Lecture'**
  String get readingLabel;

  /// No description provided for @flowLabel.
  ///
  /// In fr, this message translates to:
  /// **'Flow'**
  String get flowLabel;

  /// No description provided for @recentActivity.
  ///
  /// In fr, this message translates to:
  /// **'Activité récente'**
  String get recentActivity;

  /// No description provided for @noRecentActivity.
  ///
  /// In fr, this message translates to:
  /// **'Aucune activité récente'**
  String get noRecentActivity;

  /// No description provided for @theirBadges.
  ///
  /// In fr, this message translates to:
  /// **'Ses badges'**
  String get theirBadges;

  /// No description provided for @theirBooks.
  ///
  /// In fr, this message translates to:
  /// **'Ses lectures'**
  String get theirBooks;

  /// No description provided for @finishedBooksSection.
  ///
  /// In fr, this message translates to:
  /// **'Terminés'**
  String get finishedBooksSection;

  /// No description provided for @noBooksYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre pour le moment'**
  String get noBooksYet;

  /// No description provided for @removeFriend.
  ///
  /// In fr, this message translates to:
  /// **'Retirer des amis'**
  String get removeFriend;

  /// No description provided for @cancelRequest.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la demande'**
  String get cancelRequest;

  /// No description provided for @addFriend.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter en ami'**
  String get addFriend;

  /// No description provided for @removeFriendTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer cet ami ?'**
  String get removeFriendTitle;

  /// No description provided for @removeFriendMessage.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous retirer {name} de vos amis ?'**
  String removeFriendMessage(String name);

  /// No description provided for @requestSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée'**
  String get requestSent;

  /// No description provided for @requestCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Demande annulée'**
  String get requestCancelled;

  /// No description provided for @friendRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Ami retiré'**
  String get friendRemoved;

  /// No description provided for @today.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get yesterday;

  /// No description provided for @daysAgo.
  ///
  /// In fr, this message translates to:
  /// **'Il y a {days} jours'**
  String daysAgo(int days);

  /// No description provided for @myFriends.
  ///
  /// In fr, this message translates to:
  /// **'Mes amis'**
  String get myFriends;

  /// No description provided for @findFriends.
  ///
  /// In fr, this message translates to:
  /// **'Trouver des amis'**
  String get findFriends;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @noFriendFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun ami trouvé'**
  String get noFriendFound;

  /// No description provided for @addFriendsToSeeActivityMessage.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez des amis pour voir leur activité !'**
  String get addFriendsToSeeActivityMessage;

  /// No description provided for @friendRemovedSnack.
  ///
  /// In fr, this message translates to:
  /// **'Ami retiré'**
  String get friendRemovedSnack;

  /// No description provided for @cannotRemoveFriend.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de retirer cet ami: {error}'**
  String cannotRemoveFriend(String error);

  /// No description provided for @searchLabel.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get searchLabel;

  /// No description provided for @friends.
  ///
  /// In fr, this message translates to:
  /// **'Amis'**
  String get friends;

  /// No description provided for @groups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get groups;

  /// No description provided for @searchByName.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher par nom'**
  String get searchByName;

  /// No description provided for @groupName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du groupe'**
  String get groupName;

  /// No description provided for @inviteToRead.
  ///
  /// In fr, this message translates to:
  /// **'Invite tes amis à lire'**
  String get inviteToRead;

  /// No description provided for @shareWhatYouRead.
  ///
  /// In fr, this message translates to:
  /// **'Partage ce que tu lis en ce moment'**
  String get shareWhatYouRead;

  /// No description provided for @typeMin2Chars.
  ///
  /// In fr, this message translates to:
  /// **'Tape au moins 2 caractères pour chercher'**
  String get typeMin2Chars;

  /// No description provided for @invitationSentShort.
  ///
  /// In fr, this message translates to:
  /// **'Invitation envoyée'**
  String get invitationSentShort;

  /// No description provided for @cannotAddFriend.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ajouter cet ami'**
  String get cannotAddFriend;

  /// No description provided for @cannotCancelRequest.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'annuler la demande'**
  String get cannotCancelRequest;

  /// No description provided for @relationAlreadyExists.
  ///
  /// In fr, this message translates to:
  /// **'Relation déjà {status}'**
  String relationAlreadyExists(String status);

  /// No description provided for @invalidUser.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur invalide'**
  String get invalidUser;

  /// No description provided for @connectToAddFriend.
  ///
  /// In fr, this message translates to:
  /// **'Connecte-toi pour ajouter un ami'**
  String get connectToAddFriend;

  /// No description provided for @errorDuringSearch.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la recherche'**
  String get errorDuringSearch;

  /// No description provided for @firstSessionBravo.
  ///
  /// In fr, this message translates to:
  /// **'Bravo pour ta première\nsession de lecture !'**
  String get firstSessionBravo;

  /// No description provided for @friendsReadToo.
  ///
  /// In fr, this message translates to:
  /// **'Tes amis lisent aussi.\nAjoute-les pour voir leur activité !'**
  String get friendsReadToo;

  /// No description provided for @findMyFriends.
  ///
  /// In fr, this message translates to:
  /// **'Trouver mes amis'**
  String get findMyFriends;

  /// No description provided for @searchingContacts.
  ///
  /// In fr, this message translates to:
  /// **'Recherche de tes amis...'**
  String get searchingContacts;

  /// No description provided for @noContactOnLexDay.
  ///
  /// In fr, this message translates to:
  /// **'Aucun contact n\'utilise encore LexDay'**
  String get noContactOnLexDay;

  /// No description provided for @friendsFoundOnLexDay.
  ///
  /// In fr, this message translates to:
  /// **'{count} ami{count, plural, =1{} other{s}} trouvé{count, plural, =1{} other{s}} sur LexDay'**
  String friendsFoundOnLexDay(int count);

  /// No description provided for @inviteFriendsToJoin.
  ///
  /// In fr, this message translates to:
  /// **'Invite tes amis à rejoindre LexDay !'**
  String get inviteFriendsToJoin;

  /// No description provided for @sent.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé'**
  String get sent;

  /// No description provided for @contactsAccessDenied.
  ///
  /// In fr, this message translates to:
  /// **'Accès aux contacts refusé'**
  String get contactsAccessDenied;

  /// No description provided for @cannotAccessContacts.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'accéder aux contacts'**
  String get cannotAccessContacts;

  /// No description provided for @authorizeContactsSettings.
  ///
  /// In fr, this message translates to:
  /// **'Pour trouver tes amis, autorise l\'accès aux contacts dans les réglages.'**
  String get authorizeContactsSettings;

  /// No description provided for @errorOccurredRetryLater.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue. Réessaie plus tard.'**
  String get errorOccurredRetryLater;

  /// No description provided for @openSettings.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les réglages'**
  String get openSettings;

  /// No description provided for @findContactsFriends.
  ///
  /// In fr, this message translates to:
  /// **'Trouver des amis'**
  String get findContactsFriends;

  /// No description provided for @searchingYourContacts.
  ///
  /// In fr, this message translates to:
  /// **'Recherche dans tes contacts...'**
  String get searchingYourContacts;

  /// No description provided for @noContactFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun contact trouvé'**
  String get noContactFound;

  /// No description provided for @contactsNotOnLexDay.
  ///
  /// In fr, this message translates to:
  /// **'Tes contacts ne semblent pas encore utiliser LexDay.'**
  String get contactsNotOnLexDay;

  /// No description provided for @alreadyOnLexDay.
  ///
  /// In fr, this message translates to:
  /// **'Déjà sur LexDay'**
  String get alreadyOnLexDay;

  /// No description provided for @inviteToLexDay.
  ///
  /// In fr, this message translates to:
  /// **'Inviter sur LexDay'**
  String get inviteToLexDay;

  /// No description provided for @invited.
  ///
  /// In fr, this message translates to:
  /// **'Invité'**
  String get invited;

  /// No description provided for @invite.
  ///
  /// In fr, this message translates to:
  /// **'Inviter'**
  String get invite;

  /// No description provided for @authorizeContacts.
  ///
  /// In fr, this message translates to:
  /// **'Pour trouver tes amis, autorise l\'accès à tes contacts.'**
  String get authorizeContacts;

  /// No description provided for @cannotAccessContactsRetry.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'accéder à tes contacts. Réessaie plus tard.'**
  String get cannotAccessContactsRetry;

  /// No description provided for @badgeUnlockedByFriend.
  ///
  /// In fr, this message translates to:
  /// **'a débloqué un badge'**
  String get badgeUnlockedByFriend;

  /// No description provided for @timeAgoRecently.
  ///
  /// In fr, this message translates to:
  /// **'Récemment'**
  String get timeAgoRecently;

  /// No description provided for @onboardingAddBookTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quel livre lis-tu en ce moment ?'**
  String get onboardingAddBookTitle;

  /// No description provided for @onboardingAddBookSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Scanne sa couverture ou recherche-le par titre pour commencer'**
  String get onboardingAddBookSubtitle;

  /// No description provided for @onboardingSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Titre ou auteur...'**
  String get onboardingSearchHint;

  /// No description provided for @onboardingBooksAddedHeader.
  ///
  /// In fr, this message translates to:
  /// **'Livres ajoutés'**
  String get onboardingBooksAddedHeader;

  /// No description provided for @onboardingBooksAddedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} livre{count, plural, =1{} other{s}} ajouté{count, plural, =1{} other{s}}'**
  String onboardingBooksAddedCount(int count);

  /// No description provided for @feedFindFriendsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lis avec tes amis !'**
  String get feedFindFriendsTitle;

  /// No description provided for @feedFindFriendsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute des amis pour découvrir leurs lectures\net partager tes sessions avec eux'**
  String get feedFindFriendsSubtitle;

  /// No description provided for @feedEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton feed est vide'**
  String get feedEmptyTitle;

  /// No description provided for @feedEmptySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Invite des amis pour le remplir !'**
  String get feedEmptySubtitle;

  /// No description provided for @feedOrSearchFriends.
  ///
  /// In fr, this message translates to:
  /// **'Ou cherche des amis sur LexDay'**
  String get feedOrSearchFriends;

  /// No description provided for @feedShareLink.
  ///
  /// In fr, this message translates to:
  /// **'Partager le lien'**
  String get feedShareLink;

  /// No description provided for @feedPeopleYouMayKnow.
  ///
  /// In fr, this message translates to:
  /// **'Tu pourrais connaître'**
  String get feedPeopleYouMayKnow;

  /// No description provided for @feedRequestPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get feedRequestPending;

  /// No description provided for @feedReadersToDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Lecteurs à découvrir'**
  String get feedReadersToDiscover;

  /// No description provided for @feedTrendingBooksTitle.
  ///
  /// In fr, this message translates to:
  /// **'Top livres du moment'**
  String get feedTrendingBooksTitle;

  /// No description provided for @feedListsCuratedBy.
  ///
  /// In fr, this message translates to:
  /// **'Sélections curatées par lexday'**
  String get feedListsCuratedBy;

  /// No description provided for @feedSeeAllArrow.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout →'**
  String get feedSeeAllArrow;

  /// No description provided for @feedSeeAllListsArrow.
  ///
  /// In fr, this message translates to:
  /// **'Voir toutes\nles listes →'**
  String get feedSeeAllListsArrow;

  /// No description provided for @feedDiscoverCommunity.
  ///
  /// In fr, this message translates to:
  /// **'Découvre la communauté'**
  String get feedDiscoverCommunity;

  /// No description provided for @feedActiveReadersTitle.
  ///
  /// In fr, this message translates to:
  /// **'En train de lire'**
  String get feedActiveReadersTitle;

  /// No description provided for @feedLiveBadge.
  ///
  /// In fr, this message translates to:
  /// **'EN DIRECT'**
  String get feedLiveBadge;

  /// No description provided for @feedSinceMinutes.
  ///
  /// In fr, this message translates to:
  /// **'Depuis {minutes}min'**
  String feedSinceMinutes(int minutes);

  /// No description provided for @feedSinceHours.
  ///
  /// In fr, this message translates to:
  /// **'Depuis {hours}h'**
  String feedSinceHours(int hours);

  /// No description provided for @feedPageOfTotal.
  ///
  /// In fr, this message translates to:
  /// **'Page {current} / {total}'**
  String feedPageOfTotal(int current, int total);

  /// No description provided for @feedBookFinishedShout.
  ///
  /// In fr, this message translates to:
  /// **'LIVRE TERMINÉ'**
  String get feedBookFinishedShout;

  /// No description provided for @statsPeriodAllTime.
  ///
  /// In fr, this message translates to:
  /// **'Toujours'**
  String get statsPeriodAllTime;

  /// No description provided for @statsHeroWeekEyebrow.
  ///
  /// In fr, this message translates to:
  /// **'VOTRE SEMAINE'**
  String get statsHeroWeekEyebrow;

  /// No description provided for @statsHeroMonthEyebrow.
  ///
  /// In fr, this message translates to:
  /// **'VOTRE MOIS'**
  String get statsHeroMonthEyebrow;

  /// No description provided for @statsHeroYearEyebrow.
  ///
  /// In fr, this message translates to:
  /// **'VOTRE ANNÉE EN LECTURE'**
  String get statsHeroYearEyebrow;

  /// No description provided for @statsHeroAllTimeEyebrow.
  ///
  /// In fr, this message translates to:
  /// **'VOTRE BIBLIOTHÈQUE'**
  String get statsHeroAllTimeEyebrow;

  /// No description provided for @statsHeroWeekSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'pages, cette semaine'**
  String get statsHeroWeekSubtitle;

  /// No description provided for @statsHeroMonthSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'pages, ce mois'**
  String get statsHeroMonthSubtitle;

  /// No description provided for @statsHeroYearSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'pages, depuis janvier'**
  String get statsHeroYearSubtitle;

  /// No description provided for @statsHeroAllTimeSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'pages, depuis votre première session'**
  String get statsHeroAllTimeSubtitle;

  /// No description provided for @statsHeadlineDefault.
  ///
  /// In fr, this message translates to:
  /// **'Vos lectures, mois après mois'**
  String get statsHeadlineDefault;

  /// No description provided for @statsHeadlinePeakMonth.
  ///
  /// In fr, this message translates to:
  /// **'{month} reste votre mois le plus dense'**
  String statsHeadlinePeakMonth(String month);

  /// No description provided for @statsHeadlineLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui compose votre bibliothèque'**
  String get statsHeadlineLibrary;

  /// No description provided for @statsHeadlineTopGenre.
  ///
  /// In fr, this message translates to:
  /// **'{genre} reste votre boussole'**
  String statsHeadlineTopGenre(String genre);

  /// No description provided for @statsNoDataYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de données'**
  String get statsNoDataYet;

  /// No description provided for @statsGenreOne.
  ///
  /// In fr, this message translates to:
  /// **'GENRE'**
  String get statsGenreOne;

  /// No description provided for @statsGenreMany.
  ///
  /// In fr, this message translates to:
  /// **'GENRES'**
  String get statsGenreMany;

  /// No description provided for @statsYourBadges.
  ///
  /// In fr, this message translates to:
  /// **'Tes badges'**
  String get statsYourBadges;

  /// No description provided for @statsNoBadgeUnlocked.
  ///
  /// In fr, this message translates to:
  /// **'Aucun badge débloqué'**
  String get statsNoBadgeUnlocked;

  /// No description provided for @statsPersonalRecords.
  ///
  /// In fr, this message translates to:
  /// **'Records personnels'**
  String get statsPersonalRecords;

  /// No description provided for @statsRecordLongestSession.
  ///
  /// In fr, this message translates to:
  /// **'Plus longue session'**
  String get statsRecordLongestSession;

  /// No description provided for @statsRecordBestFlow.
  ///
  /// In fr, this message translates to:
  /// **'Meilleur flow'**
  String get statsRecordBestFlow;

  /// No description provided for @statsRecordPagesRead.
  ///
  /// In fr, this message translates to:
  /// **'Pages lues'**
  String get statsRecordPagesRead;

  /// No description provided for @statsRecordBooksFinished.
  ///
  /// In fr, this message translates to:
  /// **'Livres terminés'**
  String get statsRecordBooksFinished;

  /// No description provided for @statsRecordSessions.
  ///
  /// In fr, this message translates to:
  /// **'Sessions'**
  String get statsRecordSessions;

  /// No description provided for @statsRecordReadingHours.
  ///
  /// In fr, this message translates to:
  /// **'Heures de lecture'**
  String get statsRecordReadingHours;

  /// No description provided for @statsDaysShort.
  ///
  /// In fr, this message translates to:
  /// **'{days}j'**
  String statsDaysShort(int days);

  /// No description provided for @statsSlotMorning.
  ///
  /// In fr, this message translates to:
  /// **'Matin'**
  String get statsSlotMorning;

  /// No description provided for @statsSlotNoon.
  ///
  /// In fr, this message translates to:
  /// **'Midi'**
  String get statsSlotNoon;

  /// No description provided for @statsSlotEvening.
  ///
  /// In fr, this message translates to:
  /// **'Soir'**
  String get statsSlotEvening;

  /// No description provided for @statsSlotNight.
  ///
  /// In fr, this message translates to:
  /// **'Nuit'**
  String get statsSlotNight;

  /// No description provided for @purchasePending.
  ///
  /// In fr, this message translates to:
  /// **'Achat annulé ou non confirmé pour l\'instant. Si tu as été débité, ton accès Premium s\'activera dès la confirmation du store — tu peux aussi toucher « Restaurer mes achats ».'**
  String get purchasePending;

  /// No description provided for @purchaseFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'achat n\'a pas pu aboutir. Vérifie ta connexion et ton moyen de paiement, puis réessaie.'**
  String get purchaseFailed;

  /// No description provided for @errorOccurred.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue'**
  String get errorOccurred;

  /// No description provided for @shareInviteToLexDay.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins-moi sur LexDay pour suivre nos lectures ensemble ! Télécharge l\'app : https://apps.apple.com/fr/app/lexday/id6760492023'**
  String get shareInviteToLexDay;

  /// No description provided for @friendRequests.
  ///
  /// In fr, this message translates to:
  /// **'Demandes d\'amis'**
  String get friendRequests;

  /// No description provided for @cannotGetRequests.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de récupérer les demandes'**
  String get cannotGetRequests;

  /// No description provided for @friendAdded.
  ///
  /// In fr, this message translates to:
  /// **'Ami ajouté'**
  String get friendAdded;

  /// No description provided for @requestDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Demande refusée'**
  String get requestDeclined;

  /// No description provided for @actionImpossible.
  ///
  /// In fr, this message translates to:
  /// **'Action impossible'**
  String get actionImpossible;

  /// No description provided for @noRequest.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande'**
  String get noRequest;

  /// No description provided for @museGreeting.
  ///
  /// In fr, this message translates to:
  /// **'Salut, je suis Muse, ta conseillère lecture. Qu\'as-tu envie de lire ?'**
  String get museGreeting;

  /// No description provided for @museRecommendNovel.
  ///
  /// In fr, this message translates to:
  /// **'Recommande-moi un roman'**
  String get museRecommendNovel;

  /// No description provided for @museSimilarBook.
  ///
  /// In fr, this message translates to:
  /// **'Un livre similaire à mon dernier'**
  String get museSimilarBook;

  /// No description provided for @museClassic.
  ///
  /// In fr, this message translates to:
  /// **'Un classique à découvrir'**
  String get museClassic;

  /// No description provided for @museGiftChip.
  ///
  /// In fr, this message translates to:
  /// **'🎁 Un livre à offrir'**
  String get museGiftChip;

  /// No description provided for @museFollowLessKnown.
  ///
  /// In fr, this message translates to:
  /// **'Des pistes moins connues'**
  String get museFollowLessKnown;

  /// No description provided for @museFollowShorter.
  ///
  /// In fr, this message translates to:
  /// **'Plus court, moins de 250 pages'**
  String get museFollowShorter;

  /// No description provided for @museAlreadyRead.
  ///
  /// In fr, this message translates to:
  /// **'Déjà lu'**
  String get museAlreadyRead;

  /// No description provided for @museNotForMe.
  ///
  /// In fr, this message translates to:
  /// **'Pas pour moi'**
  String get museNotForMe;

  /// No description provided for @museFeedbackNoted.
  ///
  /// In fr, this message translates to:
  /// **'Noté, je ne te le reproposerai pas.'**
  String get museFeedbackNoted;

  /// No description provided for @museFollowSameAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Un autre livre du même auteur'**
  String get museFollowSameAuthor;

  /// No description provided for @museStarterAfterReading.
  ///
  /// In fr, this message translates to:
  /// **'Je lis « {title} », que lire ensuite ?'**
  String museStarterAfterReading(String title);

  /// No description provided for @museStarterLikeFinished.
  ///
  /// In fr, this message translates to:
  /// **'Quelque chose dans l\'esprit de « {title} »'**
  String museStarterLikeFinished(String title);

  /// No description provided for @recoLimitedHint.
  ///
  /// In fr, this message translates to:
  /// **'Tes recommandations IA gratuites du mois sont épuisées : voici les dernières générées.'**
  String get recoLimitedHint;

  /// No description provided for @museGiftPrefill.
  ///
  /// In fr, this message translates to:
  /// **'Quel livre pourrais-je offrir à '**
  String get museGiftPrefill;

  /// No description provided for @museAssistantLabel.
  ///
  /// In fr, this message translates to:
  /// **'Assistant littéraire'**
  String get museAssistantLabel;

  /// No description provided for @museHeroSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Un livre, une question, une envie…'**
  String get museHeroSubtitle;

  /// No description provided for @museComposerHint.
  ///
  /// In fr, this message translates to:
  /// **'Que cherches-tu aujourd\'hui ?'**
  String get museComposerHint;

  /// No description provided for @museComposerSubhint.
  ///
  /// In fr, this message translates to:
  /// **'Titre, auteur, question…'**
  String get museComposerSubhint;

  /// No description provided for @museModeChat.
  ///
  /// In fr, this message translates to:
  /// **'Discuter'**
  String get museModeChat;

  /// No description provided for @museModeSearch.
  ///
  /// In fr, this message translates to:
  /// **'Chercher un livre'**
  String get museModeSearch;

  /// No description provided for @museChipFavorite.
  ///
  /// In fr, this message translates to:
  /// **'Coup de cœur du moment'**
  String get museChipFavorite;

  /// No description provided for @museFavoritePrompt.
  ///
  /// In fr, this message translates to:
  /// **'Quel est ton coup de cœur du moment ?'**
  String get museFavoritePrompt;

  /// No description provided for @museSectionRecent.
  ///
  /// In fr, this message translates to:
  /// **'Récente'**
  String get museSectionRecent;

  /// No description provided for @museSectionConversations.
  ///
  /// In fr, this message translates to:
  /// **'Conversations'**
  String get museSectionConversations;

  /// No description provided for @museSeeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir'**
  String get museSeeAll;

  /// No description provided for @museContinueConversation.
  ///
  /// In fr, this message translates to:
  /// **'Continuer la conversation'**
  String get museContinueConversation;

  /// No description provided for @museSearchPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Je cherche un livre : {query}'**
  String museSearchPrefix(String query);

  /// No description provided for @freeMessagesUsed.
  ///
  /// In fr, this message translates to:
  /// **'Tu as utilisé tes {max} messages gratuits ce mois-ci'**
  String freeMessagesUsed(int max);

  /// No description provided for @subscribeForUnlimited.
  ///
  /// In fr, this message translates to:
  /// **'Abonne-toi pour discuter sans limite avec Muse !'**
  String get subscribeForUnlimited;

  /// No description provided for @discoverSubscription.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir l\'abonnement'**
  String get discoverSubscription;

  /// No description provided for @askRecommendation.
  ///
  /// In fr, this message translates to:
  /// **'Demande une recommandation...'**
  String get askRecommendation;

  /// No description provided for @cannotLoadBook.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger le livre : {error}'**
  String cannotLoadBook(String error);

  /// No description provided for @inBookstore.
  ///
  /// In fr, this message translates to:
  /// **'En librairie'**
  String get inBookstore;

  /// No description provided for @findNearMe.
  ///
  /// In fr, this message translates to:
  /// **'Trouver près de moi'**
  String get findNearMe;

  /// No description provided for @enableLocationSettings.
  ///
  /// In fr, this message translates to:
  /// **'Activez la localisation dans les réglages'**
  String get enableLocationSettings;

  /// No description provided for @locationAccessRequired.
  ///
  /// In fr, this message translates to:
  /// **'Accès à la localisation requis'**
  String get locationAccessRequired;

  /// No description provided for @addToList.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à une liste'**
  String get addToList;

  /// No description provided for @addToThisList.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à la liste'**
  String get addToThisList;

  /// No description provided for @addToMyLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à ma bibliothèque'**
  String get addToMyLibrary;

  /// No description provided for @seeAllAuthorBooks.
  ///
  /// In fr, this message translates to:
  /// **'Voir tous ses livres'**
  String get seeAllAuthorBooks;

  /// No description provided for @noPersonalList.
  ///
  /// In fr, this message translates to:
  /// **'Aucune liste personnelle.'**
  String get noPersonalList;

  /// No description provided for @createNewList.
  ///
  /// In fr, this message translates to:
  /// **'Créer une nouvelle liste'**
  String get createNewList;

  /// No description provided for @addedToList.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté à \"{title}\"'**
  String addedToList(String title);

  /// No description provided for @deleteConversation.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la conversation'**
  String get deleteConversation;

  /// No description provided for @deleteConversationConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Es-tu sûr de vouloir supprimer cette conversation ?'**
  String get deleteConversationConfirm;

  /// No description provided for @unlimitedChatbot.
  ///
  /// In fr, this message translates to:
  /// **'Utilisation illimitée du chatbot, abonnez-vous'**
  String get unlimitedChatbot;

  /// No description provided for @messagesUsedCount.
  ///
  /// In fr, this message translates to:
  /// **'{used}/{max} messages utilisés ce mois-ci'**
  String messagesUsedCount(int used, int max);

  /// No description provided for @noConversation.
  ///
  /// In fr, this message translates to:
  /// **'Aucune conversation'**
  String get noConversation;

  /// No description provided for @startConversationMuse.
  ///
  /// In fr, this message translates to:
  /// **'Démarre une conversation avec Muse pour obtenir des recommandations de livres personnalisées.'**
  String get startConversationMuse;

  /// No description provided for @newConversation.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle conversation'**
  String get newConversation;

  /// No description provided for @readingLists.
  ///
  /// In fr, this message translates to:
  /// **'Listes de lecture'**
  String get readingLists;

  /// No description provided for @nBooks.
  ///
  /// In fr, this message translates to:
  /// **'{count} livres'**
  String nBooks(int count);

  /// No description provided for @nReaders.
  ///
  /// In fr, this message translates to:
  /// **'{count} lecteur{count, plural, =1{} other{s}}'**
  String nReaders(int count);

  /// No description provided for @nRead.
  ///
  /// In fr, this message translates to:
  /// **'{read}/{total} lus'**
  String nRead(int read, int total);

  /// No description provided for @deleteListTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette liste ?'**
  String get deleteListTitle;

  /// No description provided for @deleteListMessage.
  ///
  /// In fr, this message translates to:
  /// **'La liste \"{title}\" sera définitivement supprimée.'**
  String deleteListMessage(String title);

  /// No description provided for @editButton.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get editButton;

  /// No description provided for @addBookToList.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un livre'**
  String get addBookToList;

  /// No description provided for @noBooksInList.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre dans cette liste'**
  String get noBooksInList;

  /// No description provided for @addBooksFromLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute des livres depuis ta bibliothèque ou en recherchant un titre.'**
  String get addBooksFromLibrary;

  /// No description provided for @removeBookTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer ce livre ?'**
  String get removeBookTitle;

  /// No description provided for @removeBookMessage.
  ///
  /// In fr, this message translates to:
  /// **'Retirer \"{title}\" de cette liste ?'**
  String removeBookMessage(String title);

  /// No description provided for @removeFromLibraryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer de ma bibliothèque ?'**
  String get removeFromLibraryTitle;

  /// No description provided for @removeFromLibraryMessage.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer \"{title}\" définitivement de ta bibliothèque ?'**
  String removeFromLibraryMessage(String title);

  /// No description provided for @removeFromLibraryAction.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get removeFromLibraryAction;

  /// No description provided for @bookRemovedFromLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Livre supprimé de ta bibliothèque'**
  String get bookRemovedFromLibrary;

  /// No description provided for @myListsSection.
  ///
  /// In fr, this message translates to:
  /// **'Mes listes'**
  String get myListsSection;

  /// No description provided for @savedLists.
  ///
  /// In fr, this message translates to:
  /// **'Listes sauvegardées'**
  String get savedLists;

  /// No description provided for @noList.
  ///
  /// In fr, this message translates to:
  /// **'Aucune liste'**
  String get noList;

  /// No description provided for @createListCta.
  ///
  /// In fr, this message translates to:
  /// **'Crée ta propre liste de lecture ou découvre nos sélections curatées.'**
  String get createListCta;

  /// No description provided for @createList.
  ///
  /// In fr, this message translates to:
  /// **'Créer une liste'**
  String get createList;

  /// No description provided for @listLimitMessage.
  ///
  /// In fr, this message translates to:
  /// **'Tu as atteint la limite de {max} listes de lecture. Passe à Premium pour en créer autant que tu veux !'**
  String listLimitMessage(int max);

  /// No description provided for @ok.
  ///
  /// In fr, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @goPremium.
  ///
  /// In fr, this message translates to:
  /// **'Passer Premium'**
  String get goPremium;

  /// No description provided for @editList.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la liste'**
  String get editList;

  /// No description provided for @newList.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle liste'**
  String get newList;

  /// No description provided for @listName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la liste'**
  String get listName;

  /// No description provided for @listNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : Livres à lire cet été'**
  String get listNameHint;

  /// No description provided for @iconLabel.
  ///
  /// In fr, this message translates to:
  /// **'Icône'**
  String get iconLabel;

  /// No description provided for @colorLabel.
  ///
  /// In fr, this message translates to:
  /// **'Couleur'**
  String get colorLabel;

  /// No description provided for @createListBtn.
  ///
  /// In fr, this message translates to:
  /// **'Créer la liste'**
  String get createListBtn;

  /// No description provided for @defaultListName.
  ///
  /// In fr, this message translates to:
  /// **'Ma liste'**
  String get defaultListName;

  /// No description provided for @publicList.
  ///
  /// In fr, this message translates to:
  /// **'Liste publique'**
  String get publicList;

  /// No description provided for @privateList.
  ///
  /// In fr, this message translates to:
  /// **'Liste privée'**
  String get privateList;

  /// No description provided for @publicListDescription.
  ///
  /// In fr, this message translates to:
  /// **'Visible par tes amis sur ton profil'**
  String get publicListDescription;

  /// No description provided for @privateListDescription.
  ///
  /// In fr, this message translates to:
  /// **'Visible uniquement par toi'**
  String get privateListDescription;

  /// No description provided for @listShareMakePublicTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rendre la liste publique ?'**
  String get listShareMakePublicTitle;

  /// No description provided for @listShareMakePublicMessage.
  ///
  /// In fr, this message translates to:
  /// **'Pour partager « {title} », la liste doit être publique. Toute personne avec le lien pourra la voir.'**
  String listShareMakePublicMessage(String title);

  /// No description provided for @makePublicButton.
  ///
  /// In fr, this message translates to:
  /// **'Rendre publique'**
  String get makePublicButton;

  /// No description provided for @listShareLinkOption.
  ///
  /// In fr, this message translates to:
  /// **'Partager le lien'**
  String get listShareLinkOption;

  /// No description provided for @listShareLinkSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Page web consultable sans l\'app'**
  String get listShareLinkSubtitle;

  /// No description provided for @listShareImageOption.
  ///
  /// In fr, this message translates to:
  /// **'Partager en image'**
  String get listShareImageOption;

  /// No description provided for @listShareImageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Une carte pour Instagram ou TikTok'**
  String get listShareImageSubtitle;

  /// No description provided for @listShareText.
  ///
  /// In fr, this message translates to:
  /// **'📚 Ma liste « {title} » sur LexDay :\n{url}'**
  String listShareText(String title, String url);

  /// No description provided for @listByOwner.
  ///
  /// In fr, this message translates to:
  /// **'Liste de {name}'**
  String listByOwner(String name);

  /// No description provided for @addBooksTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter des livres'**
  String get addBooksTitle;

  /// No description provided for @myLibraryTab.
  ///
  /// In fr, this message translates to:
  /// **'Ma bibliothèque'**
  String get myLibraryTab;

  /// No description provided for @searchTab.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get searchTab;

  /// No description provided for @emptyLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèque vide'**
  String get emptyLibrary;

  /// No description provided for @useSearchTab.
  ///
  /// In fr, this message translates to:
  /// **'Utilise l\'onglet Rechercher pour trouver et ajouter des livres.'**
  String get useSearchTab;

  /// No description provided for @filterLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Filtrer ma bibliothèque...'**
  String get filterLibrary;

  /// No description provided for @searchTitleAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un titre ou un auteur...'**
  String get searchTitleAuthor;

  /// No description provided for @tryMoreSpecific.
  ///
  /// In fr, this message translates to:
  /// **'Essaie avec un titre plus précis'**
  String get tryMoreSpecific;

  /// No description provided for @searchByTitleAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Recherche un livre par titre ou auteur'**
  String get searchByTitleAuthor;

  /// No description provided for @themePickerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Thème de couleurs'**
  String get themePickerTitle;

  /// No description provided for @themePickerSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Personnalise les couleurs de l\'app. Sage est le thème par défaut, les autres sont disponibles avec Premium.'**
  String get themePickerSubtitle;

  /// No description provided for @themePickerSettingsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Thème de couleurs'**
  String get themePickerSettingsLabel;

  /// No description provided for @noReadingSession.
  ///
  /// In fr, this message translates to:
  /// **'Aucune session de lecture'**
  String get noReadingSession;

  /// No description provided for @startSessionPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Lancez une session pour commencer !'**
  String get startSessionPrompt;

  /// No description provided for @unknownBook.
  ///
  /// In fr, this message translates to:
  /// **'Livre inconnu'**
  String get unknownBook;

  /// No description provided for @inProgressTag.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get inProgressTag;

  /// No description provided for @nPagesRead.
  ///
  /// In fr, this message translates to:
  /// **'{count} pages'**
  String nPagesRead(int count);

  /// No description provided for @thisWeek.
  ///
  /// In fr, this message translates to:
  /// **'Cette semaine'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In fr, this message translates to:
  /// **'Ce mois'**
  String get thisMonth;

  /// No description provided for @sessionTag.
  ///
  /// In fr, this message translates to:
  /// **'SESSION'**
  String get sessionTag;

  /// No description provided for @makeVisible.
  ///
  /// In fr, this message translates to:
  /// **'Rendre visible'**
  String get makeVisible;

  /// No description provided for @hideSessionBtn.
  ///
  /// In fr, this message translates to:
  /// **'Masquer la session'**
  String get hideSessionBtn;

  /// No description provided for @sessionHiddenInfo.
  ///
  /// In fr, this message translates to:
  /// **'Session masquée des classements et du feed'**
  String get sessionHiddenInfo;

  /// No description provided for @bookProgression.
  ///
  /// In fr, this message translates to:
  /// **'Progression du livre'**
  String get bookProgression;

  /// No description provided for @durationLabel.
  ///
  /// In fr, this message translates to:
  /// **'durée'**
  String get durationLabel;

  /// No description provided for @pagesReadLabel.
  ///
  /// In fr, this message translates to:
  /// **'pages lues'**
  String get pagesReadLabel;

  /// No description provided for @paceLabel.
  ///
  /// In fr, this message translates to:
  /// **'rythme'**
  String get paceLabel;

  /// No description provided for @sessionProgression.
  ///
  /// In fr, this message translates to:
  /// **'Progression de la session'**
  String get sessionProgression;

  /// No description provided for @plusPages.
  ///
  /// In fr, this message translates to:
  /// **'+{count} pages'**
  String plusPages(int count);

  /// No description provided for @startLabel.
  ///
  /// In fr, this message translates to:
  /// **'Début'**
  String get startLabel;

  /// No description provided for @endLabel.
  ///
  /// In fr, this message translates to:
  /// **'Fin'**
  String get endLabel;

  /// No description provided for @timeline.
  ///
  /// In fr, this message translates to:
  /// **'Chronologie'**
  String get timeline;

  /// No description provided for @sessionStart.
  ///
  /// In fr, this message translates to:
  /// **'début de session'**
  String get sessionStart;

  /// No description provided for @ofReadingDuration.
  ///
  /// In fr, this message translates to:
  /// **'{duration} de lecture'**
  String ofReadingDuration(String duration);

  /// No description provided for @sessionEnd.
  ///
  /// In fr, this message translates to:
  /// **'fin de session'**
  String get sessionEnd;

  /// No description provided for @unlockInsights.
  ///
  /// In fr, this message translates to:
  /// **'✨ Débloquer tes insights'**
  String get unlockInsights;

  /// No description provided for @deleteSessionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la session'**
  String get deleteSessionTitle;

  /// No description provided for @deleteSessionMessage.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment supprimer cette session de lecture ? Cette action est irréversible.'**
  String get deleteSessionMessage;

  /// No description provided for @sessionVisible.
  ///
  /// In fr, this message translates to:
  /// **'Session visible dans les classements'**
  String get sessionVisible;

  /// No description provided for @errorModifying.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la modification'**
  String get errorModifying;

  /// No description provided for @sessionTooLongBanner.
  ///
  /// In fr, this message translates to:
  /// **'Cette session dépasse 6h : elle ne compte pas dans ton flow ni tes badges, mais reste enregistrée sur ce livre. Pense à clôturer tes sessions plus tôt la prochaine fois.'**
  String get sessionTooLongBanner;

  /// No description provided for @sessionTooFastBanner.
  ///
  /// In fr, this message translates to:
  /// **'Le rythme de cette session semble trop rapide pour compter dans tes stats. Elle reste enregistrée sur ce livre.'**
  String get sessionTooFastBanner;

  /// No description provided for @surpriseSessionBanner.
  ///
  /// In fr, this message translates to:
  /// **'Session parfaite — petit bonus du jour'**
  String get surpriseSessionBanner;

  /// No description provided for @errorDeleting.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la suppression'**
  String get errorDeleting;

  /// No description provided for @endSessionError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de terminer la session pour le moment. Réessaie dans un instant.'**
  String get endSessionError;

  /// No description provided for @loadingError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de chargement'**
  String get loadingError;

  /// No description provided for @pagesReadByMonth.
  ///
  /// In fr, this message translates to:
  /// **'Pages lues par mois'**
  String get pagesReadByMonth;

  /// No description provided for @genreDistribution.
  ///
  /// In fr, this message translates to:
  /// **'Répartition des genres'**
  String get genreDistribution;

  /// No description provided for @whenDoYouRead.
  ///
  /// In fr, this message translates to:
  /// **'Quand lis-tu'**
  String get whenDoYouRead;

  /// No description provided for @favoriteSchedules.
  ///
  /// In fr, this message translates to:
  /// **'Tes horaires favoris de la semaine'**
  String get favoriteSchedules;

  /// No description provided for @yourGoals.
  ///
  /// In fr, this message translates to:
  /// **'Tes objectifs'**
  String get yourGoals;

  /// No description provided for @noGoalDefined.
  ///
  /// In fr, this message translates to:
  /// **'Aucun objectif défini'**
  String get noGoalDefined;

  /// No description provided for @defineGoals.
  ///
  /// In fr, this message translates to:
  /// **'Définir tes objectifs'**
  String get defineGoals;

  /// No description provided for @notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @readingReminders.
  ///
  /// In fr, this message translates to:
  /// **'Rappels de lecture'**
  String get readingReminders;

  /// No description provided for @remindersDescription.
  ///
  /// In fr, this message translates to:
  /// **'Reste motivé avec des rappels quotidiens pour maintenir ton flow de lecture.'**
  String get remindersDescription;

  /// No description provided for @enableNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Activer les notifications'**
  String get enableNotifications;

  /// No description provided for @receiveDailyReminders.
  ///
  /// In fr, this message translates to:
  /// **'Reçois des rappels quotidiens'**
  String get receiveDailyReminders;

  /// No description provided for @reminderDays.
  ///
  /// In fr, this message translates to:
  /// **'Jours de rappel'**
  String get reminderDays;

  /// No description provided for @whichDays.
  ///
  /// In fr, this message translates to:
  /// **'Quels jours veux-tu être notifié ?'**
  String get whichDays;

  /// No description provided for @reminderTime.
  ///
  /// In fr, this message translates to:
  /// **'Heure du rappel'**
  String get reminderTime;

  /// No description provided for @whenReminder.
  ///
  /// In fr, this message translates to:
  /// **'Quand veux-tu recevoir le rappel ?'**
  String get whenReminder;

  /// No description provided for @aboutNotifications.
  ///
  /// In fr, this message translates to:
  /// **'À propos des notifications'**
  String get aboutNotifications;

  /// No description provided for @notificationInfo.
  ///
  /// In fr, this message translates to:
  /// **'Tu recevras une notification les jours sélectionnés pour te rappeler de lire et maintenir ton flow.'**
  String get notificationInfo;

  /// No description provided for @notificationCenter.
  ///
  /// In fr, this message translates to:
  /// **'Centre de notifications'**
  String get notificationCenter;

  /// No description provided for @notificationCenterDescription.
  ///
  /// In fr, this message translates to:
  /// **'Gère tes préférences de notifications.'**
  String get notificationCenterDescription;

  /// No description provided for @friendRequestNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Demandes d\'ami'**
  String get friendRequestNotifications;

  /// No description provided for @friendRequestNotificationsDesc.
  ///
  /// In fr, this message translates to:
  /// **'Être notifié des nouvelles demandes d\'ami'**
  String get friendRequestNotificationsDesc;

  /// No description provided for @emailSection.
  ///
  /// In fr, this message translates to:
  /// **'Emails'**
  String get emailSection;

  /// No description provided for @emailSectionDescription.
  ///
  /// In fr, this message translates to:
  /// **'Choisis les notifications que tu veux recevoir par email.'**
  String get emailSectionDescription;

  /// No description provided for @friendRequestEmail.
  ///
  /// In fr, this message translates to:
  /// **'Demandes d\'ami par email'**
  String get friendRequestEmail;

  /// No description provided for @friendRequestEmailDesc.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir un email quand quelqu\'un t\'envoie une demande d\'ami'**
  String get friendRequestEmailDesc;

  /// No description provided for @commentEmail.
  ///
  /// In fr, this message translates to:
  /// **'Commentaires par email'**
  String get commentEmail;

  /// No description provided for @commentEmailDesc.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir un email quand quelqu\'un commente une de tes lectures'**
  String get commentEmailDesc;

  /// No description provided for @pushSection.
  ///
  /// In fr, this message translates to:
  /// **'Notifications push'**
  String get pushSection;

  /// No description provided for @pushSectionDescription.
  ///
  /// In fr, this message translates to:
  /// **'Notifications sur ton appareil.'**
  String get pushSectionDescription;

  /// No description provided for @settingsSaved.
  ///
  /// In fr, this message translates to:
  /// **'Préférences enregistrées'**
  String get settingsSaved;

  /// No description provided for @myGoals.
  ///
  /// In fr, this message translates to:
  /// **'Mes objectifs'**
  String get myGoals;

  /// No description provided for @goalsDescription.
  ///
  /// In fr, this message translates to:
  /// **'Personnalise tes objectifs pour rester motivé et suivre ta progression.'**
  String get goalsDescription;

  /// No description provided for @goalsSaved.
  ///
  /// In fr, this message translates to:
  /// **'Objectifs enregistrés !'**
  String get goalsSaved;

  /// No description provided for @freeGoal.
  ///
  /// In fr, this message translates to:
  /// **'Objectif libre'**
  String get freeGoal;

  /// No description provided for @selectedGoals.
  ///
  /// In fr, this message translates to:
  /// **'💡 Objectifs sélectionnés'**
  String get selectedGoals;

  /// No description provided for @goalPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Objectif :'**
  String get goalPrefix;

  /// No description provided for @saveMyGoals.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer mes objectifs'**
  String get saveMyGoals;

  /// No description provided for @goalsModifiable.
  ///
  /// In fr, this message translates to:
  /// **'Tu pourras modifier tes objectifs à tout moment'**
  String get goalsModifiable;

  /// No description provided for @upgradeToLabel.
  ///
  /// In fr, this message translates to:
  /// **'Passez à'**
  String get upgradeToLabel;

  /// No description provided for @lexdayPremium.
  ///
  /// In fr, this message translates to:
  /// **'LexDay Premium'**
  String get lexdayPremium;

  /// No description provided for @unlockPotential.
  ///
  /// In fr, this message translates to:
  /// **'Débloquez tout le potentiel de votre lecture'**
  String get unlockPotential;

  /// No description provided for @whatPremiumUnlocks.
  ///
  /// In fr, this message translates to:
  /// **'Ce que Premium débloque'**
  String get whatPremiumUnlocks;

  /// No description provided for @seeLess.
  ///
  /// In fr, this message translates to:
  /// **'Voir moins'**
  String get seeLess;

  /// No description provided for @moreFeatures.
  ///
  /// In fr, this message translates to:
  /// **'+{count} fonctionnalités'**
  String moreFeatures(int count);

  /// No description provided for @choosePlan.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un plan'**
  String get choosePlan;

  /// No description provided for @cannotLoadOffers.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les offres'**
  String get cannotLoadOffers;

  /// No description provided for @startFreeTrial.
  ///
  /// In fr, this message translates to:
  /// **'Commencer l\'essai gratuit'**
  String get startFreeTrial;

  /// No description provided for @subscribe.
  ///
  /// In fr, this message translates to:
  /// **'S\'abonner'**
  String get subscribe;

  /// No description provided for @freeTrialInfo.
  ///
  /// In fr, this message translates to:
  /// **'Essai gratuit de 7 jours. Aucun paiement immédiat.\nAnnulable à tout moment.'**
  String get freeTrialInfo;

  /// No description provided for @monthlyBillingInfo.
  ///
  /// In fr, this message translates to:
  /// **'Facturé chaque mois. Annulable à tout moment.'**
  String get monthlyBillingInfo;

  /// No description provided for @restorePurchases.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer mes achats'**
  String get restorePurchases;

  /// No description provided for @termsOfUse.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get termsOfUse;

  /// No description provided for @welcomePremium.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue dans LexDay Premium !'**
  String get welcomePremium;

  /// No description provided for @subscriptionRestored.
  ///
  /// In fr, this message translates to:
  /// **'Abonnement restauré !'**
  String get subscriptionRestored;

  /// No description provided for @noSubscriptionFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun abonnement trouvé'**
  String get noSubscriptionFound;

  /// No description provided for @featureHeader.
  ///
  /// In fr, this message translates to:
  /// **'FONCTIONNALITÉ'**
  String get featureHeader;

  /// No description provided for @freeHeader.
  ///
  /// In fr, this message translates to:
  /// **'GRATUIT'**
  String get freeHeader;

  /// No description provided for @premiumHeader.
  ///
  /// In fr, this message translates to:
  /// **'PREMIUM'**
  String get premiumHeader;

  /// No description provided for @alreadyFree.
  ///
  /// In fr, this message translates to:
  /// **'DÉJÀ INCLUS GRATUITEMENT'**
  String get alreadyFree;

  /// No description provided for @annual.
  ///
  /// In fr, this message translates to:
  /// **'Annuel'**
  String get annual;

  /// No description provided for @monthly.
  ///
  /// In fr, this message translates to:
  /// **'Mensuel'**
  String get monthly;

  /// No description provided for @yourReadingFlow.
  ///
  /// In fr, this message translates to:
  /// **'Ton flow de lecture'**
  String get yourReadingFlow;

  /// No description provided for @consecutiveDaysActive.
  ///
  /// In fr, this message translates to:
  /// **'{days} jours consécutifs, actif'**
  String consecutiveDaysActive(int days);

  /// No description provided for @daysLabel.
  ///
  /// In fr, this message translates to:
  /// **'jours'**
  String get daysLabel;

  /// No description provided for @currentFlow.
  ///
  /// In fr, this message translates to:
  /// **'Flow actuel'**
  String get currentFlow;

  /// No description provided for @totalDays.
  ///
  /// In fr, this message translates to:
  /// **'jours au total'**
  String get totalDays;

  /// No description provided for @recordDays.
  ///
  /// In fr, this message translates to:
  /// **'jours au record'**
  String get recordDays;

  /// No description provided for @flowFreeze.
  ///
  /// In fr, this message translates to:
  /// **'Flow Freeze'**
  String get flowFreeze;

  /// No description provided for @autoFreezeActive.
  ///
  /// In fr, this message translates to:
  /// **'Auto-freeze actif'**
  String get autoFreezeActive;

  /// No description provided for @protect.
  ///
  /// In fr, this message translates to:
  /// **'Protéger'**
  String get protect;

  /// No description provided for @unlimited.
  ///
  /// In fr, this message translates to:
  /// **'Illimité'**
  String get unlimited;

  /// No description provided for @freezesAvailable.
  ///
  /// In fr, this message translates to:
  /// **'{count}/2 dispo'**
  String freezesAvailable(int count);

  /// No description provided for @exhausted.
  ///
  /// In fr, this message translates to:
  /// **'Épuisé'**
  String get exhausted;

  /// No description provided for @premiumAutoFreezes.
  ///
  /// In fr, this message translates to:
  /// **'Passe Premium pour des auto-freezes illimités et le freeze manuel.'**
  String get premiumAutoFreezes;

  /// No description provided for @useFreezeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser le freeze ?'**
  String get useFreezeTitle;

  /// No description provided for @useFreezeMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cela protégera ton flow pour hier en utilisant un freeze manuel.'**
  String get useFreezeMessage;

  /// No description provided for @flowHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique du flow'**
  String get flowHistory;

  /// No description provided for @flowHistoryDescription.
  ///
  /// In fr, this message translates to:
  /// **'Navigue dans tout ton historique de lecture mois par mois'**
  String get flowHistoryDescription;

  /// No description provided for @unlockWithPremium.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer avec Premium'**
  String get unlockWithPremium;

  /// No description provided for @beatPercentile.
  ///
  /// In fr, this message translates to:
  /// **'Tu as battu {percentile} % des lecteurs réguliers.'**
  String beatPercentile(int percentile);

  /// No description provided for @bravoExcl.
  ///
  /// In fr, this message translates to:
  /// **'Bravo! '**
  String get bravoExcl;

  /// No description provided for @keepReadingTomorrow.
  ///
  /// In fr, this message translates to:
  /// **'Continue ta lecture demain pour maintenir ton flow!'**
  String get keepReadingTomorrow;

  /// No description provided for @iAcceptThe.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte les '**
  String get iAcceptThe;

  /// No description provided for @termsOfUseLink.
  ///
  /// In fr, this message translates to:
  /// **'Conditions Générales d\'Utilisation'**
  String get termsOfUseLink;

  /// No description provided for @ofLexDay.
  ///
  /// In fr, this message translates to:
  /// **' de LexDay'**
  String get ofLexDay;

  /// No description provided for @readingNow.
  ///
  /// In fr, this message translates to:
  /// **'En train de lire · {label}'**
  String readingNow(String label);

  /// No description provided for @amazon.
  ///
  /// In fr, this message translates to:
  /// **'Amazon'**
  String get amazon;

  /// No description provided for @libraryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèque'**
  String get libraryTitle;

  /// No description provided for @librarySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'ta collection'**
  String get librarySubtitle;

  /// No description provided for @filterAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get filterAll;

  /// No description provided for @filterReading.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get filterReading;

  /// No description provided for @filterRead.
  ///
  /// In fr, this message translates to:
  /// **'Lu'**
  String get filterRead;

  /// No description provided for @filterMyLists.
  ///
  /// In fr, this message translates to:
  /// **'Mes listes'**
  String get filterMyLists;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get seeAll;

  /// No description provided for @currentlyReading.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get currentlyReading;

  /// No description provided for @readBooks.
  ///
  /// In fr, this message translates to:
  /// **'Lu'**
  String get readBooks;

  /// No description provided for @noCurrentlyReading.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre en cours'**
  String get noCurrentlyReading;

  /// No description provided for @noReadBooks.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre lu'**
  String get noReadBooks;

  /// No description provided for @allReadingBooks.
  ///
  /// In fr, this message translates to:
  /// **'Livres en cours'**
  String get allReadingBooks;

  /// No description provided for @allFinishedBooks.
  ///
  /// In fr, this message translates to:
  /// **'Livres lus'**
  String get allFinishedBooks;

  /// No description provided for @newSessionSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'NOUVELLE SESSION'**
  String get newSessionSubtitle;

  /// No description provided for @startSessionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer'**
  String get startSessionTitle;

  /// No description provided for @startFromBeginning.
  ///
  /// In fr, this message translates to:
  /// **'Commencer au début'**
  String get startFromBeginning;

  /// No description provided for @addBookManuallyCta.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter « {query} » manuellement'**
  String addBookManuallyCta(String query);

  /// No description provided for @titleAuthorRequired.
  ///
  /// In fr, this message translates to:
  /// **'Titre et auteur requis'**
  String get titleAuthorRequired;

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In fr, this message translates to:
  /// **'Accès à la caméra refusé'**
  String get cameraPermissionDenied;

  /// No description provided for @cameraPermissionHint.
  ///
  /// In fr, this message translates to:
  /// **'Autorise la caméra dans les réglages pour scanner, ou cherche le livre par son titre.'**
  String get cameraPermissionHint;

  /// No description provided for @searchByTitleButton.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher par titre'**
  String get searchByTitleButton;

  /// No description provided for @scanBookCta.
  ///
  /// In fr, this message translates to:
  /// **'Scanner un livre'**
  String get scanBookCta;

  /// No description provided for @endActiveSessionCta.
  ///
  /// In fr, this message translates to:
  /// **'Terminer la session en cours'**
  String get endActiveSessionCta;

  /// No description provided for @referralSection.
  ///
  /// In fr, this message translates to:
  /// **'Parrainage'**
  String get referralSection;

  /// No description provided for @referralInvite.
  ///
  /// In fr, this message translates to:
  /// **'Inviter un ami · 14 jours offerts'**
  String get referralInvite;

  /// No description provided for @whatPageAreYouAt.
  ///
  /// In fr, this message translates to:
  /// **'À QUELLE PAGE ES-TU ?'**
  String get whatPageAreYouAt;

  /// No description provided for @scanPageBtn.
  ///
  /// In fr, this message translates to:
  /// **'Scanner la page'**
  String get scanPageBtn;

  /// No description provided for @galleryPageBtn.
  ///
  /// In fr, this message translates to:
  /// **'Galerie'**
  String get galleryPageBtn;

  /// No description provided for @launchSessionBtn.
  ///
  /// In fr, this message translates to:
  /// **'Lancer la session'**
  String get launchSessionBtn;

  /// No description provided for @continueFromPage.
  ///
  /// In fr, this message translates to:
  /// **'Continuer depuis la page {page}'**
  String continueFromPage(int page);

  /// No description provided for @lastSessionPage.
  ///
  /// In fr, this message translates to:
  /// **'Dernière session — page {page}'**
  String lastSessionPage(int page);

  /// No description provided for @pagesProgress.
  ///
  /// In fr, this message translates to:
  /// **'{current} / {total} pages'**
  String pagesProgress(int current, int total);

  /// No description provided for @noPreviousSession.
  ///
  /// In fr, this message translates to:
  /// **'Première session'**
  String get noPreviousSession;

  /// No description provided for @sharedByUser.
  ///
  /// In fr, this message translates to:
  /// **'Partagé par {name}'**
  String sharedByUser(String name);

  /// No description provided for @sessionAnnotations.
  ///
  /// In fr, this message translates to:
  /// **'Annotations de la session'**
  String get sessionAnnotations;

  /// No description provided for @annotateButton.
  ///
  /// In fr, this message translates to:
  /// **'Annoter'**
  String get annotateButton;

  /// No description provided for @comments.
  ///
  /// In fr, this message translates to:
  /// **'Commentaires'**
  String get comments;

  /// No description provided for @writeComment.
  ///
  /// In fr, this message translates to:
  /// **'Écrire un commentaire...'**
  String get writeComment;

  /// No description provided for @commentBeingValidated.
  ///
  /// In fr, this message translates to:
  /// **'Commentaire en cours de validation...'**
  String get commentBeingValidated;

  /// No description provided for @commentPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get commentPending;

  /// No description provided for @noCommentsYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun commentaire pour le moment'**
  String get noCommentsYet;

  /// No description provided for @beFirstToComment.
  ///
  /// In fr, this message translates to:
  /// **'Sois le premier à commenter !'**
  String get beFirstToComment;

  /// No description provided for @replyAction.
  ///
  /// In fr, this message translates to:
  /// **'Répondre'**
  String get replyAction;

  /// No description provided for @replyingTo.
  ///
  /// In fr, this message translates to:
  /// **'Réponse à {name}'**
  String replyingTo(String name);

  /// No description provided for @send.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get send;

  /// No description provided for @reactionPremiumOnly.
  ///
  /// In fr, this message translates to:
  /// **'Réaction réservée aux membres Premium'**
  String get reactionPremiumOnly;

  /// No description provided for @nearbyBookstores.
  ///
  /// In fr, this message translates to:
  /// **'Librairies proches'**
  String get nearbyBookstores;

  /// No description provided for @noBookstoresFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucune librairie trouvée à proximité'**
  String get noBookstoresFound;

  /// No description provided for @bookstoresLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les librairies. Vérifiez votre connexion et réessayez.'**
  String get bookstoresLoadError;

  /// No description provided for @openNow.
  ///
  /// In fr, this message translates to:
  /// **'Ouvert'**
  String get openNow;

  /// No description provided for @closed.
  ///
  /// In fr, this message translates to:
  /// **'Fermé'**
  String get closed;

  /// No description provided for @navigate.
  ///
  /// In fr, this message translates to:
  /// **'Itinéraire'**
  String get navigate;

  /// No description provided for @searchingBookstores.
  ///
  /// In fr, this message translates to:
  /// **'Recherche de librairies...'**
  String get searchingBookstores;

  /// No description provided for @loadMoreBookstores.
  ///
  /// In fr, this message translates to:
  /// **'Voir plus de librairies'**
  String get loadMoreBookstores;

  /// No description provided for @offlineBanner.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne — les sessions seront synchronisées automatiquement'**
  String get offlineBanner;

  /// No description provided for @updateAvailableBanner.
  ///
  /// In fr, this message translates to:
  /// **'Une nouvelle version de LexDay est disponible'**
  String get updateAvailableBanner;

  /// No description provided for @updateAvailableAction.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour'**
  String get updateAvailableAction;

  /// No description provided for @sessionSavedOffline.
  ///
  /// In fr, this message translates to:
  /// **'Session enregistrée hors ligne. Elle sera synchronisée à la reconnexion.'**
  String get sessionSavedOffline;

  /// No description provided for @offlineSyncSuccess.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 session synchronisée} other{{count} sessions synchronisées}}'**
  String offlineSyncSuccess(int count);

  /// No description provided for @markAllRead.
  ///
  /// In fr, this message translates to:
  /// **'Tout lire'**
  String get markAllRead;

  /// No description provided for @newNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelles'**
  String get newNotifications;

  /// No description provided for @recentNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Récentes'**
  String get recentNotifications;

  /// No description provided for @noNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification'**
  String get noNotifications;

  /// No description provided for @noNotificationsDesc.
  ///
  /// In fr, this message translates to:
  /// **'Tu seras notifié des likes, commentaires et demandes d\'amis'**
  String get noNotificationsDesc;

  /// No description provided for @notifTypeFriends.
  ///
  /// In fr, this message translates to:
  /// **'Amis'**
  String get notifTypeFriends;

  /// No description provided for @notifTypeLike.
  ///
  /// In fr, this message translates to:
  /// **'Like'**
  String get notifTypeLike;

  /// No description provided for @notifTypeComment.
  ///
  /// In fr, this message translates to:
  /// **'Commentaire'**
  String get notifTypeComment;

  /// No description provided for @notifTypeClub.
  ///
  /// In fr, this message translates to:
  /// **'Club'**
  String get notifTypeClub;

  /// No description provided for @accept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get accept;

  /// No description provided for @ignore.
  ///
  /// In fr, this message translates to:
  /// **'Ignorer'**
  String get ignore;

  /// No description provided for @sentYouFriendRequest.
  ///
  /// In fr, this message translates to:
  /// **'{name} vous a envoyé une demande d\'ami'**
  String sentYouFriendRequest(String name);

  /// No description provided for @sentGroupJoinRequest.
  ///
  /// In fr, this message translates to:
  /// **'{name} souhaite rejoindre {groupName}'**
  String sentGroupJoinRequest(String name, String groupName);

  /// No description provided for @likedYourReading.
  ///
  /// In fr, this message translates to:
  /// **'{name} a aimé votre lecture de {bookTitle}'**
  String likedYourReading(String name, String bookTitle);

  /// No description provided for @commentedYourReading.
  ///
  /// In fr, this message translates to:
  /// **'{name} a commenté votre lecture de {bookTitle}'**
  String commentedYourReading(String name, String bookTitle);

  /// No description provided for @repliedYourComment.
  ///
  /// In fr, this message translates to:
  /// **'{name} a répondu à votre commentaire sur {bookTitle}'**
  String repliedYourComment(String name, String bookTitle);

  /// No description provided for @prizeSelections.
  ///
  /// In fr, this message translates to:
  /// **'Sélections LexDay'**
  String get prizeSelections;

  /// No description provided for @prizeSelectionsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Prix littéraires officiels'**
  String get prizeSelectionsSubtitle;

  /// No description provided for @officialLexDay.
  ///
  /// In fr, this message translates to:
  /// **'Officielle LexDay'**
  String get officialLexDay;

  /// No description provided for @bookSummary.
  ///
  /// In fr, this message translates to:
  /// **'Résumé du livre'**
  String get bookSummary;

  /// No description provided for @noDescriptionAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résumé disponible pour ce livre.'**
  String get noDescriptionAvailable;

  /// No description provided for @buyOnAmazon.
  ///
  /// In fr, this message translates to:
  /// **'Acheter sur Amazon'**
  String get buyOnAmazon;

  /// No description provided for @amazonAffiliateDisclosure.
  ///
  /// In fr, this message translates to:
  /// **'En tant que Partenaire Amazon, je réalise un bénéfice sur les achats remplissant les conditions requises.'**
  String get amazonAffiliateDisclosure;

  /// No description provided for @requestToJoin.
  ///
  /// In fr, this message translates to:
  /// **'Demander à rejoindre'**
  String get requestToJoin;

  /// No description provided for @joinRequestSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée !'**
  String get joinRequestSent;

  /// No description provided for @joinRequestPending.
  ///
  /// In fr, this message translates to:
  /// **'Demande en attente…'**
  String get joinRequestPending;

  /// No description provided for @joinRequestCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Demande annulée'**
  String get joinRequestCancelled;

  /// No description provided for @joinRequestAccepted.
  ///
  /// In fr, this message translates to:
  /// **'{name} a été accepté(e) dans le club'**
  String joinRequestAccepted(String name);

  /// No description provided for @joinRequestRejected.
  ///
  /// In fr, this message translates to:
  /// **'Demande de {name} refusée'**
  String joinRequestRejected(String name);

  /// No description provided for @pendingJoinRequests.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 demande en attente} other{{count} demandes en attente}}'**
  String pendingJoinRequests(int count);

  /// No description provided for @reject.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get reject;

  /// No description provided for @readingForLabel.
  ///
  /// In fr, this message translates to:
  /// **'JE LIS POUR'**
  String get readingForLabel;

  /// No description provided for @readingForJustMe.
  ///
  /// In fr, this message translates to:
  /// **'Moi'**
  String get readingForJustMe;

  /// No description provided for @readingForDaughter.
  ///
  /// In fr, this message translates to:
  /// **'Ma fille'**
  String get readingForDaughter;

  /// No description provided for @readingForSon.
  ///
  /// In fr, this message translates to:
  /// **'Mon fils'**
  String get readingForSon;

  /// No description provided for @readingForFriend.
  ///
  /// In fr, this message translates to:
  /// **'Un(e) ami(e)'**
  String get readingForFriend;

  /// No description provided for @readingForGrandmother.
  ///
  /// In fr, this message translates to:
  /// **'Ma grand-mère'**
  String get readingForGrandmother;

  /// No description provided for @readingForGrandfather.
  ///
  /// In fr, this message translates to:
  /// **'Mon grand-père'**
  String get readingForGrandfather;

  /// No description provided for @readingForPartner.
  ///
  /// In fr, this message translates to:
  /// **'Mon/Ma partenaire'**
  String get readingForPartner;

  /// No description provided for @readingForFather.
  ///
  /// In fr, this message translates to:
  /// **'Mon père'**
  String get readingForFather;

  /// No description provided for @readingForMother.
  ///
  /// In fr, this message translates to:
  /// **'Ma mère'**
  String get readingForMother;

  /// No description provided for @readingForOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get readingForOther;

  /// No description provided for @readingForAddPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Lu pour quelqu\'un ?'**
  String get readingForAddPrompt;

  /// No description provided for @readingForDisplay.
  ///
  /// In fr, this message translates to:
  /// **'Lu pour {person}'**
  String readingForDisplay(String person);

  /// No description provided for @readWithDisplay.
  ///
  /// In fr, this message translates to:
  /// **'Lu avec {person}'**
  String readWithDisplay(String person);

  /// No description provided for @readingForStatsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lectures partagées'**
  String get readingForStatsTitle;

  /// No description provided for @readingForStatsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Temps passé à lire pour vos proches'**
  String get readingForStatsSubtitle;

  /// No description provided for @readingForNoStats.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'\'avez pas encore de session de lecture pour {person}'**
  String readingForNoStats(String person);

  /// No description provided for @readingForSessions.
  ///
  /// In fr, this message translates to:
  /// **'{count} sessions'**
  String readingForSessions(int count);

  /// No description provided for @readingForMinutes.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min'**
  String readingForMinutes(int minutes);

  /// No description provided for @readingForPages.
  ///
  /// In fr, this message translates to:
  /// **'{pages} pages'**
  String readingForPages(int pages);

  /// No description provided for @refreshCovers.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser les couvertures'**
  String get refreshCovers;

  /// No description provided for @refreshingCovers.
  ///
  /// In fr, this message translates to:
  /// **'Actualisation en cours…'**
  String get refreshingCovers;

  /// No description provided for @coversRefreshed.
  ///
  /// In fr, this message translates to:
  /// **'{count} couverture(s) mise(s) à jour'**
  String coversRefreshed(int count);

  /// No description provided for @coversUpToDate.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les couvertures sont déjà à jour'**
  String get coversUpToDate;

  /// No description provided for @friendsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Amis'**
  String get friendsLabel;

  /// No description provided for @kindleLoginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connexion Kindle'**
  String get kindleLoginTitle;

  /// No description provided for @kindleTrustBanner.
  ///
  /// In fr, this message translates to:
  /// **'Connexion directe à Amazon. Tes identifiants ne transitent jamais par LexDay.'**
  String get kindleTrustBanner;

  /// No description provided for @kindleBooksFound.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{livre trouvé} other{livres trouvés}}'**
  String kindleBooksFound(int count);

  /// No description provided for @kindleStepLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Livres'**
  String get kindleStepLibrary;

  /// No description provided for @kindleStepInsights.
  ///
  /// In fr, this message translates to:
  /// **'Stats'**
  String get kindleStepInsights;

  /// No description provided for @kindleStepImport.
  ///
  /// In fr, this message translates to:
  /// **'Import'**
  String get kindleStepImport;

  /// No description provided for @kindlePhaseLoginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connecte-toi à Amazon'**
  String get kindlePhaseLoginTitle;

  /// No description provided for @kindlePhaseLoginSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Tes identifiants restent sur Amazon,\nnous n\'y avons jamais accès.'**
  String get kindlePhaseLoginSubtitle;

  /// No description provided for @kindlePhaseConnectingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connexion réussie !'**
  String get kindlePhaseConnectingTitle;

  /// No description provided for @kindlePhaseConnectingSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Redirection vers ta bibliothèque…'**
  String get kindlePhaseConnectingSubtitle;

  /// No description provided for @kindlePhaseLibraryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Récupération de tes livres…'**
  String get kindlePhaseLibraryTitle;

  /// No description provided for @kindlePhaseLibrarySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'On parcourt ta bibliothèque Kindle.'**
  String get kindlePhaseLibrarySubtitle;

  /// No description provided for @kindlePhaseInsightsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Analyse de tes habitudes…'**
  String get kindlePhaseInsightsTitle;

  /// No description provided for @kindlePhaseInsightsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'On récupère tes statistiques de lecture.'**
  String get kindlePhaseInsightsSubtitle;

  /// No description provided for @kindlePhaseImportingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Import en cours…'**
  String get kindlePhaseImportingTitle;

  /// No description provided for @kindlePhaseImportingSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Tes livres arrivent dans ta bibliothèque LexDay.'**
  String get kindlePhaseImportingSubtitle;

  /// No description provided for @kindlePhaseDoneTitle.
  ///
  /// In fr, this message translates to:
  /// **'C\'est tout bon !'**
  String get kindlePhaseDoneTitle;

  /// No description provided for @kindlePhaseDoneSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ta bibliothèque Kindle est synchronisée.'**
  String get kindlePhaseDoneSubtitle;

  /// No description provided for @kindleOnboardingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connecte ton Kindle'**
  String get kindleOnboardingTitle;

  /// No description provided for @kindleOnboardingSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Importe automatiquement ta bibliothèque Kindle.\nTes identifiants restent sur Amazon,\nnous n\'y avons jamais accès.'**
  String get kindleOnboardingSubtitle;

  /// No description provided for @kindleOnboardingButton.
  ///
  /// In fr, this message translates to:
  /// **'Connecter mon Kindle'**
  String get kindleOnboardingButton;

  /// No description provided for @kindleOnboardingSkip.
  ///
  /// In fr, this message translates to:
  /// **'Passer cette étape'**
  String get kindleOnboardingSkip;

  /// No description provided for @kindlePhaseErrorTitle.
  ///
  /// In fr, this message translates to:
  /// **'La synchronisation a pris trop de temps'**
  String get kindlePhaseErrorTitle;

  /// No description provided for @kindlePhaseErrorSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Amazon n\'a pas répondu à temps.\nTu peux réessayer, ça prend généralement quelques secondes.'**
  String get kindlePhaseErrorSubtitle;

  /// No description provided for @kindleRetryButton.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get kindleRetryButton;

  /// No description provided for @kindleReviewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisis tes livres'**
  String get kindleReviewTitle;

  /// No description provided for @kindleReviewSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Décoche ceux que tu ne veux pas voir dans ta bibliothèque LexDay.'**
  String get kindleReviewSubtitle;

  /// No description provided for @kindleReviewSelectAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout sélectionner'**
  String get kindleReviewSelectAll;

  /// No description provided for @kindleReviewDeselectAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout désélectionner'**
  String get kindleReviewDeselectAll;

  /// No description provided for @kindleReviewSelectedCount.
  ///
  /// In fr, this message translates to:
  /// **'{selected}/{total} sélectionnés'**
  String kindleReviewSelectedCount(int selected, int total);

  /// No description provided for @kindleReviewImportButton.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun livre à importer} =1{Importer 1 livre} other{Importer {count} livres}}'**
  String kindleReviewImportButton(int count);

  /// No description provided for @kindleReviewStatusReading.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get kindleReviewStatusReading;

  /// No description provided for @kindleReviewStatusFinished.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get kindleReviewStatusFinished;

  /// No description provided for @kindleReviewStatusToRead.
  ///
  /// In fr, this message translates to:
  /// **'À lire'**
  String get kindleReviewStatusToRead;

  /// No description provided for @premiumFeature.
  ///
  /// In fr, this message translates to:
  /// **'Fonctionnalité Premium'**
  String get premiumFeature;

  /// No description provided for @unlockFeatureWith.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer avec Premium'**
  String get unlockFeatureWith;

  /// No description provided for @premiumUpsellCta.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir Premium'**
  String get premiumUpsellCta;

  /// No description provided for @billingIssueTitle.
  ///
  /// In fr, this message translates to:
  /// **'Problème de paiement'**
  String get billingIssueTitle;

  /// No description provided for @billingIssueSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie ton moyen de paiement pour continuer'**
  String get billingIssueSubtitle;

  /// No description provided for @savingsPercent.
  ///
  /// In fr, this message translates to:
  /// **'Économisez {percent}%'**
  String savingsPercent(int percent);

  /// No description provided for @trialBadge.
  ///
  /// In fr, this message translates to:
  /// **'7 jours gratuits'**
  String get trialBadge;

  /// No description provided for @perMonth.
  ///
  /// In fr, this message translates to:
  /// **'/mois'**
  String get perMonth;

  /// No description provided for @thenPerYear.
  ///
  /// In fr, this message translates to:
  /// **'puis {price}/an'**
  String thenPerYear(String price);

  /// No description provided for @noCommitment.
  ///
  /// In fr, this message translates to:
  /// **'Sans engagement'**
  String get noCommitment;

  /// No description provided for @recommended.
  ///
  /// In fr, this message translates to:
  /// **'✦ Recommandé'**
  String get recommended;

  /// No description provided for @freeIncludedSessions.
  ///
  /// In fr, this message translates to:
  /// **'Sessions illimitées'**
  String get freeIncludedSessions;

  /// No description provided for @freeIncludedLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèque illimitée'**
  String get freeIncludedLibrary;

  /// No description provided for @freeIncludedStats.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques & suivi de lecture complets'**
  String get freeIncludedStats;

  /// No description provided for @freeIncludedFeed.
  ///
  /// In fr, this message translates to:
  /// **'Feed social'**
  String get freeIncludedFeed;

  /// No description provided for @freeIncludedGoals.
  ///
  /// In fr, this message translates to:
  /// **'Objectifs & badges de base'**
  String get freeIncludedGoals;

  /// No description provided for @freeIncludedWrapped.
  ///
  /// In fr, this message translates to:
  /// **'Wrapped mensuel & annuel'**
  String get freeIncludedWrapped;

  /// No description provided for @freeIncludedWidget.
  ///
  /// In fr, this message translates to:
  /// **'Widget iOS'**
  String get freeIncludedWidget;

  /// No description provided for @fabTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer une lecture'**
  String get fabTooltip;

  /// No description provided for @shareMySession.
  ///
  /// In fr, this message translates to:
  /// **'Partager ma session'**
  String get shareMySession;

  /// No description provided for @saveImage.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer l\'image'**
  String get saveImage;

  /// No description provided for @imageSaved.
  ///
  /// In fr, this message translates to:
  /// **'Image enregistrée'**
  String get imageSaved;

  /// No description provided for @staleSessionModalTitle.
  ///
  /// In fr, this message translates to:
  /// **'Session en cours'**
  String get staleSessionModalTitle;

  /// No description provided for @staleSessionModalBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu as une session de lecture active. Tu as fini de lire ?'**
  String get staleSessionModalBody;

  /// No description provided for @staleSessionFinishButton.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get staleSessionFinishButton;

  /// No description provided for @staleSessionContinueButton.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get staleSessionContinueButton;

  /// No description provided for @staleSessionNotifTitle.
  ///
  /// In fr, this message translates to:
  /// **'Session de lecture en cours'**
  String get staleSessionNotifTitle;

  /// No description provided for @staleSessionNotifBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu as laissé une session de lecture ouverte. Tu as fini ?'**
  String get staleSessionNotifBody;

  /// No description provided for @wrappedBannerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton Wrapped {month} est là !'**
  String wrappedBannerTitle(String month);

  /// No description provided for @wrappedBannerSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Plonge dans ton mois en chiffres'**
  String get wrappedBannerSubtitle;

  /// No description provided for @wrappedBannerDismiss.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get wrappedBannerDismiss;

  /// No description provided for @groupLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèque'**
  String get groupLibrary;

  /// No description provided for @groupLibrarySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Listes de lecture du club'**
  String get groupLibrarySubtitle;

  /// No description provided for @groupLibraryEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune liste pour l\'instant'**
  String get groupLibraryEmpty;

  /// No description provided for @groupLibraryEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Crée une première liste pour partager tes lectures avec le club.'**
  String get groupLibraryEmptyHint;

  /// No description provided for @groupLibraryViewAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get groupLibraryViewAll;

  /// No description provided for @groupLibraryNewList.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle liste'**
  String get groupLibraryNewList;

  /// No description provided for @groupLibraryListTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la liste'**
  String get groupLibraryListTitle;

  /// No description provided for @groupLibraryListTitlePlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'Ex. Lectures de l\'été'**
  String get groupLibraryListTitlePlaceholder;

  /// No description provided for @groupLibraryListDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description (optionnel)'**
  String get groupLibraryListDescription;

  /// No description provided for @groupLibraryListDescriptionPlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'À quoi sert cette liste ?'**
  String get groupLibraryListDescriptionPlaceholder;

  /// No description provided for @groupLibraryCreateList.
  ///
  /// In fr, this message translates to:
  /// **'Créer la liste'**
  String get groupLibraryCreateList;

  /// No description provided for @groupLibraryDeleteList.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la liste'**
  String get groupLibraryDeleteList;

  /// No description provided for @groupLibraryDeleteListConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer « {title} » ? Les livres référencés seront retirés de la liste.'**
  String groupLibraryDeleteListConfirm(String title);

  /// No description provided for @groupLibraryBookCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun livre} =1{1 livre} other{{count} livres}}'**
  String groupLibraryBookCount(int count);

  /// No description provided for @groupLibraryAddBook.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un livre'**
  String get groupLibraryAddBook;

  /// No description provided for @groupLibraryAddBookFromLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Depuis ma bibliothèque'**
  String get groupLibraryAddBookFromLibrary;

  /// No description provided for @groupLibraryAddBookFromSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un livre'**
  String get groupLibraryAddBookFromSearch;

  /// No description provided for @groupLibraryRemoveBook.
  ///
  /// In fr, this message translates to:
  /// **'Retirer de la liste'**
  String get groupLibraryRemoveBook;

  /// No description provided for @groupLibraryListEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre dans cette liste'**
  String get groupLibraryListEmpty;

  /// No description provided for @groupLibraryListEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Tape sur « + » pour ajouter un livre.'**
  String get groupLibraryListEmptyHint;

  /// No description provided for @groupLibraryAddedBy.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté par {name}'**
  String groupLibraryAddedBy(String name);

  /// No description provided for @groupLibraryCreatedBy.
  ///
  /// In fr, this message translates to:
  /// **'Créée par {name}'**
  String groupLibraryCreatedBy(String name);

  /// No description provided for @reportSheetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signaler'**
  String get reportSheetTitle;

  /// No description provided for @reportSheetSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Dis-nous ce qui ne va pas. Les signalements sont confidentiels et examinés par notre équipe.'**
  String get reportSheetSubtitle;

  /// No description provided for @reportDetailsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Détails supplémentaires (optionnel)'**
  String get reportDetailsLabel;

  /// No description provided for @reportDetailsHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute du contexte pour nous aider à modérer plus vite…'**
  String get reportDetailsHint;

  /// No description provided for @reportSubmitButton.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le signalement'**
  String get reportSubmitButton;

  /// No description provided for @reportSubmittedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Signalement envoyé. Merci de protéger la communauté.'**
  String get reportSubmittedMessage;

  /// No description provided for @reportAlreadySubmittedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Tu as déjà signalé ce contenu.'**
  String get reportAlreadySubmittedMessage;

  /// No description provided for @reportNotAuthenticatedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Tu dois être connecté pour signaler.'**
  String get reportNotAuthenticatedMessage;

  /// No description provided for @reportErrorMessage.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'envoyer le signalement. Réessaie.'**
  String get reportErrorMessage;

  /// No description provided for @reportReasonSpam.
  ///
  /// In fr, this message translates to:
  /// **'Spam ou trompeur'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonHarassment.
  ///
  /// In fr, this message translates to:
  /// **'Harcèlement ou intimidation'**
  String get reportReasonHarassment;

  /// No description provided for @reportReasonHateSpeech.
  ///
  /// In fr, this message translates to:
  /// **'Discours haineux'**
  String get reportReasonHateSpeech;

  /// No description provided for @reportReasonSexualContent.
  ///
  /// In fr, this message translates to:
  /// **'Contenu sexuel ou explicite'**
  String get reportReasonSexualContent;

  /// No description provided for @reportReasonViolence.
  ///
  /// In fr, this message translates to:
  /// **'Violence ou comportement dangereux'**
  String get reportReasonViolence;

  /// No description provided for @reportReasonSelfHarm.
  ///
  /// In fr, this message translates to:
  /// **'Automutilation ou suicide'**
  String get reportReasonSelfHarm;

  /// No description provided for @reportReasonMisinformation.
  ///
  /// In fr, this message translates to:
  /// **'Fausse information'**
  String get reportReasonMisinformation;

  /// No description provided for @reportReasonImpersonation.
  ///
  /// In fr, this message translates to:
  /// **'Usurpation d\'identité'**
  String get reportReasonImpersonation;

  /// No description provided for @reportReasonIllegal.
  ///
  /// In fr, this message translates to:
  /// **'Activité illégale'**
  String get reportReasonIllegal;

  /// No description provided for @reportReasonOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre raison'**
  String get reportReasonOther;

  /// No description provided for @reportUserAction.
  ///
  /// In fr, this message translates to:
  /// **'Signaler cet utilisateur'**
  String get reportUserAction;

  /// No description provided for @reportCommentAction.
  ///
  /// In fr, this message translates to:
  /// **'Signaler le commentaire'**
  String get reportCommentAction;

  /// No description provided for @reportActivityAction.
  ///
  /// In fr, this message translates to:
  /// **'Signaler cette publication'**
  String get reportActivityAction;

  /// No description provided for @blockUserAction.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer l\'utilisateur'**
  String get blockUserAction;

  /// No description provided for @unblockUserAction.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer'**
  String get unblockUserAction;

  /// No description provided for @blockUserConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer {name} ?'**
  String blockUserConfirmTitle(String name);

  /// No description provided for @blockUserConfirmMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne ne pourra plus te trouver ou interagir avec toi, et tu ne verras plus son contenu. Si vous étiez amis, le lien d\'amitié sera supprimé.'**
  String get blockUserConfirmMessage;

  /// No description provided for @blockUserConfirmCta.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer'**
  String get blockUserConfirmCta;

  /// No description provided for @userBlockedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur bloqué.'**
  String get userBlockedMessage;

  /// No description provided for @userUnblockedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur débloqué.'**
  String get userUnblockedMessage;

  /// No description provided for @blockUserErrorMessage.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de bloquer cet utilisateur. Réessaie.'**
  String get blockUserErrorMessage;

  /// No description provided for @blockedUsersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateurs bloqués'**
  String get blockedUsersTitle;

  /// No description provided for @blockedUsersEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Tu n\'as bloqué personne.'**
  String get blockedUsersEmpty;

  /// No description provided for @manualSearchTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un livre'**
  String get manualSearchTitle;

  /// No description provided for @manualSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Titre, auteur ou ISBN'**
  String get manualSearchHint;

  /// No description provided for @manualSearchClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get manualSearchClear;

  /// No description provided for @manualSearchRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get manualSearchRetry;

  /// No description provided for @manualSearchEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Trouve ton livre en quelques lettres'**
  String get manualSearchEmptyTitle;

  /// No description provided for @manualSearchEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Tape un titre, un auteur ou un ISBN. Les suggestions apparaissent au fur et à mesure.'**
  String get manualSearchEmptyHint;

  /// No description provided for @manualSearchTipTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ex : « Harry Potter sorcier »'**
  String get manualSearchTipTitle;

  /// No description provided for @manualSearchTipAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Ex : « Harari Sapiens »'**
  String get manualSearchTipAuthor;

  /// No description provided for @manualSearchTipIsbn.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux aussi coller un ISBN (10 ou 13 chiffres)'**
  String get manualSearchTipIsbn;

  /// No description provided for @manualSearchTrendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tendances en ce moment'**
  String get manualSearchTrendingTitle;

  /// No description provided for @manualSearchNoResults.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre trouvé'**
  String get manualSearchNoResults;

  /// No description provided for @manualSearchNoResultsHint.
  ///
  /// In fr, this message translates to:
  /// **'Essaie une autre orthographe, ajoute le nom de l\'auteur, ou retire des mots.'**
  String get manualSearchNoResultsHint;

  /// No description provided for @totalPagesUnknownLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de pages total'**
  String get totalPagesUnknownLabel;

  /// No description provided for @totalPagesUnknownHint.
  ///
  /// In fr, this message translates to:
  /// **'On ne l\'a pas pour ce livre — renseigne-le pour suivre ta progression.'**
  String get totalPagesUnknownHint;

  /// No description provided for @totalPagesPlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'ex. 320'**
  String get totalPagesPlaceholder;

  /// No description provided for @totalPagesSaveBtn.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get totalPagesSaveBtn;

  /// No description provided for @totalPagesSaved.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de pages enregistré ✓'**
  String get totalPagesSaved;

  /// No description provided for @totalPagesSaveError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'enregistrer. Réessaie.'**
  String get totalPagesSaveError;

  /// No description provided for @totalPagesInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Entre un nombre valide (> 0).'**
  String get totalPagesInvalid;

  /// No description provided for @statsPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques'**
  String get statsPageTitle;

  /// No description provided for @statsPageHeading.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques de lecture'**
  String get statsPageHeading;

  /// No description provided for @statsPageComingSoon.
  ///
  /// In fr, this message translates to:
  /// **'Fonctionnalité à venir'**
  String get statsPageComingSoon;

  /// No description provided for @allBadgesPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes badges'**
  String get allBadgesPageTitle;

  /// No description provided for @badgesFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get badgesFilterAll;

  /// No description provided for @badgeUnlockWhy.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi ce badge'**
  String get badgeUnlockWhy;

  /// No description provided for @peopleYouMayKnowPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'À découvrir'**
  String get peopleYouMayKnowPageTitle;

  /// No description provided for @addBookPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un livre'**
  String get addBookPageTitle;

  /// No description provided for @addBookSearchHeading.
  ///
  /// In fr, this message translates to:
  /// **'Recherche Google Books'**
  String get addBookSearchHeading;

  /// No description provided for @addBookSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Titre, auteur ou ISBN'**
  String get addBookSearchHint;

  /// No description provided for @addBookSaveBtn.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get addBookSaveBtn;

  /// No description provided for @startReadingPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer une lecture'**
  String get startReadingPageTitle;

  /// No description provided for @startReadingSelectedBook.
  ///
  /// In fr, this message translates to:
  /// **'Livre sélectionné'**
  String get startReadingSelectedBook;

  /// No description provided for @feedSectionListsForYou.
  ///
  /// In fr, this message translates to:
  /// **'Listes pour toi'**
  String get feedSectionListsForYou;

  /// No description provided for @feedSectionTrending.
  ///
  /// In fr, this message translates to:
  /// **'Tendances'**
  String get feedSectionTrending;

  /// No description provided for @feedSectionPublicClubs.
  ///
  /// In fr, this message translates to:
  /// **'Clubs publics à découvrir'**
  String get feedSectionPublicClubs;

  /// No description provided for @feedGuestCtaTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins LexDay'**
  String get feedGuestCtaTitle;

  /// No description provided for @feedGuestCtaSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Suis tes lectures, tes amis, tes objectifs.'**
  String get feedGuestCtaSubtitle;

  /// No description provided for @legalNoticeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mentions légales'**
  String get legalNoticeTitle;

  /// No description provided for @onboardingHabitQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Comment lis-tu\nle plus souvent ?'**
  String get onboardingHabitQuestion;

  /// No description provided for @onboardingHabitEreaderLabel.
  ///
  /// In fr, this message translates to:
  /// **'Liseuse'**
  String get onboardingHabitEreaderLabel;

  /// No description provided for @onboardingHabitEreaderSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Kindle, Kobo...'**
  String get onboardingHabitEreaderSubtitle;

  /// No description provided for @onboardingHabitPaperLabel.
  ///
  /// In fr, this message translates to:
  /// **'Papier'**
  String get onboardingHabitPaperLabel;

  /// No description provided for @onboardingHabitPaperSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Livres physiques'**
  String get onboardingHabitPaperSubtitle;

  /// No description provided for @onboardingHabitMixLabel.
  ///
  /// In fr, this message translates to:
  /// **'Un mix'**
  String get onboardingHabitMixLabel;

  /// No description provided for @onboardingHabitMixSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Les deux !'**
  String get onboardingHabitMixSubtitle;

  /// No description provided for @autoFreezeUsedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton flow a été protégé !'**
  String get autoFreezeUsedTitle;

  /// No description provided for @autoFreezeUsedBody.
  ///
  /// In fr, this message translates to:
  /// **'Un freeze automatique a sauvé ta série de {days} jours. Lis quelques pages aujourd\'hui pour la faire continuer.'**
  String autoFreezeUsedBody(int days);

  /// No description provided for @autoFreezeUsedCta.
  ///
  /// In fr, this message translates to:
  /// **'Continuer ma série'**
  String get autoFreezeUsedCta;

  /// No description provided for @feedGoalsCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes objectifs'**
  String get feedGoalsCardTitle;

  /// No description provided for @feedGoalsCta.
  ///
  /// In fr, this message translates to:
  /// **'Fixe-toi un objectif de lecture'**
  String get feedGoalsCta;

  /// No description provided for @rateBookSheetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Noter ce livre'**
  String get rateBookSheetTitle;

  /// No description provided for @rateBookSheetTitleWithBook.
  ///
  /// In fr, this message translates to:
  /// **'Tu as terminé « {title} » !'**
  String rateBookSheetTitleWithBook(String title);

  /// No description provided for @rateBookSheetSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Qu\'en as-tu pensé ?'**
  String get rateBookSheetSubtitle;

  /// No description provided for @bookRatingSaved.
  ///
  /// In fr, this message translates to:
  /// **'Note enregistrée !'**
  String get bookRatingSaved;

  /// No description provided for @bookRatingError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'enregistrer la note'**
  String get bookRatingError;

  /// No description provided for @yourRating.
  ///
  /// In fr, this message translates to:
  /// **'Ma note'**
  String get yourRating;

  /// No description provided for @rateThisBook.
  ///
  /// In fr, this message translates to:
  /// **'Noter ce livre'**
  String get rateThisBook;

  /// No description provided for @rateBookRefine.
  ///
  /// In fr, this message translates to:
  /// **'Affiner ton avis'**
  String get rateBookRefine;

  /// No description provided for @criteriaWriting.
  ///
  /// In fr, this message translates to:
  /// **'Écriture'**
  String get criteriaWriting;

  /// No description provided for @criteriaStory.
  ///
  /// In fr, this message translates to:
  /// **'Histoire'**
  String get criteriaStory;

  /// No description provided for @criteriaPace.
  ///
  /// In fr, this message translates to:
  /// **'Rythme'**
  String get criteriaPace;

  /// No description provided for @criteriaDifficulty.
  ///
  /// In fr, this message translates to:
  /// **'Difficulté'**
  String get criteriaDifficulty;

  /// No description provided for @criteriaLevelWeak.
  ///
  /// In fr, this message translates to:
  /// **'Bof'**
  String get criteriaLevelWeak;

  /// No description provided for @criteriaLevelGood.
  ///
  /// In fr, this message translates to:
  /// **'Bien'**
  String get criteriaLevelGood;

  /// No description provided for @criteriaLevelExcellent.
  ///
  /// In fr, this message translates to:
  /// **'Excellent'**
  String get criteriaLevelExcellent;

  /// No description provided for @paceSlow.
  ///
  /// In fr, this message translates to:
  /// **'Lent'**
  String get paceSlow;

  /// No description provided for @paceBalanced.
  ///
  /// In fr, this message translates to:
  /// **'Équilibré'**
  String get paceBalanced;

  /// No description provided for @paceFast.
  ///
  /// In fr, this message translates to:
  /// **'Haletant'**
  String get paceFast;

  /// No description provided for @difficultyEasy.
  ///
  /// In fr, this message translates to:
  /// **'Facile'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In fr, this message translates to:
  /// **'Exigeant'**
  String get difficultyHard;

  /// No description provided for @emotionTagsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ce livre était…'**
  String get emotionTagsLabel;

  /// No description provided for @emotionMoving.
  ///
  /// In fr, this message translates to:
  /// **'Bouleversant'**
  String get emotionMoving;

  /// No description provided for @emotionFunny.
  ///
  /// In fr, this message translates to:
  /// **'Drôle'**
  String get emotionFunny;

  /// No description provided for @emotionInstructive.
  ///
  /// In fr, this message translates to:
  /// **'Instructif'**
  String get emotionInstructive;

  /// No description provided for @emotionComforting.
  ///
  /// In fr, this message translates to:
  /// **'Réconfortant'**
  String get emotionComforting;

  /// No description provided for @emotionDisturbing.
  ///
  /// In fr, this message translates to:
  /// **'Dérangeant'**
  String get emotionDisturbing;

  /// No description provided for @emotionGripping.
  ///
  /// In fr, this message translates to:
  /// **'Captivant'**
  String get emotionGripping;

  /// No description provided for @emotionInspiring.
  ///
  /// In fr, this message translates to:
  /// **'Inspirant'**
  String get emotionInspiring;

  /// No description provided for @emotionDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get emotionDark;

  /// No description provided for @emotionPoetic.
  ///
  /// In fr, this message translates to:
  /// **'Poétique'**
  String get emotionPoetic;

  /// No description provided for @emotionMindBlowing.
  ///
  /// In fr, this message translates to:
  /// **'Renversant'**
  String get emotionMindBlowing;

  /// No description provided for @reviewHint.
  ///
  /// In fr, this message translates to:
  /// **'Ton avis en quelques mots…'**
  String get reviewHint;

  /// No description provided for @wouldRecommendLabel.
  ///
  /// In fr, this message translates to:
  /// **'Je le recommande'**
  String get wouldRecommendLabel;

  /// No description provided for @wouldRereadLabel.
  ///
  /// In fr, this message translates to:
  /// **'Je le relirais'**
  String get wouldRereadLabel;

  /// No description provided for @shareWithFriends.
  ///
  /// In fr, this message translates to:
  /// **'Partager avec mes amis'**
  String get shareWithFriends;

  /// No description provided for @feedRatedBook.
  ///
  /// In fr, this message translates to:
  /// **'a noté un livre'**
  String get feedRatedBook;

  /// No description provided for @feedRecommendedBadge.
  ///
  /// In fr, this message translates to:
  /// **'Recommandé'**
  String get feedRecommendedBadge;

  /// No description provided for @filterAbandoned.
  ///
  /// In fr, this message translates to:
  /// **'Abandonnés'**
  String get filterAbandoned;

  /// No description provided for @abandonedBooks.
  ///
  /// In fr, this message translates to:
  /// **'Livres abandonnés'**
  String get abandonedBooks;

  /// No description provided for @noAbandonedBooks.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre abandonné'**
  String get noAbandonedBooks;

  /// No description provided for @abandonBookAction.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner ce livre'**
  String get abandonBookAction;

  /// No description provided for @abandonBookConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner ce livre ?'**
  String get abandonBookConfirmTitle;

  /// No description provided for @abandonBookConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu pourras le reprendre plus tard depuis ta bibliothèque.'**
  String get abandonBookConfirmBody;

  /// No description provided for @abandonBookConfirmYes.
  ///
  /// In fr, this message translates to:
  /// **'Oui, j\'arrête'**
  String get abandonBookConfirmYes;

  /// No description provided for @abandonSheetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu abandonnes ce livre'**
  String get abandonSheetTitle;

  /// No description provided for @abandonSheetSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Une note quand même ? C\'est optionnel.'**
  String get abandonSheetSubtitle;

  /// No description provided for @watchCatchupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lecture depuis ta Watch'**
  String get watchCatchupTitle;

  /// No description provided for @watchCatchupBody.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min enregistrées depuis ton Apple Watch. Complète les pages pour mettre à jour ta progression.'**
  String watchCatchupBody(int minutes);

  /// No description provided for @watchCatchupStartPage.
  ///
  /// In fr, this message translates to:
  /// **'Page de début'**
  String get watchCatchupStartPage;

  /// No description provided for @watchCatchupEndPage.
  ///
  /// In fr, this message translates to:
  /// **'Page de fin'**
  String get watchCatchupEndPage;

  /// No description provided for @watchCatchupScan.
  ///
  /// In fr, this message translates to:
  /// **'Scanner la page'**
  String get watchCatchupScan;

  /// No description provided for @watchCatchupSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get watchCatchupSave;

  /// No description provided for @watchCatchupSkip.
  ///
  /// In fr, this message translates to:
  /// **'Ignorer'**
  String get watchCatchupSkip;

  /// No description provided for @watchCatchupEnterPages.
  ///
  /// In fr, this message translates to:
  /// **'Indique les pages de début et de fin.'**
  String get watchCatchupEnterPages;

  /// No description provided for @watchCatchupOcrFailed.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de page non détecté, réessaie ou saisis-le à la main.'**
  String get watchCatchupOcrFailed;

  /// No description provided for @watchCatchupError.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement impossible. Réessaie.'**
  String get watchCatchupError;

  /// No description provided for @addPastSessionButton.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une lecture passée'**
  String get addPastSessionButton;

  /// No description provided for @addPastSessionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lecture passée'**
  String get addPastSessionTitle;

  /// No description provided for @addPastSessionDuration.
  ///
  /// In fr, this message translates to:
  /// **'Combien de temps as-tu lu ?'**
  String get addPastSessionDuration;

  /// No description provided for @addPastSessionCustomDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée (minutes)'**
  String get addPastSessionCustomDuration;

  /// No description provided for @addPastSessionToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get addPastSessionToday;

  /// No description provided for @addPastSessionSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer la lecture'**
  String get addPastSessionSave;

  /// No description provided for @addPastSessionSaved.
  ///
  /// In fr, this message translates to:
  /// **'Lecture enregistrée !'**
  String get addPastSessionSaved;

  /// No description provided for @addPastSessionEnterDuration.
  ///
  /// In fr, this message translates to:
  /// **'Indique la durée de ta lecture.'**
  String get addPastSessionEnterDuration;

  /// No description provided for @addPastSessionBackdatedInfo.
  ///
  /// In fr, this message translates to:
  /// **'Cette lecture comptera dans tes stats mais pas pour ta flamme.'**
  String get addPastSessionBackdatedInfo;

  /// No description provided for @addPastSessionTooShortWarning.
  ///
  /// In fr, this message translates to:
  /// **'Moins de 2 min ou aucune page : cette lecture ne comptera pas pour ta flamme.'**
  String get addPastSessionTooShortWarning;

  /// No description provided for @addPastSessionActiveSessionError.
  ///
  /// In fr, this message translates to:
  /// **'Termine d\'abord ta session en cours sur ce livre.'**
  String get addPastSessionActiveSessionError;

  /// No description provided for @scanIsbnDetected.
  ///
  /// In fr, this message translates to:
  /// **'ISBN détecté : {code}'**
  String scanIsbnDetected(String code);

  /// No description provided for @scanNoBookForIsbn.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre trouvé pour cet ISBN. Essayez le scan de couverture.'**
  String get scanNoBookForIsbn;

  /// No description provided for @scanSearchError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de recherche : {error}'**
  String scanSearchError(String error);

  /// No description provided for @scanNoTextDetected.
  ///
  /// In fr, this message translates to:
  /// **'Aucun texte détecté sur la couverture.'**
  String get scanNoTextDetected;

  /// No description provided for @scanNoBookFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre trouvé. Essayez la recherche manuelle.'**
  String get scanNoBookFound;

  /// No description provided for @scanIsbnTitle.
  ///
  /// In fr, this message translates to:
  /// **'Scanner ISBN'**
  String get scanIsbnTitle;

  /// No description provided for @scanCoverTitle.
  ///
  /// In fr, this message translates to:
  /// **'Scanner couverture'**
  String get scanCoverTitle;

  /// No description provided for @manualSearchTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Recherche manuelle'**
  String get manualSearchTooltip;

  /// No description provided for @coverLabel.
  ///
  /// In fr, this message translates to:
  /// **'Couverture'**
  String get coverLabel;

  /// No description provided for @scanPaused.
  ///
  /// In fr, this message translates to:
  /// **'Scanner en pause'**
  String get scanPaused;

  /// No description provided for @scanPointCamera.
  ///
  /// In fr, this message translates to:
  /// **'Pointez la caméra vers le code-barres ISBN'**
  String get scanPointCamera;

  /// No description provided for @scanBarcodeHint.
  ///
  /// In fr, this message translates to:
  /// **'(au dos du livre, commence par 978 ou 979)'**
  String get scanBarcodeHint;

  /// No description provided for @scanNoBarcodeHint.
  ///
  /// In fr, this message translates to:
  /// **'Pas de code-barres ? Utilisez l\'onglet \"Couverture\"'**
  String get scanNoBarcodeHint;

  /// No description provided for @scanAnalyzingCover.
  ///
  /// In fr, this message translates to:
  /// **'Analyse de la couverture...'**
  String get scanAnalyzingCover;

  /// No description provided for @scanScannedCover.
  ///
  /// In fr, this message translates to:
  /// **'Couverture scannée :'**
  String get scanScannedCover;

  /// No description provided for @scanDetectedText.
  ///
  /// In fr, this message translates to:
  /// **'Texte détecté'**
  String get scanDetectedText;

  /// No description provided for @scanPhotographCover.
  ///
  /// In fr, this message translates to:
  /// **'Photographiez la couverture'**
  String get scanPhotographCover;

  /// No description provided for @scanCoverExplain.
  ///
  /// In fr, this message translates to:
  /// **'On détecte le titre et trouve le livre'**
  String get scanCoverExplain;

  /// No description provided for @scanStepDetection.
  ///
  /// In fr, this message translates to:
  /// **'Détection'**
  String get scanStepDetection;

  /// No description provided for @scanStepSearch.
  ///
  /// In fr, this message translates to:
  /// **'Recherche'**
  String get scanStepSearch;

  /// No description provided for @scanIsbnAutoDetect.
  ///
  /// In fr, this message translates to:
  /// **'Si l\'ISBN est visible, il sera détecté automatiquement'**
  String get scanIsbnAutoDetect;

  /// No description provided for @scanResults.
  ///
  /// In fr, this message translates to:
  /// **'Résultats :'**
  String get scanResults;

  /// No description provided for @bookAddedShort.
  ///
  /// In fr, this message translates to:
  /// **'{title} ajouté'**
  String bookAddedShort(String title);

  /// No description provided for @emptyLibraryUseSearch.
  ///
  /// In fr, this message translates to:
  /// **'Utilise l\'onglet Rechercher pour trouver et ajouter des livres.'**
  String get emptyLibraryUseSearch;

  /// No description provided for @searchBookByTitleAuthorHint.
  ///
  /// In fr, this message translates to:
  /// **'Recherche un livre par titre ou auteur'**
  String get searchBookByTitleAuthorHint;

  /// No description provided for @chooseCoverTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une couverture'**
  String get chooseCoverTitle;

  /// No description provided for @noCoversAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Aucune couverture disponible'**
  String get noCoversAvailable;

  /// No description provided for @coversComingSoon.
  ///
  /// In fr, this message translates to:
  /// **'La bibliothèque sera bientôt enrichie.'**
  String get coversComingSoon;

  /// No description provided for @bookHiddenFromOthers.
  ///
  /// In fr, this message translates to:
  /// **'Livre masqué des autres utilisateurs'**
  String get bookHiddenFromOthers;

  /// No description provided for @bookVisibleToOthers.
  ///
  /// In fr, this message translates to:
  /// **'Livre visible pour les autres utilisateurs'**
  String get bookVisibleToOthers;

  /// No description provided for @errorUpdating.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la mise à jour'**
  String get errorUpdating;

  /// No description provided for @markBookFinishedQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Marquer ce livre comme terminé ?'**
  String get markBookFinishedQuestion;

  /// No description provided for @bookMarkedFinished.
  ///
  /// In fr, this message translates to:
  /// **'Livre marqué comme terminé !'**
  String get bookMarkedFinished;

  /// No description provided for @bookHiddenTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Livre masqué aux autres'**
  String get bookHiddenTooltip;

  /// No description provided for @hideBookTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Masquer ce livre'**
  String get hideBookTooltip;

  /// No description provided for @kindleBook.
  ///
  /// In fr, this message translates to:
  /// **'Livre Kindle'**
  String get kindleBook;

  /// No description provided for @scannedBook.
  ///
  /// In fr, this message translates to:
  /// **'Livre scanné'**
  String get scannedBook;

  /// No description provided for @addGenre.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un genre'**
  String get addGenre;

  /// No description provided for @sessionStartedAtPage.
  ///
  /// In fr, this message translates to:
  /// **'Commencée à la page {page}'**
  String sessionStartedAtPage(int page);

  /// No description provided for @sinceDuration.
  ///
  /// In fr, this message translates to:
  /// **'Depuis {duration}'**
  String sinceDuration(String duration);

  /// No description provided for @endThisReading.
  ///
  /// In fr, this message translates to:
  /// **'Terminer cette lecture'**
  String get endThisReading;

  /// No description provided for @progressPhotoHint.
  ///
  /// In fr, this message translates to:
  /// **'Suivez votre progression en prenant une photo ou en saisissant le numéro de page.'**
  String get progressPhotoHint;

  /// No description provided for @markAsFinished.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme terminé'**
  String get markAsFinished;

  /// No description provided for @currentlyAtPage.
  ///
  /// In fr, this message translates to:
  /// **'Actuellement à la page {page}'**
  String currentlyAtPage(String page);

  /// No description provided for @remainingAiSummaries.
  ///
  /// In fr, this message translates to:
  /// **'{count}/{max} résumés restants'**
  String remainingAiSummaries(int count, int max);

  /// No description provided for @noAnnotationsForBook.
  ///
  /// In fr, this message translates to:
  /// **'Aucune annotation pour ce livre.\nAnnotez pendant vos sessions !'**
  String get noAnnotationsForBook;

  /// No description provided for @aiSheetExplain.
  ///
  /// In fr, this message translates to:
  /// **'L\'IA analyse vos {count} annotations pour créer une fiche de lecture personnalisée : thèmes clés, citations marquantes, progression et synthèse.'**
  String aiSheetExplain(int count);

  /// No description provided for @generateMySheet.
  ///
  /// In fr, this message translates to:
  /// **'Générer ma fiche'**
  String get generateMySheet;

  /// No description provided for @regenerate.
  ///
  /// In fr, this message translates to:
  /// **'Régénérer'**
  String get regenerate;

  /// No description provided for @sheetTakeaways.
  ///
  /// In fr, this message translates to:
  /// **'Idées à retenir'**
  String get sheetTakeaways;

  /// No description provided for @sheetOpenQuestions.
  ///
  /// In fr, this message translates to:
  /// **'Questions ouvertes'**
  String get sheetOpenQuestions;

  /// No description provided for @sheetSentToNotion.
  ///
  /// In fr, this message translates to:
  /// **'Fiche envoyée vers Notion !'**
  String get sheetSentToNotion;

  /// No description provided for @aiSummaryLabel.
  ///
  /// In fr, this message translates to:
  /// **'Résumé IA'**
  String get aiSummaryLabel;

  /// No description provided for @summarizing.
  ///
  /// In fr, this message translates to:
  /// **'Résumé en cours...'**
  String get summarizing;

  /// No description provided for @summarizeAction.
  ///
  /// In fr, this message translates to:
  /// **'Résumer'**
  String get summarizeAction;

  /// No description provided for @usedMonthlySummaries.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez utilisé vos {count} résumés du mois'**
  String usedMonthlySummaries(int count);

  /// No description provided for @premiumSummariesUpsell.
  ///
  /// In fr, this message translates to:
  /// **'Passez en Premium pour résumer tous vos passages sans limite'**
  String get premiumSummariesUpsell;

  /// No description provided for @retryNextMonth.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer le mois prochain'**
  String get retryNextMonth;

  /// No description provided for @addedToListNamed.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté à \"{title}\"'**
  String addedToListNamed(String title);

  /// No description provided for @barcodeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code-barres'**
  String get barcodeLabel;

  /// No description provided for @scanStepPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo'**
  String get scanStepPhoto;

  /// No description provided for @chooseGenre.
  ///
  /// In fr, this message translates to:
  /// **'Choisir le genre'**
  String get chooseGenre;

  /// No description provided for @profileCurrentSection.
  ///
  /// In fr, this message translates to:
  /// **'En ce moment'**
  String get profileCurrentSection;

  /// No description provided for @profileCurrentSince.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{depuis 1 jour} other{depuis {count} jours}}'**
  String profileCurrentSince(int count);

  /// No description provided for @profilePageProgress.
  ///
  /// In fr, this message translates to:
  /// **'p. {current} / {total}'**
  String profilePageProgress(int current, int total);

  /// No description provided for @profileFavoritesSection.
  ///
  /// In fr, this message translates to:
  /// **'Ses coups de cœur'**
  String get profileFavoritesSection;

  /// No description provided for @profileCommonSection.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez lu les deux'**
  String get profileCommonSection;

  /// No description provided for @profileCommonSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Les livres présents dans vos deux bibliothèques'**
  String get profileCommonSubtitle;

  /// No description provided for @profileYouLabel.
  ///
  /// In fr, this message translates to:
  /// **'Toi'**
  String get profileYouLabel;

  /// No description provided for @profileLibrarySection.
  ///
  /// In fr, this message translates to:
  /// **'Sa bibliothèque'**
  String get profileLibrarySection;

  /// No description provided for @profileToReadChip.
  ///
  /// In fr, this message translates to:
  /// **'Envies'**
  String get profileToReadChip;

  /// No description provided for @profileSeeFullLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Voir toute sa bibliothèque'**
  String get profileSeeFullLibrary;

  /// No description provided for @memberSinceDays.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Membre depuis 1 jour} other{Membre depuis {count} jours}}'**
  String memberSinceDays(int count);

  /// No description provided for @memberSinceWeeks.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Membre depuis 1 semaine} other{Membre depuis {count} semaines}}'**
  String memberSinceWeeks(int count);

  /// No description provided for @memberSinceMonths.
  ///
  /// In fr, this message translates to:
  /// **'Membre depuis {count} mois'**
  String memberSinceMonths(int count);

  /// No description provided for @memberSinceYears.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Membre depuis 1 an} other{Membre depuis {count} ans}}'**
  String memberSinceYears(int count);

  /// No description provided for @profileTheirRating.
  ///
  /// In fr, this message translates to:
  /// **'Sa note'**
  String get profileTheirRating;

  /// No description provided for @sessionPageRange.
  ///
  /// In fr, this message translates to:
  /// **'p. {start} → {end}'**
  String sessionPageRange(int start, int end);

  /// No description provided for @chooseNameTitle.
  ///
  /// In fr, this message translates to:
  /// **'Comment veux-tu apparaître ?'**
  String get chooseNameTitle;

  /// No description provided for @chooseNameSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'C\'est le nom que verront tes amis et les autres lecteurs sur LexDay.'**
  String get chooseNameSubtitle;

  /// No description provided for @nameRejected.
  ///
  /// In fr, this message translates to:
  /// **'Ce pseudo n\'a pas pu être accepté. Essaie-en un autre.'**
  String get nameRejected;

  /// No description provided for @feedbackTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Donner mon avis'**
  String get feedbackTooltip;

  /// No description provided for @feedbackSheetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Donner mon avis'**
  String get feedbackSheetTitle;

  /// No description provided for @feedbackSheetSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Un bug, une idée, quelque chose qui te gêne ? Dis-nous tout — chaque retour nous aide à améliorer LexDay.'**
  String get feedbackSheetSubtitle;

  /// No description provided for @feedbackMessageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ton message'**
  String get feedbackMessageLabel;

  /// No description provided for @feedbackMessageHint.
  ///
  /// In fr, this message translates to:
  /// **'Écris ton retour ici…'**
  String get feedbackMessageHint;

  /// No description provided for @feedbackSubmitButton.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get feedbackSubmitButton;

  /// No description provided for @feedbackSentMessage.
  ///
  /// In fr, this message translates to:
  /// **'Merci pour ton retour !'**
  String get feedbackSentMessage;

  /// No description provided for @feedbackErrorMessage.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'envoyer ton retour. Réessaie.'**
  String get feedbackErrorMessage;

  /// No description provided for @fabLogPastRead.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai lu'**
  String get fabLogPastRead;

  /// No description provided for @highlightTitle.
  ///
  /// In fr, this message translates to:
  /// **'Surligne le passage'**
  String get highlightTitle;

  /// No description provided for @highlightAnalyzing.
  ///
  /// In fr, this message translates to:
  /// **'Lecture de la photo…'**
  String get highlightAnalyzing;

  /// No description provided for @highlightHint.
  ///
  /// In fr, this message translates to:
  /// **'Glisse ton doigt sur le passage'**
  String get highlightHint;

  /// No description provided for @highlightNoText.
  ///
  /// In fr, this message translates to:
  /// **'Aucun texte détecté. Essaie une photo plus nette, ou laisse l\'IA relire la page.'**
  String get highlightNoText;

  /// No description provided for @highlightSelectAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout sélectionner'**
  String get highlightSelectAll;

  /// No description provided for @highlightClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get highlightClear;

  /// No description provided for @highlightUse.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser'**
  String get highlightUse;

  /// No description provided for @highlightOneWord.
  ///
  /// In fr, this message translates to:
  /// **'1 mot surligné'**
  String get highlightOneWord;

  /// No description provided for @highlightWordCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} mots surlignés'**
  String highlightWordCount(int count);

  /// No description provided for @highlightEnhanceAi.
  ///
  /// In fr, this message translates to:
  /// **'Corriger avec l\'IA'**
  String get highlightEnhanceAi;

  /// No description provided for @highlightExtractAi.
  ///
  /// In fr, this message translates to:
  /// **'Lire avec l\'IA'**
  String get highlightExtractAi;

  /// No description provided for @highlightEnhancing.
  ///
  /// In fr, this message translates to:
  /// **'Relecture…'**
  String get highlightEnhancing;

  /// No description provided for @highlightAiDone.
  ///
  /// In fr, this message translates to:
  /// **'Passage relu par l\'IA'**
  String get highlightAiDone;

  /// No description provided for @highlightAiLabel.
  ///
  /// In fr, this message translates to:
  /// **'Texte relu par l\'IA'**
  String get highlightAiLabel;

  /// No description provided for @highlightModeMove.
  ///
  /// In fr, this message translates to:
  /// **'Zoomer / déplacer'**
  String get highlightModeMove;

  /// No description provided for @highlightModeSelect.
  ///
  /// In fr, this message translates to:
  /// **'Surligner'**
  String get highlightModeSelect;

  /// No description provided for @highlightImageError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir cette photo.'**
  String get highlightImageError;

  /// No description provided for @highlightRetakePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre la photo'**
  String get highlightRetakePhoto;

  /// No description provided for @takePhotoAction.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une photo'**
  String get takePhotoAction;

  /// No description provided for @editHighlight.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le surlignage'**
  String get editHighlight;

  /// No description provided for @pageDetectedSuggestion.
  ///
  /// In fr, this message translates to:
  /// **'Page {page} détectée'**
  String pageDetectedSuggestion(int page);

  /// No description provided for @capturePassageFab.
  ///
  /// In fr, this message translates to:
  /// **'Garder un passage'**
  String get capturePassageFab;

  /// No description provided for @capturePassageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Garder ce passage'**
  String get capturePassageTitle;

  /// No description provided for @capturePassageSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get capturePassageSave;

  /// No description provided for @capturePassageSaved.
  ///
  /// In fr, this message translates to:
  /// **'Passage gardé'**
  String get capturePassageSaved;

  /// No description provided for @capturePassageNoBook.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un livre'**
  String get capturePassageNoBook;

  /// No description provided for @capturePassageNeedBook.
  ///
  /// In fr, this message translates to:
  /// **'Choisis un livre pour ce passage.'**
  String get capturePassageNeedBook;

  /// No description provided for @capturePassagePageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Page'**
  String get capturePassagePageLabel;

  /// No description provided for @capturePassageChooseBook.
  ///
  /// In fr, this message translates to:
  /// **'Quel livre ?'**
  String get capturePassageChooseBook;

  /// No description provided for @capturePassageScanCover.
  ///
  /// In fr, this message translates to:
  /// **'Scanner la couverture d\'un nouveau livre'**
  String get capturePassageScanCover;

  /// No description provided for @capturePassageCameraError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir l\'appareil photo.'**
  String get capturePassageCameraError;

  /// No description provided for @myPassages.
  ///
  /// In fr, this message translates to:
  /// **'Mes passages'**
  String get myPassages;

  /// No description provided for @myPassagesSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher dans mes passages…'**
  String get myPassagesSearchHint;

  /// No description provided for @myPassagesNoResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucun passage ne correspond à cette recherche.'**
  String get myPassagesNoResult;

  /// No description provided for @myPassagesEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rien de gardé pour l\'instant'**
  String get myPassagesEmptyTitle;

  /// No description provided for @myPassagesEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Photographie une page, surligne le passage au doigt : il t\'attendra ici.'**
  String get myPassagesEmptyBody;

  /// No description provided for @myPassagesPage.
  ///
  /// In fr, this message translates to:
  /// **'p. {page}'**
  String myPassagesPage(int page);

  /// No description provided for @myPassagesCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier le texte'**
  String get myPassagesCopy;

  /// No description provided for @myPassagesCopied.
  ///
  /// In fr, this message translates to:
  /// **'Passage copié'**
  String get myPassagesCopied;

  /// No description provided for @myPassagesDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce passage ?'**
  String get myPassagesDeleteTitle;

  /// No description provided for @myPassagesDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'Le texte et la photo seront définitivement supprimés.'**
  String get myPassagesDeleteBody;

  /// No description provided for @myPassagesDeleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get myPassagesDeleteConfirm;

  /// No description provided for @myPassagesSourceKindle.
  ///
  /// In fr, this message translates to:
  /// **'Kindle'**
  String get myPassagesSourceKindle;

  /// No description provided for @myPassagesNoteLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ma note'**
  String get myPassagesNoteLabel;

  /// No description provided for @myPassagesUnknownBook.
  ///
  /// In fr, this message translates to:
  /// **'Livre inconnu'**
  String get myPassagesUnknownBook;

  /// No description provided for @myPassagesCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} passage{count, plural, =1{} other{s}}'**
  String myPassagesCount(int count);

  /// No description provided for @startPageOptionalLabel.
  ///
  /// In fr, this message translates to:
  /// **'PAGE DE DÉPART · FACULTATIF'**
  String get startPageOptionalLabel;

  /// No description provided for @willResumeAtPage.
  ///
  /// In fr, this message translates to:
  /// **'Tu reprendras à la page {page}'**
  String willResumeAtPage(int page);

  /// No description provided for @willStartAtBeginning.
  ///
  /// In fr, this message translates to:
  /// **'Tu commenceras au début'**
  String get willStartAtBeginning;

  /// No description provided for @abandonSessionElapsed.
  ///
  /// In fr, this message translates to:
  /// **'Tu lis depuis {duration}.'**
  String abandonSessionElapsed(String duration);

  /// No description provided for @abandonDeletesTime.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner supprime définitivement ce temps de lecture.'**
  String get abandonDeletesTime;

  /// No description provided for @abandonKeepReading.
  ///
  /// In fr, this message translates to:
  /// **'Continuer la lecture'**
  String get abandonKeepReading;

  /// No description provided for @abandonEndInstead.
  ///
  /// In fr, this message translates to:
  /// **'Terminer la session'**
  String get abandonEndInstead;

  /// No description provided for @abandonDiscard.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer quand même'**
  String get abandonDiscard;

  /// No description provided for @focusModeSettingsEntry.
  ///
  /// In fr, this message translates to:
  /// **'Mode sans distraction'**
  String get focusModeSettingsEntry;

  /// No description provided for @focusModeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mode sans distraction'**
  String get focusModeTitle;

  /// No description provided for @focusModeIntroTitle.
  ///
  /// In fr, this message translates to:
  /// **'Coupe les notifications pendant que tu lis'**
  String get focusModeIntroTitle;

  /// No description provided for @focusModeIntroBody.
  ///
  /// In fr, this message translates to:
  /// **'Avec deux automatisations dans l\'app Raccourcis d\'Apple, ton iPhone passe en « Ne pas déranger » dès que tu ouvres LexDay, et redevient normal quand tu la quittes. Réglage unique, en 2 minutes.'**
  String get focusModeIntroBody;

  /// No description provided for @focusModeAutomation1Title.
  ///
  /// In fr, this message translates to:
  /// **'À l\'ouverture de LexDay'**
  String get focusModeAutomation1Title;

  /// No description provided for @focusModeAutomation1Subtitle.
  ///
  /// In fr, this message translates to:
  /// **'Activer Ne pas déranger automatiquement'**
  String get focusModeAutomation1Subtitle;

  /// No description provided for @focusModeAutomation2Title.
  ///
  /// In fr, this message translates to:
  /// **'À la fermeture de LexDay'**
  String get focusModeAutomation2Title;

  /// No description provided for @focusModeAutomation2Subtitle.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver Ne pas déranger'**
  String get focusModeAutomation2Subtitle;

  /// No description provided for @focusModeStepOpenShortcuts.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre l\'app Raccourcis (préinstallée sur ton iPhone)'**
  String get focusModeStepOpenShortcuts;

  /// No description provided for @focusModeStepAutomationTab.
  ///
  /// In fr, this message translates to:
  /// **'Onglet « Automatisation », puis « Nouvelle automatisation »'**
  String get focusModeStepAutomationTab;

  /// No description provided for @focusModeStepChooseApp.
  ///
  /// In fr, this message translates to:
  /// **'Choisis « App », puis sélectionne LexDay'**
  String get focusModeStepChooseApp;

  /// No description provided for @focusModeStepIsOpened.
  ///
  /// In fr, this message translates to:
  /// **'Coche « Est ouverte » et « Exécuter immédiatement »'**
  String get focusModeStepIsOpened;

  /// No description provided for @focusModeStepIsClosed.
  ///
  /// In fr, this message translates to:
  /// **'Coche « Est fermée » et « Exécuter immédiatement »'**
  String get focusModeStepIsClosed;

  /// No description provided for @focusModeStepActionOn.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute l\'action « Régler le mode de concentration » → Ne pas déranger → Activer'**
  String get focusModeStepActionOn;

  /// No description provided for @focusModeStepActionOff.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute l\'action « Régler le mode de concentration » → Ne pas déranger → Désactiver'**
  String get focusModeStepActionOff;

  /// No description provided for @focusModeOpenShortcuts.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir Raccourcis'**
  String get focusModeOpenShortcuts;

  /// No description provided for @focusModeNote.
  ///
  /// In fr, this message translates to:
  /// **'Réglage 100 % iOS : LexDay n\'accède à rien et tu peux supprimer l\'automatisation à tout moment dans Raccourcis.'**
  String get focusModeNote;

  /// No description provided for @focusModeShortcutsUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir Raccourcis. Réinstalle-la depuis l\'App Store.'**
  String get focusModeShortcutsUnavailable;

  /// No description provided for @focusSuggestionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lire sans être dérangé ?'**
  String get focusSuggestionTitle;

  /// No description provided for @focusSuggestionBody.
  ///
  /// In fr, this message translates to:
  /// **'Ton iPhone peut passer en « Ne pas déranger » automatiquement à chaque session. Réglage unique, en 2 minutes.'**
  String get focusSuggestionBody;

  /// No description provided for @focusSuggestionCta.
  ///
  /// In fr, this message translates to:
  /// **'Voir comment'**
  String get focusSuggestionCta;

  /// No description provided for @onboardingFirstSessionReady.
  ///
  /// In fr, this message translates to:
  /// **'Prêt à lire ?'**
  String get onboardingFirstSessionReady;

  /// No description provided for @onboardingFirstSessionHint.
  ///
  /// In fr, this message translates to:
  /// **'5 minutes suffisent pour démarrer. Tu pourras t’arrêter quand tu veux.'**
  String get onboardingFirstSessionHint;

  /// No description provided for @onboardingFirstSessionCta.
  ///
  /// In fr, this message translates to:
  /// **'Lire 5 minutes maintenant'**
  String get onboardingFirstSessionCta;

  /// No description provided for @onboardingFirstSessionLater.
  ///
  /// In fr, this message translates to:
  /// **'Pas maintenant'**
  String get onboardingFirstSessionLater;

  /// No description provided for @onboardingNoBookTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tout est prêt !'**
  String get onboardingNoBookTitle;

  /// No description provided for @onboardingNoBookBody.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute un livre quand tu veux pour démarrer ta première session de lecture.'**
  String get onboardingNoBookBody;

  /// No description provided for @onboardingNoBookCta.
  ///
  /// In fr, this message translates to:
  /// **'C’est parti'**
  String get onboardingNoBookCta;

  /// No description provided for @onboardingReminderTitle.
  ///
  /// In fr, this message translates to:
  /// **'On te rappelle demain ?'**
  String get onboardingReminderTitle;

  /// No description provided for @onboardingReminderBody.
  ///
  /// In fr, this message translates to:
  /// **'Un seul rappel pour reprendre « {title} » — et rien d’autre tant que tu n’as pas lu.'**
  String onboardingReminderBody(String title);

  /// No description provided for @onboardingReminderYes.
  ///
  /// In fr, this message translates to:
  /// **'Oui, rappelle-moi'**
  String get onboardingReminderYes;

  /// No description provided for @onboardingReminderNo.
  ///
  /// In fr, this message translates to:
  /// **'Non merci'**
  String get onboardingReminderNo;

  /// No description provided for @onboardingReminderPick.
  ///
  /// In fr, this message translates to:
  /// **'Ou choisis quand tu lis :'**
  String get onboardingReminderPick;

  /// No description provided for @onboardingReminderTonight.
  ///
  /// In fr, this message translates to:
  /// **'Ce soir · 21h'**
  String get onboardingReminderTonight;

  /// No description provided for @onboardingReminderTomorrowMorning.
  ///
  /// In fr, this message translates to:
  /// **'Demain matin · 8h'**
  String get onboardingReminderTomorrowMorning;

  /// No description provided for @onboardingReminderTomorrowEvening.
  ///
  /// In fr, this message translates to:
  /// **'Demain soir · 21h'**
  String get onboardingReminderTomorrowEvening;

  /// No description provided for @onboardingReminderNone.
  ///
  /// In fr, this message translates to:
  /// **'Sans rappel'**
  String get onboardingReminderNone;

  /// No description provided for @onboardingBookInHandQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Tu as ton livre sous la main ?'**
  String get onboardingBookInHandQuestion;

  /// No description provided for @onboardingBookInHandHint.
  ///
  /// In fr, this message translates to:
  /// **'5 minutes suffisent pour démarrer. Sinon, on te le rappelle au bon moment.'**
  String get onboardingBookInHandHint;

  /// No description provided for @onboardingBookInHandYes.
  ///
  /// In fr, this message translates to:
  /// **'Oui, je lis 5 minutes'**
  String get onboardingBookInHandYes;

  /// No description provided for @onboardingBookInHandNo.
  ///
  /// In fr, this message translates to:
  /// **'Non, rappelle-moi ({slot})'**
  String onboardingBookInHandNo(String slot);

  /// No description provided for @onboardingRemindMeAt.
  ///
  /// In fr, this message translates to:
  /// **'Rappelle-moi : {slot}'**
  String onboardingRemindMeAt(String slot);

  /// No description provided for @firstSessionRetryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pas ton livre sous la main ?'**
  String get firstSessionRetryTitle;

  /// No description provided for @firstSessionRetryBody.
  ///
  /// In fr, this message translates to:
  /// **'Pas de souci. Choisis quand tu liras, on te le rappellera.'**
  String get firstSessionRetryBody;

  /// No description provided for @firstSessionRetryNotifBody.
  ///
  /// In fr, this message translates to:
  /// **'5 minutes de lecture ? Ton livre t’attend.'**
  String get firstSessionRetryNotifBody;

  /// No description provided for @onboardingReminderNotifTitle.
  ///
  /// In fr, this message translates to:
  /// **'C’est l’heure de lire 📖'**
  String get onboardingReminderNotifTitle;

  /// No description provided for @onboardingReminderNotifBody.
  ///
  /// In fr, this message translates to:
  /// **'5 minutes avec « {title} » ? Ton livre t’attend.'**
  String onboardingReminderNotifBody(String title);

  /// No description provided for @firstSessionGoalTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fixe-toi un petit objectif'**
  String get firstSessionGoalTitle;

  /// No description provided for @firstSessionGoalBody.
  ///
  /// In fr, this message translates to:
  /// **'Choisis-en un pour garder le rythme. Tu pourras le changer quand tu veux.'**
  String get firstSessionGoalBody;

  /// No description provided for @firstSessionGoalPresetMinutes.
  ///
  /// In fr, this message translates to:
  /// **'10 min par jour'**
  String get firstSessionGoalPresetMinutes;

  /// No description provided for @firstSessionGoalPresetDays.
  ///
  /// In fr, this message translates to:
  /// **'3 jours par semaine'**
  String get firstSessionGoalPresetDays;

  /// No description provided for @firstSessionGoalPresetBook.
  ///
  /// In fr, this message translates to:
  /// **'1 livre par mois'**
  String get firstSessionGoalPresetBook;

  /// No description provided for @firstSessionGoalLater.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get firstSessionGoalLater;

  /// No description provided for @firstSessionGoalSaved.
  ///
  /// In fr, this message translates to:
  /// **'Objectif enregistré ✓'**
  String get firstSessionGoalSaved;

  /// No description provided for @goalReminderTitle.
  ///
  /// In fr, this message translates to:
  /// **'On te rappelle pour ton objectif ?'**
  String get goalReminderTitle;

  /// No description provided for @goalReminderBody.
  ///
  /// In fr, this message translates to:
  /// **'Un rappel par jour pour tenir « {goal} », tant que tu n’as pas lu. Tu peux le couper quand tu veux dans les réglages.'**
  String goalReminderBody(String goal);

  /// No description provided for @friendChallengeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lis avec un ami'**
  String get friendChallengeTitle;

  /// No description provided for @friendChallengeBody.
  ///
  /// In fr, this message translates to:
  /// **'Un défi à deux, c\'est plus facile de s\'y tenir : 10 minutes par jour pendant 7 jours. On t\'écrit le message.'**
  String get friendChallengeBody;

  /// No description provided for @friendChallengeCta.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le défi'**
  String get friendChallengeCta;

  /// No description provided for @friendChallengeShareText.
  ///
  /// In fr, this message translates to:
  /// **'📚 Défi : on lit 10 minutes par jour pendant 7 jours ?\n\nJe suis sur LexDay pour suivre ma lecture, rejoins-moi et on se motive !\n{link}'**
  String friendChallengeShareText(String link);

  /// No description provided for @referralSmsText.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins-moi sur LexDay pour suivre nos lectures ensemble ! On gagne tous les deux 14 jours de premium : {link}'**
  String referralSmsText(String link);

  /// No description provided for @referralProgressTitle.
  ///
  /// In fr, this message translates to:
  /// **'Prochain palier : {target} amis'**
  String referralProgressTitle(int target);

  /// No description provided for @referralReward3.
  ///
  /// In fr, this message translates to:
  /// **'+1 mois de premium offert'**
  String get referralReward3;

  /// No description provided for @referralReward5.
  ///
  /// In fr, this message translates to:
  /// **'+3 mois de premium offerts'**
  String get referralReward5;

  /// No description provided for @referralProgressHint.
  ///
  /// In fr, this message translates to:
  /// **'Un ami compte dès qu\'il a terminé sa première session de lecture.'**
  String get referralProgressHint;

  /// No description provided for @referralProgressDone.
  ///
  /// In fr, this message translates to:
  /// **'Tous les paliers sont atteints. Merci de faire grandir LexDay 🎉'**
  String get referralProgressDone;

  /// No description provided for @referralPageHeadline.
  ///
  /// In fr, this message translates to:
  /// **'Invite un ami, gagnez tous les deux 14 jours de premium'**
  String get referralPageHeadline;

  /// No description provided for @referralPageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Partage ton code. Dès que ton ami commence à lire, vous recevez chacun 14 jours de premium.'**
  String get referralPageSubtitle;

  /// No description provided for @referralPageYourCode.
  ///
  /// In fr, this message translates to:
  /// **'Ton code'**
  String get referralPageYourCode;

  /// No description provided for @referralPageCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get referralPageCopy;

  /// No description provided for @referralPageCopied.
  ///
  /// In fr, this message translates to:
  /// **'Code copié !'**
  String get referralPageCopied;

  /// No description provided for @referralPageShareButton.
  ///
  /// In fr, this message translates to:
  /// **'Partager mon lien'**
  String get referralPageShareButton;

  /// No description provided for @referralPageShareSubject.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins-moi sur LexDay'**
  String get referralPageShareSubject;

  /// No description provided for @referralPageInvited.
  ///
  /// In fr, this message translates to:
  /// **'Amis invités'**
  String get referralPageInvited;

  /// No description provided for @referralPageRewards.
  ///
  /// In fr, this message translates to:
  /// **'Récompenses'**
  String get referralPageRewards;

  /// No description provided for @referralPageHaveCode.
  ///
  /// In fr, this message translates to:
  /// **'Tu as un code ?'**
  String get referralPageHaveCode;

  /// No description provided for @referralPagePasteTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Coller le code'**
  String get referralPagePasteTooltip;

  /// No description provided for @referralPageValidate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get referralPageValidate;

  /// No description provided for @referralPageNoClipboardCode.
  ///
  /// In fr, this message translates to:
  /// **'Aucun code valide dans le presse-papier'**
  String get referralPageNoClipboardCode;

  /// No description provided for @referralPageApplied.
  ///
  /// In fr, this message translates to:
  /// **'Code appliqué ! Commence à lire pour débloquer vos 14 jours de premium.'**
  String get referralPageApplied;

  /// No description provided for @referralPageInvalidCode.
  ///
  /// In fr, this message translates to:
  /// **'Ce code n\'existe pas.'**
  String get referralPageInvalidCode;

  /// No description provided for @referralPageSelfReferral.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne peux pas utiliser ton propre code.'**
  String get referralPageSelfReferral;

  /// No description provided for @referralPageAlreadyReferred.
  ///
  /// In fr, this message translates to:
  /// **'Tu as déjà utilisé un code de parrainage.'**
  String get referralPageAlreadyReferred;

  /// No description provided for @referralPageNotEligible.
  ///
  /// In fr, this message translates to:
  /// **'Le parrainage est réservé aux nouveaux comptes.'**
  String get referralPageNotEligible;

  /// No description provided for @referralPageError.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue. Réessaie.'**
  String get referralPageError;

  /// No description provided for @referralPromptBookTitle.
  ///
  /// In fr, this message translates to:
  /// **'Et si vous lisiez le prochain à deux ?'**
  String get referralPromptBookTitle;

  /// No description provided for @referralPromptBookBody.
  ///
  /// In fr, this message translates to:
  /// **'Envoie un message à un ami qui aime lire : vous gagnez chacun 14 jours de premium dès qu\'il commence à lire.'**
  String get referralPromptBookBody;

  /// No description provided for @referralPromptStreakTitle.
  ///
  /// In fr, this message translates to:
  /// **'{days} jours de lecture d\'affilée 🔥'**
  String referralPromptStreakTitle(int days);

  /// No description provided for @referralPromptStreakBody.
  ///
  /// In fr, this message translates to:
  /// **'C\'est plus facile de tenir à deux. Invite un ami : vous gagnez chacun 14 jours de premium dès qu\'il commence à lire.'**
  String get referralPromptStreakBody;

  /// No description provided for @referralBookShareText.
  ///
  /// In fr, this message translates to:
  /// **'📚 Je viens de terminer « {title} » ! On lit le prochain ensemble ? Je suis mes lectures avec LexDay : rejoins-moi, on gagne tous les deux 14 jours de premium quand tu commences à lire.\n{link}'**
  String referralBookShareText(String title, String link);

  /// No description provided for @referralStreakShareText.
  ///
  /// In fr, this message translates to:
  /// **'🔥 {days} jours de lecture d\'affilée ! Tu me suis ? Je tiens le rythme avec LexDay : rejoins-moi, on gagne tous les deux 14 jours de premium quand tu commences à lire.\n{link}'**
  String referralStreakShareText(int days, String link);

  /// No description provided for @referralPromptChallengeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Défi réussi 🎉'**
  String get referralPromptChallengeTitle;

  /// No description provided for @referralPromptChallengeBody.
  ///
  /// In fr, this message translates to:
  /// **'Prêt pour le prochain ? Invite un ami à te suivre : vous gagnez chacun 14 jours de premium dès qu\'il commence à lire.'**
  String get referralPromptChallengeBody;

  /// No description provided for @referralChallengeShareText.
  ///
  /// In fr, this message translates to:
  /// **'🎯 Je viens de réussir mon défi lecture sur LexDay ! Tu fais le prochain avec moi ? On gagne tous les deux 14 jours de premium quand tu commences à lire.\n{link}'**
  String referralChallengeShareText(String link);

  /// No description provided for @referralShareCodeLine.
  ///
  /// In fr, this message translates to:
  /// **'Mon code de parrainage : {code}'**
  String referralShareCodeLine(String code);

  /// No description provided for @referralPromptCta.
  ///
  /// In fr, this message translates to:
  /// **'Inviter un ami'**
  String get referralPromptCta;

  /// No description provided for @referralPromptShareText.
  ///
  /// In fr, this message translates to:
  /// **'📚 Je suis mes lectures avec LexDay. Rejoins-moi : on gagne tous les deux 14 jours de premium quand tu commences à lire !\n{link}'**
  String referralPromptShareText(String link);

  /// No description provided for @referralInviteTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Inviter un ami'**
  String get referralInviteTooltip;

  /// No description provided for @ffTitleAdvancedReactions.
  ///
  /// In fr, this message translates to:
  /// **'Réactions avancées'**
  String get ffTitleAdvancedReactions;

  /// No description provided for @ffTitleFlowManualFreeze.
  ///
  /// In fr, this message translates to:
  /// **'Freeze manuel'**
  String get ffTitleFlowManualFreeze;

  /// No description provided for @ffTitleAdvancedStats.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques avancées'**
  String get ffTitleAdvancedStats;

  /// No description provided for @ffTitleCustomThemes.
  ///
  /// In fr, this message translates to:
  /// **'Thèmes personnalisés'**
  String get ffTitleCustomThemes;

  /// No description provided for @ffTitlePremiumBadges.
  ///
  /// In fr, this message translates to:
  /// **'Badges Premium'**
  String get ffTitlePremiumBadges;

  /// No description provided for @ffTitleFlowHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique du flow'**
  String get ffTitleFlowHistory;

  /// No description provided for @ffTitleKindleAutoSync.
  ///
  /// In fr, this message translates to:
  /// **'Sync Kindle automatique'**
  String get ffTitleKindleAutoSync;

  /// No description provided for @ffTitleCustomLists.
  ///
  /// In fr, this message translates to:
  /// **'Listes de lecture'**
  String get ffTitleCustomLists;

  /// No description provided for @ffTitleAiChat.
  ///
  /// In fr, this message translates to:
  /// **'Muse - Conseillère lecture'**
  String get ffTitleAiChat;

  /// No description provided for @ffTitleAiSummary.
  ///
  /// In fr, this message translates to:
  /// **'Résumés IA'**
  String get ffTitleAiSummary;

  /// No description provided for @ffTitleReadingSheet.
  ///
  /// In fr, this message translates to:
  /// **'Fiche de lecture IA'**
  String get ffTitleReadingSheet;

  /// No description provided for @ffDescAdvancedReactions.
  ///
  /// In fr, this message translates to:
  /// **'Réagis aux activités de tes amis avec des emojis uniques'**
  String get ffDescAdvancedReactions;

  /// No description provided for @ffDescFlowManualFreeze.
  ///
  /// In fr, this message translates to:
  /// **'Protège manuellement ton flow quand tu ne peux pas lire'**
  String get ffDescFlowManualFreeze;

  /// No description provided for @ffDescAdvancedStats.
  ///
  /// In fr, this message translates to:
  /// **'Accède à des statistiques détaillées sur ta lecture'**
  String get ffDescAdvancedStats;

  /// No description provided for @ffDescCustomThemes.
  ///
  /// In fr, this message translates to:
  /// **'Personnalise l\'apparence de ton application'**
  String get ffDescCustomThemes;

  /// No description provided for @ffDescPremiumBadges.
  ///
  /// In fr, this message translates to:
  /// **'Débloque 65+ badges exclusifs, animés et secrets'**
  String get ffDescPremiumBadges;

  /// No description provided for @ffDescFlowHistory.
  ///
  /// In fr, this message translates to:
  /// **'Navigue dans tout ton historique de lecture mois par mois'**
  String get ffDescFlowHistory;

  /// No description provided for @ffDescKindleAutoSync.
  ///
  /// In fr, this message translates to:
  /// **'Synchronise automatiquement ta bibliothèque Kindle à chaque ouverture'**
  String get ffDescKindleAutoSync;

  /// No description provided for @ffDescCustomLists.
  ///
  /// In fr, this message translates to:
  /// **'Crée tes propres listes de lecture personnalisées'**
  String get ffDescCustomLists;

  /// No description provided for @ffDescAiChat.
  ///
  /// In fr, this message translates to:
  /// **'Discute avec Muse pour obtenir des recommandations de livres personnalisées'**
  String get ffDescAiChat;

  /// No description provided for @ffDescAiSummary.
  ///
  /// In fr, this message translates to:
  /// **'Résume tes passages annotés en un tap grâce à l\'IA'**
  String get ffDescAiSummary;

  /// No description provided for @ffDescReadingSheet.
  ///
  /// In fr, this message translates to:
  /// **'Une fiche pour chaque livre terminé, à partir de 3 questions ou de tes passages'**
  String get ffDescReadingSheet;

  /// No description provided for @ffFreeBasic.
  ///
  /// In fr, this message translates to:
  /// **'Basiques'**
  String get ffFreeBasic;

  /// No description provided for @ffFreeLocked.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillés'**
  String get ffFreeLocked;

  /// No description provided for @ffFreeAiChat.
  ///
  /// In fr, this message translates to:
  /// **'3 msg/mois'**
  String get ffFreeAiChat;

  /// No description provided for @ffFreeAiSummary.
  ///
  /// In fr, this message translates to:
  /// **'3/mois'**
  String get ffFreeAiSummary;

  /// No description provided for @ffFreeCustomLists.
  ///
  /// In fr, this message translates to:
  /// **'5 max'**
  String get ffFreeCustomLists;

  /// No description provided for @ffFreeCustomThemes.
  ///
  /// In fr, this message translates to:
  /// **'Clair / Sombre'**
  String get ffFreeCustomThemes;

  /// No description provided for @ffFreeManual.
  ///
  /// In fr, this message translates to:
  /// **'Manuel'**
  String get ffFreeManual;

  /// No description provided for @ffFreeSimpleCounter.
  ///
  /// In fr, this message translates to:
  /// **'Compteur simple'**
  String get ffFreeSimpleCounter;

  /// No description provided for @ffFreeLikes.
  ///
  /// In fr, this message translates to:
  /// **'Likes'**
  String get ffFreeLikes;

  /// No description provided for @ffFreeUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Non disponible'**
  String get ffFreeUnavailable;

  /// No description provided for @ffPremAdvancedStats.
  ///
  /// In fr, this message translates to:
  /// **'Anneaux, heatmap, graphiques'**
  String get ffPremAdvancedStats;

  /// No description provided for @ffPremPremiumBadges.
  ///
  /// In fr, this message translates to:
  /// **'Animés, secrets, genres'**
  String get ffPremPremiumBadges;

  /// No description provided for @ffPremUnlimited.
  ///
  /// In fr, this message translates to:
  /// **'Illimité'**
  String get ffPremUnlimited;

  /// No description provided for @ffPremUnlimitedPlural.
  ///
  /// In fr, this message translates to:
  /// **'Illimitées'**
  String get ffPremUnlimitedPlural;

  /// No description provided for @ffPremCustomThemes.
  ///
  /// In fr, this message translates to:
  /// **'Thèmes supplémentaires'**
  String get ffPremCustomThemes;

  /// No description provided for @ffPremAutomatic.
  ///
  /// In fr, this message translates to:
  /// **'Automatique'**
  String get ffPremAutomatic;

  /// No description provided for @ffPremFreezeHistory.
  ///
  /// In fr, this message translates to:
  /// **'Freeze + historique'**
  String get ffPremFreezeHistory;

  /// No description provided for @ffPremAdvancedReactions.
  ///
  /// In fr, this message translates to:
  /// **'Emojis personnalisés'**
  String get ffPremAdvancedReactions;

  /// No description provided for @ffPremReadingSheet.
  ///
  /// In fr, this message translates to:
  /// **'Illimitée'**
  String get ffPremReadingSheet;

  /// No description provided for @ffTitleShelfScan.
  ///
  /// In fr, this message translates to:
  /// **'Scan d\'étagère'**
  String get ffTitleShelfScan;

  /// No description provided for @ffDescShelfScan.
  ///
  /// In fr, this message translates to:
  /// **'Photographie tes étagères pour remplir ta bibliothèque'**
  String get ffDescShelfScan;

  /// No description provided for @ffFreeShelfScan.
  ///
  /// In fr, this message translates to:
  /// **'2/mois'**
  String get ffFreeShelfScan;

  /// No description provided for @ffPremShelfScan.
  ///
  /// In fr, this message translates to:
  /// **'60/mois'**
  String get ffPremShelfScan;

  /// No description provided for @kindlePremiumOffer.
  ///
  /// In fr, this message translates to:
  /// **'Ton Kindle est connecté. Avec Premium, il se synchronise tout seul à chaque ouverture de l\'app.'**
  String get kindlePremiumOffer;

  /// No description provided for @shelfScanLastFree.
  ///
  /// In fr, this message translates to:
  /// **'C\'était ton dernier scan gratuit du mois. Avec Premium, tu peux scanner jusqu\'à 60 étagères par mois.'**
  String get shelfScanLastFree;

  /// No description provided for @priceSlashYear.
  ///
  /// In fr, this message translates to:
  /// **'{price}/an'**
  String priceSlashYear(String price);

  /// No description provided for @priceSlashMonth.
  ///
  /// In fr, this message translates to:
  /// **'{price}/mois'**
  String priceSlashMonth(String price);

  /// No description provided for @listSuggestionSummer.
  ///
  /// In fr, this message translates to:
  /// **'À lire cet été'**
  String get listSuggestionSummer;

  /// No description provided for @listSuggestionFavorites.
  ///
  /// In fr, this message translates to:
  /// **'Coups de cœur'**
  String get listSuggestionFavorites;

  /// No description provided for @listSuggestionClassics.
  ///
  /// In fr, this message translates to:
  /// **'Mes classiques'**
  String get listSuggestionClassics;

  /// No description provided for @listSuggestionGifts.
  ///
  /// In fr, this message translates to:
  /// **'Idées cadeaux'**
  String get listSuggestionGifts;

  /// No description provided for @customizeList.
  ///
  /// In fr, this message translates to:
  /// **'Personnaliser'**
  String get customizeList;

  /// No description provided for @createListAddBooks.
  ///
  /// In fr, this message translates to:
  /// **'Créer et ajouter des livres'**
  String get createListAddBooks;

  /// No description provided for @addSelectionCount.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter ({count})'**
  String addSelectionCount(int count);

  /// No description provided for @firstSessionBannerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commence ta première session'**
  String get firstSessionBannerTitle;

  /// No description provided for @firstSessionBannerSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre « {title} » : 5 minutes suffisent, tu t’arrêtes quand tu veux.'**
  String firstSessionBannerSubtitle(String title);

  /// No description provided for @firstSessionBannerCta.
  ///
  /// In fr, this message translates to:
  /// **'Lire maintenant'**
  String get firstSessionBannerCta;

  /// No description provided for @shelfScanCta.
  ///
  /// In fr, this message translates to:
  /// **'Scanner mon étagère'**
  String get shelfScanCta;

  /// No description provided for @shelfScanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Scanner mon étagère'**
  String get shelfScanTitle;

  /// No description provided for @shelfScanIntroTitle.
  ///
  /// In fr, this message translates to:
  /// **'Crée ta bibliothèque en une photo'**
  String get shelfScanIntroTitle;

  /// No description provided for @shelfScanIntroBody.
  ///
  /// In fr, this message translates to:
  /// **'Photographie une étagère : on repère les livres, tu valides, et ils rejoignent ta bibliothèque dans « Lus ».'**
  String get shelfScanIntroBody;

  /// No description provided for @shelfScanTip1.
  ///
  /// In fr, this message translates to:
  /// **'Une étagère à la fois'**
  String get shelfScanTip1;

  /// No description provided for @shelfScanTip2.
  ///
  /// In fr, this message translates to:
  /// **'Bien de face, avec de la lumière'**
  String get shelfScanTip2;

  /// No description provided for @shelfScanTip3.
  ///
  /// In fr, this message translates to:
  /// **'Les tranches doivent être lisibles'**
  String get shelfScanTip3;

  /// No description provided for @shelfScanTakePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une photo'**
  String get shelfScanTakePhoto;

  /// No description provided for @shelfScanFromGallery.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans la galerie'**
  String get shelfScanFromGallery;

  /// No description provided for @shelfScanAnalyzing.
  ///
  /// In fr, this message translates to:
  /// **'Lecture des tranches…'**
  String get shelfScanAnalyzing;

  /// No description provided for @shelfScanResolving.
  ///
  /// In fr, this message translates to:
  /// **'Recherche des livres ({done}/{total})'**
  String shelfScanResolving(int done, int total);

  /// No description provided for @shelfScanNothingFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre reconnu sur cette photo. Rapproche-toi, évite les reflets et réessaie.'**
  String get shelfScanNothingFound;

  /// No description provided for @shelfScanFoundSummary.
  ///
  /// In fr, this message translates to:
  /// **'{found} livres repérés · {selected} sélectionnés'**
  String shelfScanFoundSummary(int found, int selected);

  /// No description provided for @shelfScanReviewHint.
  ///
  /// In fr, this message translates to:
  /// **'Touche une couverture pour la retirer.'**
  String get shelfScanReviewHint;

  /// No description provided for @shelfScanAlreadyInLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Déjà dans ta bibliothèque'**
  String get shelfScanAlreadyInLibrary;

  /// No description provided for @shelfScanNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Non retrouvé — cherche-le'**
  String get shelfScanNotFound;

  /// No description provided for @shelfScanUncertain.
  ///
  /// In fr, this message translates to:
  /// **'Lecture incertaine'**
  String get shelfScanUncertain;

  /// No description provided for @shelfScanWrongBook.
  ///
  /// In fr, this message translates to:
  /// **'Pas le bon livre ?'**
  String get shelfScanWrongBook;

  /// No description provided for @shelfScanAddCount.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter {count} livres'**
  String shelfScanAddCount(int count);

  /// No description provided for @shelfScanAdding.
  ///
  /// In fr, this message translates to:
  /// **'Ajout en cours ({done}/{total})'**
  String shelfScanAdding(int done, int total);

  /// No description provided for @shelfScanAddedTitle.
  ///
  /// In fr, this message translates to:
  /// **'{count} livres ajoutés'**
  String shelfScanAddedTitle(int count);

  /// No description provided for @shelfScanAddedFailed.
  ///
  /// In fr, this message translates to:
  /// **'{count} n\'ont pas pu être ajoutés.'**
  String shelfScanAddedFailed(int count);

  /// No description provided for @shelfScanStartTonight.
  ///
  /// In fr, this message translates to:
  /// **'Par lequel commences-tu ce soir ?'**
  String get shelfScanStartTonight;

  /// No description provided for @shelfScanDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get shelfScanDone;

  /// No description provided for @shelfScanAnother.
  ///
  /// In fr, this message translates to:
  /// **'Scanner une autre étagère'**
  String get shelfScanAnother;

  /// No description provided for @shelfScanLimitReached.
  ///
  /// In fr, this message translates to:
  /// **'Tu as atteint ta limite de scans d\'étagère ce mois-ci.'**
  String get shelfScanLimitReached;

  /// No description provided for @shelfScanSeePremium.
  ///
  /// In fr, this message translates to:
  /// **'Voir Premium'**
  String get shelfScanSeePremium;

  /// No description provided for @shelfScanError.
  ///
  /// In fr, this message translates to:
  /// **'Le scan a échoué. Réessaie dans un instant.'**
  String get shelfScanError;

  /// No description provided for @quickCommentGreatRead.
  ///
  /// In fr, this message translates to:
  /// **'Belle lecture ! 📚'**
  String get quickCommentGreatRead;

  /// No description provided for @quickCommentOnMyList.
  ///
  /// In fr, this message translates to:
  /// **'Il est dans ma liste 🔖'**
  String get quickCommentOnMyList;

  /// No description provided for @quickCommentDidYouLikeIt.
  ///
  /// In fr, this message translates to:
  /// **'Tu as aimé ?'**
  String get quickCommentDidYouLikeIt;

  /// No description provided for @quickCommentBravo.
  ///
  /// In fr, this message translates to:
  /// **'Bravo 👏'**
  String get quickCommentBravo;

  /// No description provided for @buddyReadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lire ensemble'**
  String get buddyReadTitle;

  /// No description provided for @buddyReadInviteCta.
  ///
  /// In fr, this message translates to:
  /// **'Lire ensemble'**
  String get buddyReadInviteCta;

  /// No description provided for @buddyReadInvited.
  ///
  /// In fr, this message translates to:
  /// **'Invitation envoyée'**
  String get buddyReadInvited;

  /// No description provided for @buddyReadInviteSent.
  ///
  /// In fr, this message translates to:
  /// **'Invitation envoyée à {name}'**
  String buddyReadInviteSent(String name);

  /// No description provided for @buddyReadInviteError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'envoyer l\'invitation.'**
  String get buddyReadInviteError;

  /// No description provided for @buddyReadActionError.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue. Réessaie dans un instant.'**
  String get buddyReadActionError;

  /// No description provided for @buddyReadInvitedYou.
  ///
  /// In fr, this message translates to:
  /// **'{name} t\'invite à lire « {title} » ensemble'**
  String buddyReadInvitedYou(String name, String title);

  /// No description provided for @buddyReadAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get buddyReadAccept;

  /// No description provided for @buddyReadDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get buddyReadDecline;

  /// No description provided for @buddyReadWaiting.
  ///
  /// In fr, this message translates to:
  /// **'En attente de {name} pour lire « {title} » ensemble'**
  String buddyReadWaiting(String name, String title);

  /// No description provided for @buddyReadCancelInvite.
  ///
  /// In fr, this message translates to:
  /// **'Annuler l\'invitation'**
  String get buddyReadCancelInvite;

  /// No description provided for @buddyReadStop.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter la lecture commune'**
  String get buddyReadStop;

  /// No description provided for @buddyReadYou.
  ///
  /// In fr, this message translates to:
  /// **'Toi'**
  String get buddyReadYou;

  /// No description provided for @buddyReadNotStarted.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore commencé'**
  String get buddyReadNotStarted;

  /// No description provided for @buddyReadPageProgress.
  ///
  /// In fr, this message translates to:
  /// **'p. {current} / {total}'**
  String buddyReadPageProgress(int current, int total);

  /// No description provided for @buddyReadPageOnly.
  ///
  /// In fr, this message translates to:
  /// **'p. {current}'**
  String buddyReadPageOnly(int current);

  /// No description provided for @buddyReadMinutesWeek.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min cette semaine'**
  String buddyReadMinutesWeek(int minutes);

  /// No description provided for @challengeDuoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Défi à deux'**
  String get challengeDuoTitle;

  /// No description provided for @challengeDuoRules.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min par jour pendant {days} jours'**
  String challengeDuoRules(int minutes, int days);

  /// No description provided for @challengeDuoCta.
  ///
  /// In fr, this message translates to:
  /// **'Défier {name}'**
  String challengeDuoCta(String name);

  /// No description provided for @challengeDuoInviteSent.
  ///
  /// In fr, this message translates to:
  /// **'Défi envoyé à {name}'**
  String challengeDuoInviteSent(String name);

  /// No description provided for @challengeDuoInviteError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'envoyer le défi.'**
  String get challengeDuoInviteError;

  /// No description provided for @challengeDuoActionError.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue. Réessaie dans un instant.'**
  String get challengeDuoActionError;

  /// No description provided for @challengeDuoInvitedYou.
  ///
  /// In fr, this message translates to:
  /// **'{name} te défie : {minutes} min de lecture par jour pendant {days} jours'**
  String challengeDuoInvitedYou(String name, int minutes, int days);

  /// No description provided for @challengeDuoAccept.
  ///
  /// In fr, this message translates to:
  /// **'Relever le défi'**
  String get challengeDuoAccept;

  /// No description provided for @challengeDuoDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get challengeDuoDecline;

  /// No description provided for @challengeDuoWaiting.
  ///
  /// In fr, this message translates to:
  /// **'En attente de {name}'**
  String challengeDuoWaiting(String name);

  /// No description provided for @challengeDuoCancelInvite.
  ///
  /// In fr, this message translates to:
  /// **'Annuler le défi'**
  String get challengeDuoCancelInvite;

  /// No description provided for @challengeDuoStop.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner le défi'**
  String get challengeDuoStop;

  /// No description provided for @challengeDuoYou.
  ///
  /// In fr, this message translates to:
  /// **'Toi'**
  String get challengeDuoYou;

  /// No description provided for @challengeDuoDayOf.
  ///
  /// In fr, this message translates to:
  /// **'Jour {current} sur {total}'**
  String challengeDuoDayOf(int current, int total);

  /// No description provided for @challengeDuoDaysProgress.
  ///
  /// In fr, this message translates to:
  /// **'{done} / {total} jours'**
  String challengeDuoDaysProgress(int done, int total);

  /// No description provided for @challengeDuoTodayLeft.
  ///
  /// In fr, this message translates to:
  /// **'Encore {minutes} min aujourd\'hui'**
  String challengeDuoTodayLeft(int minutes);

  /// No description provided for @challengeDuoTodayDone.
  ///
  /// In fr, this message translates to:
  /// **'Objectif du jour atteint ✓'**
  String get challengeDuoTodayDone;

  /// No description provided for @challengeDuoFinished.
  ///
  /// In fr, this message translates to:
  /// **'Défi terminé'**
  String get challengeDuoFinished;

  /// No description provided for @challengeDuoSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Défi réussi 🎉'**
  String get challengeDuoSuccess;

  /// No description provided for @challengeDuoProfilePending.
  ///
  /// In fr, this message translates to:
  /// **'Défi envoyé · en attente de réponse'**
  String get challengeDuoProfilePending;

  /// No description provided for @challengeDuoProfileActive.
  ///
  /// In fr, this message translates to:
  /// **'Défi en cours · {done} / {total} jours'**
  String challengeDuoProfileActive(int done, int total);

  /// No description provided for @importPastReadsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu as déjà des livres lus ailleurs ?'**
  String get importPastReadsTitle;

  /// No description provided for @importPastReadsBody.
  ///
  /// In fr, this message translates to:
  /// **'Importe ton export Goodreads ou StoryGraph : tes livres rejoignent ta bibliothèque et tes stats, sans apparaître dans le feed de tes amis.'**
  String get importPastReadsBody;

  /// No description provided for @importPastReadsCta.
  ///
  /// In fr, this message translates to:
  /// **'Importer mes lectures'**
  String get importPastReadsCta;

  /// No description provided for @importPastReadsSettingsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Importer depuis Goodreads / StoryGraph'**
  String get importPastReadsSettingsLabel;

  /// No description provided for @dataSection.
  ///
  /// In fr, this message translates to:
  /// **'Mes données'**
  String get dataSection;

  /// No description provided for @bookSeriesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Séries'**
  String get bookSeriesTitle;

  /// No description provided for @bookSeriesEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune série pour l\'instant'**
  String get bookSeriesEmptyTitle;

  /// No description provided for @bookSeriesEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Regroupe les tomes d\'une saga pour suivre ta progression et savoir quel tome lire ensuite. Ouvre un livre de ta bibliothèque et choisis « Ajouter à une série ».'**
  String get bookSeriesEmptyBody;

  /// No description provided for @bookSeriesProgress.
  ///
  /// In fr, this message translates to:
  /// **'{read}/{total} lus'**
  String bookSeriesProgress(int read, int total);

  /// No description provided for @bookSeriesVolume.
  ///
  /// In fr, this message translates to:
  /// **'Tome {n}'**
  String bookSeriesVolume(String n);

  /// No description provided for @bookSeriesNextVolume.
  ///
  /// In fr, this message translates to:
  /// **'Prochain tome'**
  String get bookSeriesNextVolume;

  /// No description provided for @bookSeriesStartVolume.
  ///
  /// In fr, this message translates to:
  /// **'Commencer le tome {n}'**
  String bookSeriesStartVolume(String n);

  /// No description provided for @bookSeriesMissingVolume.
  ///
  /// In fr, this message translates to:
  /// **'Tome {n} · pas dans ta bibliothèque'**
  String bookSeriesMissingVolume(String n);

  /// No description provided for @bookSeriesNextMissing.
  ///
  /// In fr, this message translates to:
  /// **'Le tome {n} n\'est pas dans ta bibliothèque'**
  String bookSeriesNextMissing(String n);

  /// No description provided for @bookSeriesSuggestTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à une série ?'**
  String get bookSeriesSuggestTitle;

  /// No description provided for @bookSeriesSuggestBody.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » : on dirait le tome {n}.'**
  String bookSeriesSuggestBody(String name, String n);

  /// No description provided for @bookSeriesSuggestBodyNoName.
  ///
  /// In fr, this message translates to:
  /// **'On dirait le tome {n} d\'une série.'**
  String bookSeriesSuggestBodyNoName(String n);

  /// No description provided for @bookSeriesAddCta.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à une série'**
  String get bookSeriesAddCta;

  /// No description provided for @bookSeriesInSeries.
  ///
  /// In fr, this message translates to:
  /// **'{name} · Tome {n}'**
  String bookSeriesInSeries(String name, String n);

  /// No description provided for @bookSeriesEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la série'**
  String get bookSeriesEdit;

  /// No description provided for @bookSeriesSheetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ranger dans une série'**
  String get bookSeriesSheetTitle;

  /// No description provided for @bookSeriesNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la série'**
  String get bookSeriesNameLabel;

  /// No description provided for @bookSeriesAuthorLabel.
  ///
  /// In fr, this message translates to:
  /// **'Auteur'**
  String get bookSeriesAuthorLabel;

  /// No description provided for @bookSeriesVolumeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Numéro du tome'**
  String get bookSeriesVolumeLabel;

  /// No description provided for @bookSeriesTotalLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de tomes (facultatif)'**
  String get bookSeriesTotalLabel;

  /// No description provided for @bookSeriesYourSeries.
  ///
  /// In fr, this message translates to:
  /// **'Tes séries'**
  String get bookSeriesYourSeries;

  /// No description provided for @bookSeriesNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle série'**
  String get bookSeriesNew;

  /// No description provided for @bookSeriesSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get bookSeriesSave;

  /// No description provided for @bookSeriesRemoveBook.
  ///
  /// In fr, this message translates to:
  /// **'Retirer de la série'**
  String get bookSeriesRemoveBook;

  /// No description provided for @bookSeriesDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la série'**
  String get bookSeriesDelete;

  /// No description provided for @bookSeriesDeleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Tes livres restent dans ta bibliothèque ; seul le regroupement est supprimé.'**
  String get bookSeriesDeleteConfirm;

  /// No description provided for @bookSeriesCompleted.
  ///
  /// In fr, this message translates to:
  /// **'Série terminée'**
  String get bookSeriesCompleted;

  /// No description provided for @bookSeriesReminderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Et si tu enchaînais ?'**
  String get bookSeriesReminderTitle;

  /// No description provided for @bookSeriesReminderBody.
  ///
  /// In fr, this message translates to:
  /// **'Prêt pour le tome {n} de {name} ?'**
  String bookSeriesReminderBody(String n, String name);

  /// No description provided for @bookSeriesInvalidVolume.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de tome invalide'**
  String get bookSeriesInvalidVolume;

  /// No description provided for @bookSeriesNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Donne un nom à la série'**
  String get bookSeriesNameRequired;

  /// No description provided for @readingCalendarTitle.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier de lecture'**
  String get readingCalendarTitle;

  /// No description provided for @readingCalendarEntrySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton mois en couvertures'**
  String get readingCalendarEntrySubtitle;

  /// No description provided for @readingCalendarToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get readingCalendarToday;

  /// No description provided for @readingCalendarDaysRead.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 jour lu} other{{count} jours lus}}'**
  String readingCalendarDaysRead(int count);

  /// No description provided for @readingCalendarBooksCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 livre} other{{count} livres}}'**
  String readingCalendarBooksCount(int count);

  /// No description provided for @readingCalendarPages.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 page} other{{count} pages}}'**
  String readingCalendarPages(int count);

  /// No description provided for @readingCalendarShelfTitle.
  ///
  /// In fr, this message translates to:
  /// **'L\'étagère du mois'**
  String get readingCalendarShelfTitle;

  /// No description provided for @readingCalendarEmptyMonth.
  ///
  /// In fr, this message translates to:
  /// **'Aucune lecture ce mois-ci'**
  String get readingCalendarEmptyMonth;

  /// No description provided for @readingCalendarLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger le calendrier'**
  String get readingCalendarLoadError;

  /// No description provided for @soloMode.
  ///
  /// In fr, this message translates to:
  /// **'🧘 Mode solo'**
  String get soloMode;

  /// No description provided for @soloModeOn.
  ///
  /// In fr, this message translates to:
  /// **'Tu lis pour toi : rien n\'est publié'**
  String get soloModeOn;

  /// No description provided for @soloModeOff.
  ///
  /// In fr, this message translates to:
  /// **'Tes lectures peuvent apparaître dans le feed de tes amis'**
  String get soloModeOff;

  /// No description provided for @soloModeInfo.
  ///
  /// In fr, this message translates to:
  /// **'Ton profil reste privé, tu n\'apparais ni dans la recherche ni dans les suggestions, et tes lectures ne sont plus publiées dans le feed. Ta flamme et tes statistiques restent intactes. Tes amis actuels gardent l\'accès à tes statistiques.'**
  String get soloModeInfo;

  /// No description provided for @soloModeEnabledSnack.
  ///
  /// In fr, this message translates to:
  /// **'Mode solo activé.'**
  String get soloModeEnabledSnack;

  /// No description provided for @soloModeDisabledSnack.
  ///
  /// In fr, this message translates to:
  /// **'Mode solo désactivé. Ton profil reste privé : tu peux le changer dans les réglages.'**
  String get soloModeDisabledSnack;

  /// No description provided for @badgeCatReadingTime.
  ///
  /// In fr, this message translates to:
  /// **'Temps de lecture'**
  String get badgeCatReadingTime;

  /// No description provided for @badgeCatHabit.
  ///
  /// In fr, this message translates to:
  /// **'Habitude de lecture'**
  String get badgeCatHabit;

  /// No description provided for @badgeCatGoals.
  ///
  /// In fr, this message translates to:
  /// **'Objectifs'**
  String get badgeCatGoals;

  /// No description provided for @badgeCatSocial.
  ///
  /// In fr, this message translates to:
  /// **'Social'**
  String get badgeCatSocial;

  /// No description provided for @badgeCatGenres.
  ///
  /// In fr, this message translates to:
  /// **'Exploration & Genres'**
  String get badgeCatGenres;

  /// No description provided for @badgeCatEngagement.
  ///
  /// In fr, this message translates to:
  /// **'Engagement'**
  String get badgeCatEngagement;

  /// No description provided for @badgeCatAnimated.
  ///
  /// In fr, this message translates to:
  /// **'Badges animés'**
  String get badgeCatAnimated;

  /// No description provided for @badgeCatSecret.
  ///
  /// In fr, this message translates to:
  /// **'Badges secrets'**
  String get badgeCatSecret;

  /// No description provided for @badgeCatStyle.
  ///
  /// In fr, this message translates to:
  /// **'Style & Personnalité'**
  String get badgeCatStyle;

  /// No description provided for @badgeCatMonthly.
  ///
  /// In fr, this message translates to:
  /// **'Challenges mensuels'**
  String get badgeCatMonthly;

  /// No description provided for @badgeCatYearly.
  ///
  /// In fr, this message translates to:
  /// **'Année & Récap'**
  String get badgeCatYearly;

  /// No description provided for @badgeCatAnniversary.
  ///
  /// In fr, this message translates to:
  /// **'Anniversaire'**
  String get badgeCatAnniversary;

  /// No description provided for @badgeCatAnnualBooks.
  ///
  /// In fr, this message translates to:
  /// **'Livres annuels'**
  String get badgeCatAnnualBooks;

  /// No description provided for @badgeCatOccasion.
  ///
  /// In fr, this message translates to:
  /// **'Occasions spéciales'**
  String get badgeCatOccasion;

  /// No description provided for @badgesHelpTitle.
  ///
  /// In fr, this message translates to:
  /// **'Comment ça marche ?'**
  String get badgesHelpTitle;

  /// No description provided for @badgesHelpRead.
  ///
  /// In fr, this message translates to:
  /// **'Lisez des livres et complétez des sessions pour débloquer des badges'**
  String get badgesHelpRead;

  /// No description provided for @badgesHelpLocked.
  ///
  /// In fr, this message translates to:
  /// **'Les badges verrouillés montrent votre progression'**
  String get badgesHelpLocked;

  /// No description provided for @badgesHelpPremium.
  ///
  /// In fr, this message translates to:
  /// **'Les badges Premium sont exclusifs aux abonnés'**
  String get badgesHelpPremium;

  /// No description provided for @badgesHelpSecret.
  ///
  /// In fr, this message translates to:
  /// **'Les badges secrets ont des conditions cachées'**
  String get badgesHelpSecret;

  /// No description provided for @badgesUnlockedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} badges débloqués'**
  String badgesUnlockedCount(int count);

  /// No description provided for @badgesOutOfTotal.
  ///
  /// In fr, this message translates to:
  /// **' sur {total}'**
  String badgesOutOfTotal(int total);

  /// No description provided for @badgesPremiumTeaserTitle.
  ///
  /// In fr, this message translates to:
  /// **'Débloque des badges exclusifs'**
  String get badgesPremiumTeaserTitle;

  /// No description provided for @badgesPremiumTeaserSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Badges Premium + défis secrets'**
  String get badgesPremiumTeaserSubtitle;

  /// No description provided for @seePremium.
  ///
  /// In fr, this message translates to:
  /// **'Voir Premium'**
  String get seePremium;

  /// No description provided for @badgesFilterUnlocked.
  ///
  /// In fr, this message translates to:
  /// **'Débloqués'**
  String get badgesFilterUnlocked;

  /// No description provided for @badgesEmptyUnlocked.
  ///
  /// In fr, this message translates to:
  /// **'Aucun badge débloqué pour le moment.\nContinuez à lire pour en débloquer !'**
  String get badgesEmptyUnlocked;

  /// No description provided for @badgesEmptyAllUnlocked.
  ///
  /// In fr, this message translates to:
  /// **'Tous les badges sont débloqués.\nFélicitations !'**
  String get badgesEmptyAllUnlocked;

  /// No description provided for @badgesEmptyNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun badge disponible.'**
  String get badgesEmptyNone;

  /// No description provided for @badgeSecretHint.
  ///
  /// In fr, this message translates to:
  /// **'Condition cachée... Continuez à lire pour le découvrir !'**
  String get badgeSecretHint;

  /// No description provided for @badgeUnlockedLabel.
  ///
  /// In fr, this message translates to:
  /// **'Débloqué'**
  String get badgeUnlockedLabel;

  /// No description provided for @badgeUnlockedOn.
  ///
  /// In fr, this message translates to:
  /// **'Le {date}'**
  String badgeUnlockedOn(String date);

  /// No description provided for @badgeUpgradeToUnlock.
  ///
  /// In fr, this message translates to:
  /// **'Passez à Premium pour débloquer'**
  String get badgeUpgradeToUnlock;

  /// No description provided for @pagesPerSessionValue.
  ///
  /// In fr, this message translates to:
  /// **'{count} pages/session'**
  String pagesPerSessionValue(String count);

  /// No description provided for @secPerPageValue.
  ///
  /// In fr, this message translates to:
  /// **'{count} sec/page'**
  String secPerPageValue(int count);

  /// No description provided for @minPerPageValue.
  ///
  /// In fr, this message translates to:
  /// **'{count} min/page'**
  String minPerPageValue(String count);

  /// No description provided for @timeAgoWeeks.
  ///
  /// In fr, this message translates to:
  /// **'il y a {weeks} sem'**
  String timeAgoWeeks(int weeks);

  /// No description provided for @activityBookFinished.
  ///
  /// In fr, this message translates to:
  /// **'a terminé un livre'**
  String get activityBookFinished;

  /// No description provided for @activityPreviousBookAdded.
  ///
  /// In fr, this message translates to:
  /// **'a ajouté un livre déjà lu'**
  String get activityPreviousBookAdded;

  /// No description provided for @activityReadOnePage.
  ///
  /// In fr, this message translates to:
  /// **'a lu 1 page'**
  String get activityReadOnePage;

  /// No description provided for @activityReadPages.
  ///
  /// In fr, this message translates to:
  /// **'a lu {count} pages'**
  String activityReadPages(int count);

  /// No description provided for @activitySessionFinished.
  ///
  /// In fr, this message translates to:
  /// **'a terminé une session de lecture'**
  String get activitySessionFinished;

  /// No description provided for @shareDefaultBook.
  ///
  /// In fr, this message translates to:
  /// **'un livre'**
  String get shareDefaultBook;

  /// No description provided for @shareByAuthor.
  ///
  /// In fr, this message translates to:
  /// **' de {author}'**
  String shareByAuthor(String author);

  /// No description provided for @shareFinishedText.
  ///
  /// In fr, this message translates to:
  /// **'Je viens de terminer \"{title}\"{author} ! 📚✨\n\n#Lecture #LexDay\n{url}'**
  String shareFinishedText(String title, String author, String url);

  /// No description provided for @shareReadPagesPrefix.
  ///
  /// In fr, this message translates to:
  /// **'{count} pages de '**
  String shareReadPagesPrefix(int count);

  /// No description provided for @shareReadText.
  ///
  /// In fr, this message translates to:
  /// **'Je viens de lire {pages}\"{title}\"{author} 📖\n\n#Lecture #LexDay\n{url}'**
  String shareReadText(String pages, String title, String author, String url);

  /// No description provided for @friendDefaultName.
  ///
  /// In fr, this message translates to:
  /// **'Un ami'**
  String get friendDefaultName;

  /// No description provided for @previousReadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lecture précédente'**
  String get previousReadTitle;

  /// No description provided for @previousReadAddedToLibrary.
  ///
  /// In fr, this message translates to:
  /// **'· ajoutée à la bibliothèque'**
  String get previousReadAddedToLibrary;

  /// No description provided for @sessionDetailsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Détails de la session'**
  String get sessionDetailsTitle;

  /// No description provided for @shareAchievement.
  ///
  /// In fr, this message translates to:
  /// **'Partager cette réussite'**
  String get shareAchievement;

  /// No description provided for @dateAtTime.
  ///
  /// In fr, this message translates to:
  /// **'{date} à {time}'**
  String dateAtTime(String date, String time);

  /// No description provided for @moreRewardsOne.
  ///
  /// In fr, this message translates to:
  /// **'+1 autre récompense débloquée — à retrouver dans ton profil'**
  String get moreRewardsOne;

  /// No description provided for @moreRewardsMany.
  ///
  /// In fr, this message translates to:
  /// **'+{count} autres récompenses débloquées — à retrouver dans ton profil'**
  String moreRewardsMany(int count);

  /// No description provided for @thisBookFallback.
  ///
  /// In fr, this message translates to:
  /// **'ce livre'**
  String get thisBookFallback;

  /// No description provided for @museFinishedPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Je viens de terminer \"{title}\"{author}. Qu\'est-ce que tu me conseillerais de lire ensuite ?'**
  String museFinishedPrompt(String title, String author);

  /// No description provided for @startedAtPageDuration.
  ///
  /// In fr, this message translates to:
  /// **'Démarrée page {page} · {duration}'**
  String startedAtPageDuration(String page, String duration);

  /// No description provided for @iFinishedTheBook.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai terminé le livre'**
  String get iFinishedTheBook;

  /// No description provided for @congratsExclaim.
  ///
  /// In fr, this message translates to:
  /// **'Félicitations !'**
  String get congratsExclaim;

  /// No description provided for @consecutiveDaysOne.
  ///
  /// In fr, this message translates to:
  /// **'{days} jour consécutif !'**
  String consecutiveDaysOne(int days);

  /// No description provided for @consecutiveDaysMany.
  ///
  /// In fr, this message translates to:
  /// **'{days} jours consécutifs !'**
  String consecutiveDaysMany(int days);

  /// No description provided for @statsKpiStreak.
  ///
  /// In fr, this message translates to:
  /// **'SÉRIE'**
  String get statsKpiStreak;

  /// No description provided for @statsKpiFinished.
  ///
  /// In fr, this message translates to:
  /// **'TERMINÉS'**
  String get statsKpiFinished;

  /// No description provided for @statsKpiReading.
  ///
  /// In fr, this message translates to:
  /// **'LECTURE'**
  String get statsKpiReading;

  /// No description provided for @statsKpiPace.
  ///
  /// In fr, this message translates to:
  /// **'RYTHME'**
  String get statsKpiPace;

  /// No description provided for @statsUnitDay.
  ///
  /// In fr, this message translates to:
  /// **'j'**
  String get statsUnitDay;

  /// No description provided for @statsUnitBook.
  ///
  /// In fr, this message translates to:
  /// **'livre'**
  String get statsUnitBook;

  /// No description provided for @statsUnitBooks.
  ///
  /// In fr, this message translates to:
  /// **'livres'**
  String get statsUnitBooks;

  /// No description provided for @statsUnitPagesPerSession.
  ///
  /// In fr, this message translates to:
  /// **'p./séance'**
  String get statsUnitPagesPerSession;

  /// No description provided for @statsAuthorsHeadlineOne.
  ///
  /// In fr, this message translates to:
  /// **'Une plume vous accompagne'**
  String get statsAuthorsHeadlineOne;

  /// No description provided for @statsAuthorsHeadlineTwo.
  ///
  /// In fr, this message translates to:
  /// **'Deux plumes vous accompagnent'**
  String get statsAuthorsHeadlineTwo;

  /// No description provided for @statsAuthorsHeadlineThree.
  ///
  /// In fr, this message translates to:
  /// **'Trois plumes vous accompagnent'**
  String get statsAuthorsHeadlineThree;

  /// No description provided for @statsEyebrowPagesPerMonth.
  ///
  /// In fr, this message translates to:
  /// **'PAGES PAR MOIS'**
  String get statsEyebrowPagesPerMonth;

  /// No description provided for @statsEyebrowCurrentRhythm.
  ///
  /// In fr, this message translates to:
  /// **'RYTHME — LIVRE EN COURS'**
  String get statsEyebrowCurrentRhythm;

  /// No description provided for @statsEyebrowGenres.
  ///
  /// In fr, this message translates to:
  /// **'RÉPARTITION DES GENRES'**
  String get statsEyebrowGenres;

  /// No description provided for @statsEyebrowWhen.
  ///
  /// In fr, this message translates to:
  /// **'QUAND LISEZ-VOUS ?'**
  String get statsEyebrowWhen;

  /// No description provided for @statsHeadlineWeeklySlots.
  ///
  /// In fr, this message translates to:
  /// **'Vos rendez-vous favoris de la semaine'**
  String get statsHeadlineWeeklySlots;

  /// No description provided for @statsEyebrowAuthors.
  ///
  /// In fr, this message translates to:
  /// **'VOS AUTEURS'**
  String get statsEyebrowAuthors;

  /// No description provided for @statsBooksReadOne.
  ///
  /// In fr, this message translates to:
  /// **'{count} livre lu'**
  String statsBooksReadOne(int count);

  /// No description provided for @statsBooksReadMany.
  ///
  /// In fr, this message translates to:
  /// **'{count} livres lus'**
  String statsBooksReadMany(int count);

  /// No description provided for @detailsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Détails'**
  String get detailsTitle;

  /// No description provided for @goalsQtyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Objectif de quantité'**
  String get goalsQtyTitle;

  /// No description provided for @goalsQtySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Combien de livres veux-tu lire cette année ?'**
  String get goalsQtySubtitle;

  /// No description provided for @goalsRegTitle.
  ///
  /// In fr, this message translates to:
  /// **'Objectifs de régularité'**
  String get goalsRegTitle;

  /// No description provided for @goalsRegSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'La constance est la clé. Choisis ce qui te motive.'**
  String get goalsRegSubtitle;

  /// No description provided for @goalsQualTitle.
  ///
  /// In fr, this message translates to:
  /// **'Objectifs de qualité'**
  String get goalsQualTitle;

  /// No description provided for @goalsQualSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Donne une intention à tes lectures.'**
  String get goalsQualSubtitle;

  /// No description provided for @goalsPreset6.
  ///
  /// In fr, this message translates to:
  /// **'6 livres par an'**
  String get goalsPreset6;

  /// No description provided for @goalsPresetSoft.
  ///
  /// In fr, this message translates to:
  /// **'Soft / débutant'**
  String get goalsPresetSoft;

  /// No description provided for @goalsBooksPerYear.
  ///
  /// In fr, this message translates to:
  /// **'{count} livres/an'**
  String goalsBooksPerYear(int count);

  /// No description provided for @goalsPresetMonthly1.
  ///
  /// In fr, this message translates to:
  /// **'1 livre par mois'**
  String get goalsPresetMonthly1;

  /// No description provided for @goalsPresetMonthly2.
  ///
  /// In fr, this message translates to:
  /// **'2 livres par mois'**
  String get goalsPresetMonthly2;

  /// No description provided for @goalsPresetWeekly.
  ///
  /// In fr, this message translates to:
  /// **'1 livre par semaine'**
  String get goalsPresetWeekly;

  /// No description provided for @goalsTimeMinPerDay.
  ///
  /// In fr, this message translates to:
  /// **'~{minutes} min/jour'**
  String goalsTimeMinPerDay(int minutes);

  /// No description provided for @goalsTimeHourPerDay.
  ///
  /// In fr, this message translates to:
  /// **'~1h/jour'**
  String get goalsTimeHourPerDay;

  /// No description provided for @goalsDaysPerWeekHeader.
  ///
  /// In fr, this message translates to:
  /// **'Jours de lecture par semaine'**
  String get goalsDaysPerWeekHeader;

  /// No description provided for @goalsDaysCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} jours'**
  String goalsDaysCount(int count);

  /// No description provided for @goalsFlowHeader.
  ///
  /// In fr, this message translates to:
  /// **'Maintenir un flow de'**
  String get goalsFlowHeader;

  /// No description provided for @goalsMinutesHeader.
  ///
  /// In fr, this message translates to:
  /// **'Minutes de lecture par jour'**
  String get goalsMinutesHeader;

  /// No description provided for @goalsMinutesCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} min'**
  String goalsMinutesCount(int count);

  /// No description provided for @goalsSummaryDaysPerWeek.
  ///
  /// In fr, this message translates to:
  /// **'Lire {count} jours/semaine'**
  String goalsSummaryDaysPerWeek(int count);

  /// No description provided for @goalsSummaryFlow.
  ///
  /// In fr, this message translates to:
  /// **'Flow de {count} jours'**
  String goalsSummaryFlow(int count);

  /// No description provided for @goalsSummaryMinutes.
  ///
  /// In fr, this message translates to:
  /// **'{count} min/jour'**
  String goalsSummaryMinutes(int count);

  /// No description provided for @goalNonfiction.
  ///
  /// In fr, this message translates to:
  /// **'Livres de non-fiction'**
  String get goalNonfiction;

  /// No description provided for @goalFiction.
  ///
  /// In fr, this message translates to:
  /// **'Romans'**
  String get goalFiction;

  /// No description provided for @goalFinishStarted.
  ///
  /// In fr, this message translates to:
  /// **'Finir les livres commencés'**
  String get goalFinishStarted;

  /// No description provided for @goalDifferentGenres.
  ///
  /// In fr, this message translates to:
  /// **'Explorer différents genres'**
  String get goalDifferentGenres;

  /// No description provided for @readingSessionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Session de lecture'**
  String get readingSessionTitle;

  /// No description provided for @readingInProgressEllipsis.
  ///
  /// In fr, this message translates to:
  /// **'Lecture en cours...'**
  String get readingInProgressEllipsis;

  /// No description provided for @startAReading.
  ///
  /// In fr, this message translates to:
  /// **'Commencer une lecture'**
  String get startAReading;

  /// No description provided for @myReadingSheet.
  ///
  /// In fr, this message translates to:
  /// **'Ma fiche de lecture'**
  String get myReadingSheet;

  /// No description provided for @aiAnalyzingAnnotations.
  ///
  /// In fr, this message translates to:
  /// **'L\'IA analyse vos {count} annotations...'**
  String aiAnalyzingAnnotations(int count);

  /// No description provided for @sheetMainThemes.
  ///
  /// In fr, this message translates to:
  /// **'Thèmes principaux'**
  String get sheetMainThemes;

  /// No description provided for @sheetThoughtProgression.
  ///
  /// In fr, this message translates to:
  /// **'Progression de pensée'**
  String get sheetThoughtProgression;

  /// No description provided for @sheetPersonalSynthesis.
  ///
  /// In fr, this message translates to:
  /// **'Synthèse personnelle'**
  String get sheetPersonalSynthesis;

  /// No description provided for @deleteAnnotationQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette annotation ?'**
  String get deleteAnnotationQuestion;

  /// No description provided for @fasterThanAverage.
  ///
  /// In fr, this message translates to:
  /// **'+{percent}% plus rapide'**
  String fasterThanAverage(int percent);

  /// No description provided for @slowerThanAverage.
  ///
  /// In fr, this message translates to:
  /// **'{percent}% plus lent'**
  String slowerThanAverage(int percent);

  /// No description provided for @pageAbbrev.
  ///
  /// In fr, this message translates to:
  /// **'p.{page}'**
  String pageAbbrev(int page);

  /// No description provided for @sessionShareText.
  ///
  /// In fr, this message translates to:
  /// **'Je viens de lire {pages} pages de \"{title}\"{author} en {duration} ! 📚\n\n#LexDay #Lecture\n{url}'**
  String sessionShareText(
    int pages,
    String title,
    String author,
    String duration,
    String url,
  );

  /// No description provided for @groupCommentFallback.
  ///
  /// In fr, this message translates to:
  /// **'a laissé un commentaire'**
  String get groupCommentFallback;

  /// No description provided for @flowAutoProtectPremium.
  ///
  /// In fr, this message translates to:
  /// **'Ton flow sera protégé automatiquement, ou utilise le freeze manuel.'**
  String get flowAutoProtectPremium;

  /// No description provided for @flowAutoProtectFree.
  ///
  /// In fr, this message translates to:
  /// **'Ton flow sera protégé automatiquement si tu ne lis pas aujourd\'hui.'**
  String get flowAutoProtectFree;

  /// No description provided for @flowLimitReachedPremium.
  ///
  /// In fr, this message translates to:
  /// **'Limite de jours consécutifs atteinte. Lis aujourd\'hui pour protéger ton flow !'**
  String get flowLimitReachedPremium;

  /// No description provided for @flowLimitReachedFree.
  ///
  /// In fr, this message translates to:
  /// **'Auto-freezes épuisés ce mois. Lis aujourd\'hui pour protéger ton flow !'**
  String get flowLimitReachedFree;

  /// No description provided for @flowFreezeInfoPremium.
  ///
  /// In fr, this message translates to:
  /// **'Ton flow est protégé automatiquement si tu ne lis pas. Max {max} jours consécutifs sans lire.'**
  String flowFreezeInfoPremium(int max);

  /// No description provided for @flowFreezeInfoFree.
  ///
  /// In fr, this message translates to:
  /// **'2 auto-freezes/mois. Max {max} jour(s) consécutif(s) sans lire.'**
  String flowFreezeInfoFree(int max);

  /// No description provided for @notifChannelMonthly.
  ///
  /// In fr, this message translates to:
  /// **'Résumé mensuel'**
  String get notifChannelMonthly;

  /// No description provided for @notifChannelMonthlyDesc.
  ///
  /// In fr, this message translates to:
  /// **'Notification mensuelle pour consulter ton résumé de lecture'**
  String get notifChannelMonthlyDesc;

  /// No description provided for @notifChannelChallenge.
  ///
  /// In fr, this message translates to:
  /// **'Début de défi'**
  String get notifChannelChallenge;

  /// No description provided for @notifChannelChallengeDesc.
  ///
  /// In fr, this message translates to:
  /// **'Notification quand un défi de club commence'**
  String get notifChannelChallengeDesc;

  /// No description provided for @notifChannelStale.
  ///
  /// In fr, this message translates to:
  /// **'Session en cours'**
  String get notifChannelStale;

  /// No description provided for @notifChannelStaleDesc.
  ///
  /// In fr, this message translates to:
  /// **'Rappel quand une session de lecture est oubliée en arrière-plan'**
  String get notifChannelStaleDesc;

  /// No description provided for @notifChannelReading.
  ///
  /// In fr, this message translates to:
  /// **'Rappels de lecture'**
  String get notifChannelReading;

  /// No description provided for @notifChannelReadingDesc.
  ///
  /// In fr, this message translates to:
  /// **'Rappels quotidiens pour lire'**
  String get notifChannelReadingDesc;

  /// No description provided for @monthlyReadyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton résumé de {month} est prêt !'**
  String monthlyReadyTitle(String month);

  /// No description provided for @monthlyReadyBody.
  ///
  /// In fr, this message translates to:
  /// **'Découvre tes stats de lecture du mois dernier'**
  String get monthlyReadyBody;

  /// No description provided for @readingReminderTitle.
  ///
  /// In fr, this message translates to:
  /// **'📚 C\'est l\'heure de lire !'**
  String get readingReminderTitle;

  /// No description provided for @readingReminderBody.
  ///
  /// In fr, this message translates to:
  /// **'Prends quelques minutes pour avancer dans ton livre'**
  String get readingReminderBody;

  /// No description provided for @goalLabelBooksPerYear.
  ///
  /// In fr, this message translates to:
  /// **'Livres par an'**
  String get goalLabelBooksPerYear;

  /// No description provided for @goalLabelDaysPerWeek.
  ///
  /// In fr, this message translates to:
  /// **'Jours de lecture / semaine'**
  String get goalLabelDaysPerWeek;

  /// No description provided for @goalLabelStreakTarget.
  ///
  /// In fr, this message translates to:
  /// **'Flow cible'**
  String get goalLabelStreakTarget;

  /// No description provided for @goalLabelMinutesPerDay.
  ///
  /// In fr, this message translates to:
  /// **'Minutes de lecture / jour'**
  String get goalLabelMinutesPerDay;

  /// No description provided for @goalLabelDifferentGenres.
  ///
  /// In fr, this message translates to:
  /// **'Genres différents'**
  String get goalLabelDifferentGenres;

  /// No description provided for @goalUnitBooks.
  ///
  /// In fr, this message translates to:
  /// **'{count} livres'**
  String goalUnitBooks(int count);

  /// No description provided for @goalUnitDaysPerWeek.
  ///
  /// In fr, this message translates to:
  /// **'{count} jours/sem'**
  String goalUnitDaysPerWeek(int count);

  /// No description provided for @goalUnitNovels.
  ///
  /// In fr, this message translates to:
  /// **'{count} romans'**
  String goalUnitNovels(int count);

  /// No description provided for @goalUnitGenres.
  ///
  /// In fr, this message translates to:
  /// **'{count} genres'**
  String goalUnitGenres(int count);

  /// No description provided for @goalUnitAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get goalUnitAll;

  /// No description provided for @suggReasonFriendReads.
  ///
  /// In fr, this message translates to:
  /// **'{name} lit ce livre'**
  String suggReasonFriendReads(String name);

  /// No description provided for @suggReasonFriendsReading.
  ///
  /// In fr, this message translates to:
  /// **'{count} de tes amis lisent ce livre'**
  String suggReasonFriendsReading(int count);

  /// No description provided for @suggReasonPopularFriends.
  ///
  /// In fr, this message translates to:
  /// **'Populaire chez tes amis'**
  String get suggReasonPopularFriends;

  /// No description provided for @suggReasonSameAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Du même auteur que ton dernier livre'**
  String get suggReasonSameAuthor;

  /// No description provided for @suggReasonLiked.
  ///
  /// In fr, this message translates to:
  /// **'Suggéré car tu as aimé \"{title}\"'**
  String suggReasonLiked(String title);

  /// No description provided for @suggReasonUsersAdded.
  ///
  /// In fr, this message translates to:
  /// **'{count} lecteurs ont ajouté ce livre'**
  String suggReasonUsersAdded(int count);

  /// No description provided for @suggReasonGenre.
  ///
  /// In fr, this message translates to:
  /// **'Parce que tu aimes le genre {genre}'**
  String suggReasonGenre(String genre);

  /// No description provided for @suggReasonAI.
  ///
  /// In fr, this message translates to:
  /// **'Recommandé par l\'IA'**
  String get suggReasonAI;

  /// No description provided for @wrpFinalSummary.
  ///
  /// In fr, this message translates to:
  /// **'Une année exceptionnelle.\n{books} livres. {hours} heures. {sessions} sessions.'**
  String wrpFinalSummary(int books, int hours, int sessions);

  /// No description provided for @wrpLabelFlow.
  ///
  /// In fr, this message translates to:
  /// **'flow'**
  String get wrpLabelFlow;

  /// No description provided for @wrpShareMyWrapped.
  ///
  /// In fr, this message translates to:
  /// **'Partager mon Wrapped {year}'**
  String wrpShareMyWrapped(int year);

  /// No description provided for @wrpShareText.
  ///
  /// In fr, this message translates to:
  /// **'Mon Wrapped {year} sur LexDay :\n{time} de lecture\n{books} livres terminés\n{flow} jours de flow !\nTop {rank}% des lecteurs'**
  String wrpShareText(int year, String time, int books, int flow, int rank);

  /// No description provided for @wrpCopied.
  ///
  /// In fr, this message translates to:
  /// **'Copié dans le presse-papier !'**
  String get wrpCopied;

  /// No description provided for @wrpBravo.
  ///
  /// In fr, this message translates to:
  /// **'Bravo {name}'**
  String wrpBravo(String name);

  /// No description provided for @wrpReaderProfile.
  ///
  /// In fr, this message translates to:
  /// **'Ton profil de lecteur'**
  String get wrpReaderProfile;

  /// No description provided for @wrpNightPeak.
  ///
  /// In fr, this message translates to:
  /// **'{percent}% de tes sessions après 21h\nTon heure de pointe : {hour}'**
  String wrpNightPeak(int percent, String hour);

  /// No description provided for @wrpActiveDays.
  ///
  /// In fr, this message translates to:
  /// **'Jours actifs'**
  String get wrpActiveDays;

  /// No description provided for @wrpOutOf365.
  ///
  /// In fr, this message translates to:
  /// **'sur 365'**
  String get wrpOutOf365;

  /// No description provided for @wrpBestFlow.
  ///
  /// In fr, this message translates to:
  /// **'Meilleur flow'**
  String get wrpBestFlow;

  /// No description provided for @wrpSessionRecord.
  ///
  /// In fr, this message translates to:
  /// **'Record session'**
  String get wrpSessionRecord;

  /// No description provided for @wrpSessionsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Sessions'**
  String get wrpSessionsLabel;

  /// No description provided for @wrpAvgMinutes.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min en moyenne'**
  String wrpAvgMinutes(int minutes);

  /// No description provided for @wrpAmongCommunity.
  ///
  /// In fr, this message translates to:
  /// **'Parmi la communauté LexDay'**
  String get wrpAmongCommunity;

  /// No description provided for @wrpMostDevoted.
  ///
  /// In fr, this message translates to:
  /// **'des lecteurs les plus assidus'**
  String get wrpMostDevoted;

  /// No description provided for @wrpMetricReadingTime.
  ///
  /// In fr, this message translates to:
  /// **'Temps de lecture'**
  String get wrpMetricReadingTime;

  /// No description provided for @wrpMetricBooksFinished.
  ///
  /// In fr, this message translates to:
  /// **'Livres terminés'**
  String get wrpMetricBooksFinished;

  /// No description provided for @wrpMetricLongestFlow.
  ///
  /// In fr, this message translates to:
  /// **'Flow le plus long'**
  String get wrpMetricLongestFlow;

  /// No description provided for @wrpMetricNightSessions.
  ///
  /// In fr, this message translates to:
  /// **'Sessions de nuit'**
  String get wrpMetricNightSessions;

  /// No description provided for @wrpHumanizedHours.
  ///
  /// In fr, this message translates to:
  /// **'Soit {hours} heures de lecture pure'**
  String wrpHumanizedHours(int hours);

  /// No description provided for @wrpHumanizedDays.
  ///
  /// In fr, this message translates to:
  /// **'Soit {days} jours et {hours} heures de lecture pure'**
  String wrpHumanizedDays(int days, int hours);

  /// No description provided for @annivNewBadge.
  ///
  /// In fr, this message translates to:
  /// **'Tu as un nouveau badge !'**
  String get annivNewBadge;

  /// No description provided for @annivTapToDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Appuie pour le découvrir'**
  String get annivTapToDiscover;

  /// No description provided for @annivDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir ✨'**
  String get annivDiscover;

  /// No description provided for @annivBookRead.
  ///
  /// In fr, this message translates to:
  /// **'livre lu'**
  String get annivBookRead;

  /// No description provided for @annivBooksRead.
  ///
  /// In fr, this message translates to:
  /// **'livres lus'**
  String get annivBooksRead;

  /// No description provided for @annivHoursReading.
  ///
  /// In fr, this message translates to:
  /// **'h de lecture'**
  String get annivHoursReading;

  /// No description provided for @annivConsecutiveDay.
  ///
  /// In fr, this message translates to:
  /// **'jour consécutif'**
  String get annivConsecutiveDay;

  /// No description provided for @annivConsecutiveDaysMax.
  ///
  /// In fr, this message translates to:
  /// **'jours consécutifs max'**
  String get annivConsecutiveDaysMax;

  /// No description provided for @annivComment.
  ///
  /// In fr, this message translates to:
  /// **'commentaire'**
  String get annivComment;

  /// No description provided for @annivComments.
  ///
  /// In fr, this message translates to:
  /// **'commentaires'**
  String get annivComments;

  /// No description provided for @annivYearsOneShare.
  ///
  /// In fr, this message translates to:
  /// **'1 an sur LexDay ! {icon} #LexDay\n{url}'**
  String annivYearsOneShare(String icon, String url);

  /// No description provided for @annivYearsManyShare.
  ///
  /// In fr, this message translates to:
  /// **'{years} ans sur LexDay ! {icon} #LexDay\n{url}'**
  String annivYearsManyShare(int years, String icon, String url);

  /// No description provided for @wrpShareMonthly.
  ///
  /// In fr, this message translates to:
  /// **'Partager mon Wrapped {month}'**
  String wrpShareMonthly(String month);

  /// No description provided for @wrpMonthWas.
  ///
  /// In fr, this message translates to:
  /// **'{month} a été\n'**
  String wrpMonthWas(String month);

  /// No description provided for @wrpGreatMonth.
  ///
  /// In fr, this message translates to:
  /// **'un super mois'**
  String get wrpGreatMonth;

  /// No description provided for @wrpQuietMonth.
  ///
  /// In fr, this message translates to:
  /// **'un mois tranquille'**
  String get wrpQuietMonth;

  /// No description provided for @notifYourReading.
  ///
  /// In fr, this message translates to:
  /// **'votre lecture'**
  String get notifYourReading;

  /// No description provided for @notifYourClub.
  ///
  /// In fr, this message translates to:
  /// **'votre club'**
  String get notifYourClub;

  /// No description provided for @notifLiked.
  ///
  /// In fr, this message translates to:
  /// **'{name} a aimé votre lecture de {title}'**
  String notifLiked(String name, String title);

  /// No description provided for @notifCommented.
  ///
  /// In fr, this message translates to:
  /// **'{name} a commenté votre lecture de {title}'**
  String notifCommented(String name, String title);

  /// No description provided for @notifReplied.
  ///
  /// In fr, this message translates to:
  /// **'{name} a répondu à votre commentaire sur {title}'**
  String notifReplied(String name, String title);

  /// No description provided for @notifFriendRequest.
  ///
  /// In fr, this message translates to:
  /// **'{name} vous a envoyé une demande d\'ami'**
  String notifFriendRequest(String name);

  /// No description provided for @notifGroupJoin.
  ///
  /// In fr, this message translates to:
  /// **'{name} souhaite rejoindre {group}'**
  String notifGroupJoin(String name, String group);

  /// No description provided for @wrpPeriodSameMonth.
  ///
  /// In fr, this message translates to:
  /// **'Du {start} au {end} {month}'**
  String wrpPeriodSameMonth(int start, int end, String month);

  /// No description provided for @wrpPeriodTwoMonths.
  ///
  /// In fr, this message translates to:
  /// **'Du {startDay} {startMonth} au {endDay} {endMonth}'**
  String wrpPeriodTwoMonths(
    int startDay,
    String startMonth,
    int endDay,
    String endMonth,
  );

  /// No description provided for @wrpMilestoneFlow.
  ///
  /// In fr, this message translates to:
  /// **'Flow de {days} jours consécutifs'**
  String wrpMilestoneFlow(int days);

  /// No description provided for @wrpMilestoneMarathon.
  ///
  /// In fr, this message translates to:
  /// **'Session marathon de {duration}'**
  String wrpMilestoneMarathon(String duration);

  /// No description provided for @wrpMilestoneBestMonth.
  ///
  /// In fr, this message translates to:
  /// **'Mois le plus productif — {count} livres'**
  String wrpMilestoneBestMonth(int count);

  /// No description provided for @unstableConnectionRetry.
  ///
  /// In fr, this message translates to:
  /// **'Connexion instable, réessaie dans un instant.'**
  String get unstableConnectionRetry;

  /// No description provided for @loadingErrorWithMessage.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors du chargement: {message}'**
  String loadingErrorWithMessage(String message);

  /// No description provided for @pymkEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune suggestion pour l\'instant'**
  String get pymkEmptyTitle;

  /// No description provided for @pymkEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Lis quelques livres, rejoins un club ou ajoute des amis pour qu\'on puisse te suggérer des lecteurs avec des affinités.'**
  String get pymkEmptyBody;

  /// No description provided for @pymkMutualFriendsOne.
  ///
  /// In fr, this message translates to:
  /// **'1 ami en commun'**
  String get pymkMutualFriendsOne;

  /// No description provided for @pymkMutualFriendsMany.
  ///
  /// In fr, this message translates to:
  /// **'{count} amis en commun'**
  String pymkMutualFriendsMany(int count);

  /// No description provided for @pymkCommonBooksOne.
  ///
  /// In fr, this message translates to:
  /// **'1 livre en commun'**
  String get pymkCommonBooksOne;

  /// No description provided for @pymkCommonBooksMany.
  ///
  /// In fr, this message translates to:
  /// **'{count} livres en commun'**
  String pymkCommonBooksMany(int count);

  /// No description provided for @pymkSameClub.
  ///
  /// In fr, this message translates to:
  /// **'Membre du même club'**
  String get pymkSameClub;

  /// No description provided for @pymkCommonClubs.
  ///
  /// In fr, this message translates to:
  /// **'{count} clubs en commun'**
  String pymkCommonClubs(int count);

  /// No description provided for @pymkSameGenre.
  ///
  /// In fr, this message translates to:
  /// **'Même genre préféré'**
  String get pymkSameGenre;

  /// No description provided for @pymkCommonGenres.
  ///
  /// In fr, this message translates to:
  /// **'{count} genres en commun'**
  String pymkCommonGenres(int count);

  /// No description provided for @splashTagline.
  ///
  /// In fr, this message translates to:
  /// **'UNE PAGE. CHAQUE JOUR.'**
  String get splashTagline;

  /// No description provided for @motivatedReader.
  ///
  /// In fr, this message translates to:
  /// **'Lecteur motivé'**
  String get motivatedReader;

  /// No description provided for @motivatedSince.
  ///
  /// In fr, this message translates to:
  /// **'Lecteur motivé depuis {duration}'**
  String motivatedSince(String duration);

  /// No description provided for @durDaysOne.
  ///
  /// In fr, this message translates to:
  /// **'1 jour'**
  String get durDaysOne;

  /// No description provided for @durDaysMany.
  ///
  /// In fr, this message translates to:
  /// **'{count} jours'**
  String durDaysMany(int count);

  /// No description provided for @durWeeksOne.
  ///
  /// In fr, this message translates to:
  /// **'1 semaine'**
  String get durWeeksOne;

  /// No description provided for @durWeeksMany.
  ///
  /// In fr, this message translates to:
  /// **'{count} semaines'**
  String durWeeksMany(int count);

  /// No description provided for @durMonths.
  ///
  /// In fr, this message translates to:
  /// **'{count} mois'**
  String durMonths(int count);

  /// No description provided for @durYearsOne.
  ///
  /// In fr, this message translates to:
  /// **'1 an'**
  String get durYearsOne;

  /// No description provided for @durYearsMany.
  ///
  /// In fr, this message translates to:
  /// **'{count} ans'**
  String durYearsMany(int count);

  /// No description provided for @durAnd.
  ///
  /// In fr, this message translates to:
  /// **'{a} et {b}'**
  String durAnd(String a, String b);

  /// No description provided for @flowStatusUnlimited.
  ///
  /// In fr, this message translates to:
  /// **'Auto-freeze illimité'**
  String get flowStatusUnlimited;

  /// No description provided for @flowStatusLimitDays.
  ///
  /// In fr, this message translates to:
  /// **'Limite de {max} jours consécutifs atteinte'**
  String flowStatusLimitDays(int max);

  /// No description provided for @flowStatusRemaining.
  ///
  /// In fr, this message translates to:
  /// **'{count} auto-freeze(s) restant(s) ce mois'**
  String flowStatusRemaining(int count);

  /// No description provided for @flowStatusExhausted.
  ///
  /// In fr, this message translates to:
  /// **'Auto-freezes épuisés (renouvellement dans {days} j)'**
  String flowStatusExhausted(int days);

  /// No description provided for @flowStatusLimitReached.
  ///
  /// In fr, this message translates to:
  /// **'Limite de jours consécutifs atteinte'**
  String get flowStatusLimitReached;

  /// No description provided for @suggTypeSameAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Du même auteur'**
  String get suggTypeSameAuthor;

  /// No description provided for @suggTypeSimilarGenre.
  ///
  /// In fr, this message translates to:
  /// **'Genre similaire'**
  String get suggTypeSimilarGenre;

  /// No description provided for @suggTypeRecommended.
  ///
  /// In fr, this message translates to:
  /// **'Recommandé'**
  String get suggTypeRecommended;

  /// No description provided for @suggTypeTrending.
  ///
  /// In fr, this message translates to:
  /// **'Tendance'**
  String get suggTypeTrending;

  /// No description provided for @oneDay.
  ///
  /// In fr, this message translates to:
  /// **'1 jour'**
  String get oneDay;

  /// No description provided for @sharePagesMinutes.
  ///
  /// In fr, this message translates to:
  /// **'{pages} pages · {minutes} min'**
  String sharePagesMinutes(int pages, String minutes);

  /// No description provided for @communityCatFlow.
  ///
  /// In fr, this message translates to:
  /// **'Flow de lecture'**
  String get communityCatFlow;

  /// No description provided for @badgeShareFollow.
  ///
  /// In fr, this message translates to:
  /// **'Suis ma lecture sur lexday.app'**
  String get badgeShareFollow;

  /// No description provided for @badgeUnlockedBanner.
  ///
  /// In fr, this message translates to:
  /// **'BADGE DÉBLOQUÉ'**
  String get badgeUnlockedBanner;

  /// No description provided for @badgeRemainingOne.
  ///
  /// In fr, this message translates to:
  /// **'Plus qu\'1 {unit}'**
  String badgeRemainingOne(String unit);

  /// No description provided for @badgeRemainingMany.
  ///
  /// In fr, this message translates to:
  /// **'Plus que {count} {unit}'**
  String badgeRemainingMany(int count, String unit);

  /// No description provided for @badgeNearHoursMinutes.
  ///
  /// In fr, this message translates to:
  /// **'Encore {hours}h{minutes}'**
  String badgeNearHoursMinutes(int hours, String minutes);

  /// No description provided for @badgeNearHours.
  ///
  /// In fr, this message translates to:
  /// **'Encore {hours}h'**
  String badgeNearHours(int hours);

  /// No description provided for @badgeNearMinutes.
  ///
  /// In fr, this message translates to:
  /// **'Encore {minutes} min'**
  String badgeNearMinutes(int minutes);

  /// No description provided for @badgeShareText.
  ///
  /// In fr, this message translates to:
  /// **'Je viens de débloquer le badge \"{name}\" 🏆 #LexDay\n{url}'**
  String badgeShareText(String name, String url);

  /// No description provided for @shareOn.
  ///
  /// In fr, this message translates to:
  /// **'Partager sur'**
  String get shareOn;

  /// No description provided for @flowCannotFreezeFuture.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de geler une date future'**
  String get flowCannotFreezeFuture;

  /// No description provided for @genericErrorOccurred.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue: {message}'**
  String genericErrorOccurred(String message);

  /// No description provided for @reminderChannelFirstSession.
  ///
  /// In fr, this message translates to:
  /// **'Rappel de première lecture'**
  String get reminderChannelFirstSession;

  /// No description provided for @reminderChannelFirstSessionDesc.
  ///
  /// In fr, this message translates to:
  /// **'Un seul rappel pour lancer ta première session de lecture'**
  String get reminderChannelFirstSessionDesc;

  /// No description provided for @reminderChannelNextVolume.
  ///
  /// In fr, this message translates to:
  /// **'Tome suivant'**
  String get reminderChannelNextVolume;

  /// No description provided for @reminderChannelNextVolumeDesc.
  ///
  /// In fr, this message translates to:
  /// **'Rappel pour enchaîner sur le tome suivant d\'une série'**
  String get reminderChannelNextVolumeDesc;

  /// No description provided for @pageRange.
  ///
  /// In fr, this message translates to:
  /// **'p. {start} → {end}'**
  String pageRange(int start, int end);

  /// No description provided for @saveError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la sauvegarde'**
  String get saveError;

  /// No description provided for @anniv1Name.
  ///
  /// In fr, this message translates to:
  /// **'Première Bougie 🌱'**
  String get anniv1Name;

  /// No description provided for @anniv2Name.
  ///
  /// In fr, this message translates to:
  /// **'Lecteur Fidèle 📖'**
  String get anniv2Name;

  /// No description provided for @anniv3Name.
  ///
  /// In fr, this message translates to:
  /// **'Sage des Pages 🦉'**
  String get anniv3Name;

  /// No description provided for @anniv4Name.
  ///
  /// In fr, this message translates to:
  /// **'Étoile Littéraire ✨'**
  String get anniv4Name;

  /// No description provided for @anniv5Name.
  ///
  /// In fr, this message translates to:
  /// **'Légende Vivante 👑'**
  String get anniv5Name;

  /// No description provided for @anniv1Desc.
  ///
  /// In fr, this message translates to:
  /// **'Tu as planté la graine. Un an de lectures partagées, de sessions inspirantes et de découvertes.'**
  String get anniv1Desc;

  /// No description provided for @anniv2Desc.
  ///
  /// In fr, this message translates to:
  /// **'Deux ans déjà ! Ta passion pour la lecture ne faiblit pas. Tu fais partie des piliers de la communauté.'**
  String get anniv2Desc;

  /// No description provided for @anniv3Desc.
  ///
  /// In fr, this message translates to:
  /// **'Trois ans de sagesse littéraire. Ton parcours inspire les nouveaux lecteurs qui rejoignent l\'aventure.'**
  String get anniv3Desc;

  /// No description provided for @anniv4Desc.
  ///
  /// In fr, this message translates to:
  /// **'Quatre ans d\'étoiles dans les yeux. Ta constance est remarquable, tu brilles dans la galaxie LexDay.'**
  String get anniv4Desc;

  /// No description provided for @anniv5Desc.
  ///
  /// In fr, this message translates to:
  /// **'Cinq ans. Tu es une légende. Les livres t\'ont transformé et tu as transformé cette communauté.'**
  String get anniv5Desc;

  /// No description provided for @anniversaryYearSingular.
  ///
  /// In fr, this message translates to:
  /// **'AN'**
  String get anniversaryYearSingular;

  /// No description provided for @anniversaryYearPlural.
  ///
  /// In fr, this message translates to:
  /// **'ANS'**
  String get anniversaryYearPlural;

  /// No description provided for @themeSageName.
  ///
  /// In fr, this message translates to:
  /// **'Sage'**
  String get themeSageName;

  /// No description provided for @themeInkName.
  ///
  /// In fr, this message translates to:
  /// **'Encre'**
  String get themeInkName;

  /// No description provided for @themeTerraName.
  ///
  /// In fr, this message translates to:
  /// **'Terra'**
  String get themeTerraName;

  /// No description provided for @themeLavenderName.
  ///
  /// In fr, this message translates to:
  /// **'Lavande'**
  String get themeLavenderName;

  /// No description provided for @themeForestName.
  ///
  /// In fr, this message translates to:
  /// **'Forêt'**
  String get themeForestName;

  /// No description provided for @themeDawnName.
  ///
  /// In fr, this message translates to:
  /// **'Aube'**
  String get themeDawnName;

  /// No description provided for @themeSageDesc.
  ///
  /// In fr, this message translates to:
  /// **'Lecture cosy, défaut LexDay'**
  String get themeSageDesc;

  /// No description provided for @themeInkDesc.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèque classique'**
  String get themeInkDesc;

  /// No description provided for @themeTerraDesc.
  ///
  /// In fr, this message translates to:
  /// **'Lecture café, automnal'**
  String get themeTerraDesc;

  /// No description provided for @themeLavenderDesc.
  ///
  /// In fr, this message translates to:
  /// **'Doux, romanesque'**
  String get themeLavenderDesc;

  /// No description provided for @themeForestDesc.
  ///
  /// In fr, this message translates to:
  /// **'Nature, contemplatif'**
  String get themeForestDesc;

  /// No description provided for @themeDawnDesc.
  ///
  /// In fr, this message translates to:
  /// **'Vibrant, moderne'**
  String get themeDawnDesc;

  /// No description provided for @rsTitleByAuthor.
  ///
  /// In fr, this message translates to:
  /// **'{title} de {author}'**
  String rsTitleByAuthor(String title, String author);

  /// No description provided for @rsShareHeader.
  ///
  /// In fr, this message translates to:
  /// **'📖 Ma fiche de lecture de {book}'**
  String rsShareHeader(String book);

  /// No description provided for @rsAnnotationsAnalyzed.
  ///
  /// In fr, this message translates to:
  /// **'{count} annotations analysées par l\'IA'**
  String rsAnnotationsAnalyzed(int count);

  /// No description provided for @rsThemesLine.
  ///
  /// In fr, this message translates to:
  /// **'Thèmes : {themes}'**
  String rsThemesLine(String themes);

  /// No description provided for @rsSheetHeading.
  ///
  /// In fr, this message translates to:
  /// **'FICHE DE LECTURE — {book}'**
  String rsSheetHeading(String book);

  /// No description provided for @rsTakeaways.
  ///
  /// In fr, this message translates to:
  /// **'IDÉES À RETENIR'**
  String get rsTakeaways;

  /// No description provided for @rsMainThemes.
  ///
  /// In fr, this message translates to:
  /// **'THÈMES PRINCIPAUX'**
  String get rsMainThemes;

  /// No description provided for @rsQuotes.
  ///
  /// In fr, this message translates to:
  /// **'CITATIONS NOTABLES'**
  String get rsQuotes;

  /// No description provided for @rsQuestions.
  ///
  /// In fr, this message translates to:
  /// **'QUESTIONS OUVERTES'**
  String get rsQuestions;

  /// No description provided for @rsProgression.
  ///
  /// In fr, this message translates to:
  /// **'PROGRESSION DE PENSÉE'**
  String get rsProgression;

  /// No description provided for @rsSynthesis.
  ///
  /// In fr, this message translates to:
  /// **'SYNTHÈSE PERSONNELLE'**
  String get rsSynthesis;

  /// No description provided for @rsGeneratedBy.
  ///
  /// In fr, this message translates to:
  /// **'Généré par LexDay — {url}'**
  String rsGeneratedBy(String url);

  /// No description provided for @rsCopied.
  ///
  /// In fr, this message translates to:
  /// **'Fiche copiée dans le presse-papier'**
  String get rsCopied;

  /// No description provided for @recapCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Garde une trace de ce livre'**
  String get recapCardTitle;

  /// No description provided for @recapCardBody.
  ///
  /// In fr, this message translates to:
  /// **'Réponds à 3 questions, à l\'écrit ou à la voix. Muse en fait ta fiche et te rappelle l\'essentiel plus tard.'**
  String get recapCardBody;

  /// No description provided for @recapFirstFree.
  ///
  /// In fr, this message translates to:
  /// **'Première fiche offerte'**
  String get recapFirstFree;

  /// No description provided for @recapStart.
  ///
  /// In fr, this message translates to:
  /// **'Créer ma fiche'**
  String get recapStart;

  /// No description provided for @recapView.
  ///
  /// In fr, this message translates to:
  /// **'Voir ma fiche'**
  String get recapView;

  /// No description provided for @recapQuestion1.
  ///
  /// In fr, this message translates to:
  /// **'Si tu racontais ce livre à un ami, tu dirais quoi ?'**
  String get recapQuestion1;

  /// No description provided for @recapQuestion2.
  ///
  /// In fr, this message translates to:
  /// **'Quel moment ou quelle idée t\'a le plus marqué ?'**
  String get recapQuestion2;

  /// No description provided for @recapQuestion3.
  ///
  /// In fr, this message translates to:
  /// **'Qu\'est-ce que tu aimerais ne pas oublier ?'**
  String get recapQuestion3;

  /// No description provided for @recapAnswerHint.
  ///
  /// In fr, this message translates to:
  /// **'Quelques phrases suffisent'**
  String get recapAnswerHint;

  /// No description provided for @recapDictate.
  ///
  /// In fr, this message translates to:
  /// **'Répondre à la voix'**
  String get recapDictate;

  /// No description provided for @recapStopDictation.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter'**
  String get recapStopDictation;

  /// No description provided for @recapNext.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get recapNext;

  /// No description provided for @recapSkip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get recapSkip;

  /// No description provided for @recapBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get recapBack;

  /// No description provided for @recapGenerating.
  ///
  /// In fr, this message translates to:
  /// **'Muse rédige ta fiche…'**
  String get recapGenerating;

  /// No description provided for @recapTooShort.
  ///
  /// In fr, this message translates to:
  /// **'Dis-en un peu plus : une phrase ou deux suffisent.'**
  String get recapTooShort;

  /// No description provided for @recapError.
  ///
  /// In fr, this message translates to:
  /// **'La fiche n\'a pas pu être créée. Tes réponses sont conservées, réessaie.'**
  String get recapError;

  /// No description provided for @recapVoiceError.
  ///
  /// In fr, this message translates to:
  /// **'La dictée n\'a pas fonctionné. Réessaie ou écris ta réponse.'**
  String get recapVoiceError;

  /// No description provided for @recapEditAnswers.
  ///
  /// In fr, this message translates to:
  /// **'Modifier mes réponses'**
  String get recapEditAnswers;

  /// No description provided for @recapReminderToggle.
  ///
  /// In fr, this message translates to:
  /// **'Me rappeler l\'essentiel'**
  String get recapReminderToggle;

  /// No description provided for @recapReminderDetail.
  ///
  /// In fr, this message translates to:
  /// **'Dans une semaine, puis dans un mois'**
  String get recapReminderDetail;

  /// No description provided for @recapReminderDenied.
  ///
  /// In fr, this message translates to:
  /// **'Autorise les notifications de LexDay dans les réglages du téléphone.'**
  String get recapReminderDenied;

  /// No description provided for @recapReminderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu te souviens de « {title} » ?'**
  String recapReminderTitle(String title);

  /// No description provided for @reminderChannelBookRecap.
  ///
  /// In fr, this message translates to:
  /// **'Rappels de tes fiches'**
  String get reminderChannelBookRecap;

  /// No description provided for @reminderChannelBookRecapDesc.
  ///
  /// In fr, this message translates to:
  /// **'L\'essentiel d\'un livre terminé, une semaine et un mois après'**
  String get reminderChannelBookRecapDesc;

  /// No description provided for @sheetQuotes.
  ///
  /// In fr, this message translates to:
  /// **'Citations marquantes'**
  String get sheetQuotes;

  /// No description provided for @ffFreeReadingSheet.
  ///
  /// In fr, this message translates to:
  /// **'1 offerte'**
  String get ffFreeReadingSheet;

  /// No description provided for @storyRecallCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Où j\'en étais ?'**
  String get storyRecallCardTitle;

  /// No description provided for @storyRecallCardBody.
  ///
  /// In fr, this message translates to:
  /// **'Muse te rappelle l\'histoire et les personnages jusqu\'à ta page, sans spoiler.'**
  String get storyRecallCardBody;

  /// No description provided for @storyRecallFreeLeft.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 rappel offert} other{{count} rappels offerts}}'**
  String storyRecallFreeLeft(int count);

  /// No description provided for @storyRecallStart.
  ///
  /// In fr, this message translates to:
  /// **'Me rafraîchir la mémoire'**
  String get storyRecallStart;

  /// No description provided for @storyRecallPageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Tu en es à quelle page ?'**
  String get storyRecallPageLabel;

  /// No description provided for @storyRecallTotalLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de pages du livre'**
  String get storyRecallTotalLabel;

  /// No description provided for @storyRecallPageInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie le numéro de page.'**
  String get storyRecallPageInvalid;

  /// No description provided for @storyRecallLoading.
  ///
  /// In fr, this message translates to:
  /// **'Muse relit l\'histoire jusqu\'à ta page…'**
  String get storyRecallLoading;

  /// No description provided for @storyRecallLoadingDetail.
  ///
  /// In fr, this message translates to:
  /// **'La première fois pour un livre, compte jusqu\'à une minute.'**
  String get storyRecallLoadingDetail;

  /// No description provided for @storyRecallLatest.
  ///
  /// In fr, this message translates to:
  /// **'Dernièrement'**
  String get storyRecallLatest;

  /// No description provided for @storyRecallEarlier.
  ///
  /// In fr, this message translates to:
  /// **'Avant ça'**
  String get storyRecallEarlier;

  /// No description provided for @storyRecallCharacters.
  ///
  /// In fr, this message translates to:
  /// **'C\'est qui, déjà ?'**
  String get storyRecallCharacters;

  /// No description provided for @storyRecallSearch.
  ///
  /// In fr, this message translates to:
  /// **'Cherche un personnage'**
  String get storyRecallSearch;

  /// No description provided for @storyRecallNoCharacter.
  ///
  /// In fr, this message translates to:
  /// **'Je n\'ai pas ce nom dans ce que tu as lu jusqu\'ici.'**
  String get storyRecallNoCharacter;

  /// No description provided for @storyRecallUnknownTitle.
  ///
  /// In fr, this message translates to:
  /// **'Je ne connais pas assez ce livre'**
  String get storyRecallUnknownTitle;

  /// No description provided for @storyRecallUnknownBody.
  ///
  /// In fr, this message translates to:
  /// **'Plutôt que d\'inventer ou de te gâcher la suite, je préfère ne rien te dire. Ce rappel n\'est pas décompté.'**
  String get storyRecallUnknownBody;

  /// No description provided for @storyRecallEarlyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu es encore au tout début'**
  String get storyRecallEarlyTitle;

  /// No description provided for @storyRecallEarlyBody.
  ///
  /// In fr, this message translates to:
  /// **'Reviens après quelques chapitres, j\'aurai de quoi te rafraîchir la mémoire. Ce rappel n\'est pas décompté.'**
  String get storyRecallEarlyBody;

  /// No description provided for @storyRecallError.
  ///
  /// In fr, this message translates to:
  /// **'Le rappel n\'a pas pu être préparé. Réessaie dans un instant.'**
  String get storyRecallError;

  /// No description provided for @storyRecallLimit.
  ///
  /// In fr, this message translates to:
  /// **'Tu as demandé beaucoup de nouveaux livres aujourd\'hui. Réessaie demain.'**
  String get storyRecallLimit;

  /// No description provided for @storyRecallDisclaimer.
  ///
  /// In fr, this message translates to:
  /// **'Muse s\'appuie sur des résumés trouvés en ligne et peut se tromper. Elle s\'arrête un peu avant ta page.'**
  String get storyRecallDisclaimer;

  /// No description provided for @storyRecallChangePage.
  ///
  /// In fr, this message translates to:
  /// **'Changer de page'**
  String get storyRecallChangePage;

  /// No description provided for @storyRecallUpToPage.
  ///
  /// In fr, this message translates to:
  /// **'Jusqu\'à la page {page}'**
  String storyRecallUpToPage(int page);

  /// No description provided for @ffTitleStoryRecall.
  ///
  /// In fr, this message translates to:
  /// **'Où j\'en étais ?'**
  String get ffTitleStoryRecall;

  /// No description provided for @ffDescStoryRecall.
  ///
  /// In fr, this message translates to:
  /// **'Reprends un livre avec un rappel de l\'histoire jusqu\'à ta page, sans spoiler'**
  String get ffDescStoryRecall;

  /// No description provided for @ffFreeStoryRecall.
  ///
  /// In fr, this message translates to:
  /// **'2 offerts'**
  String get ffFreeStoryRecall;

  /// No description provided for @ffPremStoryRecall.
  ///
  /// In fr, this message translates to:
  /// **'Illimité'**
  String get ffPremStoryRecall;

  /// No description provided for @ambienceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ambiance de lecture'**
  String get ambienceTitle;

  /// No description provided for @ambienceNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun son'**
  String get ambienceNone;

  /// No description provided for @ambienceRain.
  ///
  /// In fr, this message translates to:
  /// **'Pluie'**
  String get ambienceRain;

  /// No description provided for @ambienceFireplace.
  ///
  /// In fr, this message translates to:
  /// **'Feu de cheminée'**
  String get ambienceFireplace;

  /// No description provided for @ambienceCafe.
  ///
  /// In fr, this message translates to:
  /// **'Café'**
  String get ambienceCafe;

  /// No description provided for @ambienceStream.
  ///
  /// In fr, this message translates to:
  /// **'Ruisseau'**
  String get ambienceStream;

  /// No description provided for @ambienceSummerNight.
  ///
  /// In fr, this message translates to:
  /// **'Nuit d\'été'**
  String get ambienceSummerNight;

  /// No description provided for @ambiencePreviewHint.
  ///
  /// In fr, this message translates to:
  /// **'Extrait de 20 secondes'**
  String get ambiencePreviewHint;

  /// No description provided for @ambienceUnlock.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer'**
  String get ambienceUnlock;

  /// No description provided for @ambienceSleepTitle.
  ///
  /// In fr, this message translates to:
  /// **'S\'arrête en douceur'**
  String get ambienceSleepTitle;

  /// No description provided for @ambienceSleepSession.
  ///
  /// In fr, this message translates to:
  /// **'Fin de session'**
  String get ambienceSleepSession;

  /// No description provided for @ambienceSleepMinutes.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min'**
  String ambienceSleepMinutes(int minutes);

  /// No description provided for @ambienceCredit.
  ///
  /// In fr, this message translates to:
  /// **'Pluie : « rain ambience » par alex36917 (freesound.org), CC BY 4.0, son modifié.'**
  String get ambienceCredit;

  /// No description provided for @ffTitleAmbience.
  ///
  /// In fr, this message translates to:
  /// **'Ambiances de lecture'**
  String get ffTitleAmbience;

  /// No description provided for @ffDescAmbience.
  ///
  /// In fr, this message translates to:
  /// **'Lis avec un feu de cheminée, un café, un ruisseau ou une nuit d\'été en fond sonore'**
  String get ffDescAmbience;

  /// No description provided for @ffFreeAmbience.
  ///
  /// In fr, this message translates to:
  /// **'Pluie'**
  String get ffFreeAmbience;

  /// No description provided for @ffPremAmbience.
  ///
  /// In fr, this message translates to:
  /// **'5 ambiances'**
  String get ffPremAmbience;

  /// No description provided for @badgeUnlockedBy.
  ///
  /// In fr, this message translates to:
  /// **'Débloqué par {name}'**
  String badgeUnlockedBy(String name);

  /// No description provided for @badgeReactPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Réagis à ce badge'**
  String get badgeReactPrompt;

  /// No description provided for @badgeReactedNotif.
  ///
  /// In fr, this message translates to:
  /// **'{name} a réagi à ton badge « {badge} »'**
  String badgeReactedNotif(String name, String badge);

  /// No description provided for @badgeDescriptionError.
  ///
  /// In fr, this message translates to:
  /// **'La description n\'a pas pu être chargée.'**
  String get badgeDescriptionError;

  /// No description provided for @onboardingSearchByTitleOrAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Ou recherche par titre ou auteur'**
  String get onboardingSearchByTitleOrAuthor;

  /// No description provided for @onboardingNoResultHint.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie l\'orthographe, ou essaie avec le titre du livre.'**
  String get onboardingNoResultHint;

  /// No description provided for @bookNotFoundAddManually.
  ///
  /// In fr, this message translates to:
  /// **'Livre introuvable ? Ajoute-le à la main'**
  String get bookNotFoundAddManually;

  /// No description provided for @googleSignInInterrupted.
  ///
  /// In fr, this message translates to:
  /// **'La connexion Google n\'a pas abouti. Réessaie, ou crée ton compte avec ton email.'**
  String get googleSignInInterrupted;

  /// No description provided for @googleSignInFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de se connecter avec Google. Réessaie, ou utilise ton email.'**
  String get googleSignInFailed;

  /// No description provided for @googleSignInNetworkError.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion internet. Vérifie ton réseau et réessaie.'**
  String get googleSignInNetworkError;

  /// No description provided for @orSignUpWithEmail.
  ///
  /// In fr, this message translates to:
  /// **'ou avec ton email'**
  String get orSignUpWithEmail;

  /// No description provided for @clubDiscussions.
  ///
  /// In fr, this message translates to:
  /// **'Discussions'**
  String get clubDiscussions;

  /// No description provided for @clubDiscussBook.
  ///
  /// In fr, this message translates to:
  /// **'Discuter'**
  String get clubDiscussBook;

  /// No description provided for @clubNewDiscussion.
  ///
  /// In fr, this message translates to:
  /// **'Parler d\'un livre'**
  String get clubNewDiscussion;

  /// No description provided for @clubDiscussionsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Lance la première discussion : choisis un livre et dis ce que tu en penses.'**
  String get clubDiscussionsEmpty;

  /// No description provided for @clubChooseCurrentBook.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un livre'**
  String get clubChooseCurrentBook;

  /// No description provided for @clubChangeCurrentBook.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get clubChangeCurrentBook;

  /// No description provided for @clubRemoveCurrentBook.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get clubRemoveCurrentBook;

  /// No description provided for @clubMessageCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun message} =1{1 message} other{{count} messages}}'**
  String clubMessageCount(int count);

  /// No description provided for @clubMessageHint.
  ///
  /// In fr, this message translates to:
  /// **'Ton avis, une question…'**
  String get clubMessageHint;

  /// No description provided for @clubNoMessagesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Personne n\'a encore parlé de ce livre'**
  String get clubNoMessagesTitle;

  /// No description provided for @clubNoMessagesHint.
  ///
  /// In fr, this message translates to:
  /// **'Une question ou une première impression suffit pour lancer la discussion.'**
  String get clubNoMessagesHint;

  /// No description provided for @clubSpoilerMark.
  ///
  /// In fr, this message translates to:
  /// **'Contient un spoiler'**
  String get clubSpoilerMark;

  /// No description provided for @clubSpoilerUpTo.
  ///
  /// In fr, this message translates to:
  /// **'Spoiler jusqu\'à la page {page}'**
  String clubSpoilerUpTo(int page);

  /// No description provided for @clubSpoilerHidden.
  ///
  /// In fr, this message translates to:
  /// **'Spoiler : parle de la page {page}. Touche pour lire quand même.'**
  String clubSpoilerHidden(int page);

  /// No description provided for @clubSpoilerMaskedShort.
  ///
  /// In fr, this message translates to:
  /// **'Message masqué (spoiler)'**
  String get clubSpoilerMaskedShort;

  /// No description provided for @clubSpoilerPageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Jusqu\'à quelle page ?'**
  String get clubSpoilerPageTitle;

  /// No description provided for @clubSpoilerPageHelp.
  ///
  /// In fr, this message translates to:
  /// **'Ton message sera masqué pour ceux qui n\'ont pas encore lu cette page.'**
  String get clubSpoilerPageHelp;

  /// No description provided for @clubPageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Page'**
  String get clubPageLabel;

  /// No description provided for @clubMessageNotPublished.
  ///
  /// In fr, this message translates to:
  /// **'Non publié'**
  String get clubMessageNotPublished;

  /// No description provided for @clubMessageError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'envoyer le message. Réessaie.'**
  String get clubMessageError;

  /// No description provided for @clubMessageDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le message'**
  String get clubMessageDelete;

  /// No description provided for @clubMessageReport.
  ///
  /// In fr, this message translates to:
  /// **'Signaler le message'**
  String get clubMessageReport;

  /// No description provided for @clubJoinToTalk.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins le club pour participer à la discussion.'**
  String get clubJoinToTalk;

  /// No description provided for @clubPublicNotice.
  ///
  /// In fr, this message translates to:
  /// **'Club public : tous les lecteurs peuvent lire cette discussion.'**
  String get clubPublicNotice;

  /// No description provided for @clubLoadOlder.
  ///
  /// In fr, this message translates to:
  /// **'Voir les messages plus anciens'**
  String get clubLoadOlder;

  /// No description provided for @clubDiscussionLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger la discussion.'**
  String get clubDiscussionLoadError;

  /// No description provided for @clubRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get clubRetry;

  /// No description provided for @clubInvitedYou.
  ///
  /// In fr, this message translates to:
  /// **'{name} t\'invite à rejoindre « {club} »'**
  String clubInvitedYou(String club, String name);

  /// No description provided for @clubInvitationDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get clubInvitationDecline;

  /// No description provided for @clubTalkedAbout.
  ///
  /// In fr, this message translates to:
  /// **'{name} parle de « {title} » dans {club}'**
  String clubTalkedAbout(String club, String name, String title);

  /// No description provided for @clubRepliedToYou.
  ///
  /// In fr, this message translates to:
  /// **'{name} t\'a répondu à propos de « {title} »'**
  String clubRepliedToYou(String name, String title);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
