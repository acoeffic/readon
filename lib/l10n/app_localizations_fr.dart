// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navFeed => 'Feed';

  @override
  String get navLibrary => 'Biblio';

  @override
  String get navMuse => 'Muse';

  @override
  String get navClub => 'Club';

  @override
  String get navProfile => 'Mon espace';

  @override
  String get tutorialDashboardTitle => 'Ton résumé du jour';

  @override
  String get tutorialDashboardDescription =>
      'Ta série, tes minutes du jour et tes pages de la semaine — un coup d\'œil pour suivre tes progrès.';

  @override
  String get tutorialFeedTitle => 'Ton feed';

  @override
  String get tutorialFeedDescription =>
      'Retrouve ici l\'activité de tes amis, les tendances et tes lectures en cours.';

  @override
  String get tutorialMuseTitle => 'Muse, ton coach IA';

  @override
  String get tutorialMuseDescription =>
      'Discute avec Muse pour des recommandations, des résumés ou parler de tes lectures.';

  @override
  String get tutorialFabTitle => 'Démarre une lecture';

  @override
  String get tutorialFabDescription =>
      'Appuie ici pour lancer une session sur un livre — on s\'occupe de chronométrer pour toi.';

  @override
  String get tutorialProfileTitle => 'Ton espace';

  @override
  String get tutorialProfileDescription =>
      'Tes statistiques, tes badges, tes objectifs et tes paramètres se trouvent ici.';

  @override
  String get tutorialNext => 'Suivant';

  @override
  String get tutorialDone => 'Terminé';

  @override
  String get tutorialSkip => 'Passer';

  @override
  String get kindleSyncedAutomatically => 'Kindle synchronisé automatiquement';

  @override
  String get kindleSessionExpired =>
      'Ta connexion Kindle a expiré, reconnecte-toi pour continuer la synchronisation';

  @override
  String get kindleReconnect => 'Reconnecter';

  @override
  String get kindleStopSyncing => 'Ne plus synchroniser';

  @override
  String get kindleSyncDisabled =>
      'Synchro Kindle désactivée. Tu peux la réactiver dans les réglages.';

  @override
  String get sessionSourceKindle => 'Lu sur Kindle · durée estimée';

  @override
  String kindleSessionsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lectures Kindle ajoutées',
      one: 'Ta lecture Kindle a été ajoutée',
    );
    return '$_temp0';
  }

  @override
  String get enterEmailToReset => 'Entre ton email pour réinitialiser';

  @override
  String get emailSentCheckInbox => 'Email envoyé, vérifie ta boîte.';

  @override
  String get errorSendingEmail => 'Erreur lors de l\'envoi de l\'email';

  @override
  String tooManyAttemptsRetryIn(int seconds) {
    return 'Trop de tentatives. Réessaie dans ${seconds}s';
  }

  @override
  String get emailAndPasswordRequired => 'Email et mot de passe requis';

  @override
  String get loginFailed => 'Connexion impossible';

  @override
  String get unknownError => 'Erreur inconnue';

  @override
  String get errorSignInApple => 'Erreur lors de la connexion avec Apple';

  @override
  String get errorSignInGoogle => 'Erreur lors de la connexion avec Google';

  @override
  String get welcomeBack => 'Welcome back,';

  @override
  String get reader => 'reader.';

  @override
  String get email => 'EMAIL';

  @override
  String get emailLower => 'Email';

  @override
  String get password => 'PASSWORD';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get continueReading => 'Continue Reading';

  @override
  String get or => 'or';

  @override
  String get newToLexDay => 'New to LexDay? ';

  @override
  String get createAnAccount => 'Create an account';

  @override
  String get continueWithoutAccount => 'Continuer sans compte';

  @override
  String get guestModeBannerTitle => 'Mode invité';

  @override
  String get guestModeBannerSubtitle =>
      'Crée un compte pour profiter de toutes les fonctionnalités.';

  @override
  String get guestRequireAccountTitle => 'Crée un compte gratuit';

  @override
  String get sessionExpiredReconnect =>
      'Ta session a expiré, reconnecte-toi pour continuer.';

  @override
  String get guestRequireAccountSubtitle =>
      'Cette action nécessite un compte LexDay. Crée le tien en quelques secondes pour continuer.';

  @override
  String get guestSignUpCta => 'Créer un compte';

  @override
  String get guestSignInCta => 'J\'ai déjà un compte';

  @override
  String get guestCancelCta => 'Plus tard';

  @override
  String get emailAlreadyUsed => 'Email déjà utilisé';

  @override
  String get emailAlreadyUsedMessage =>
      'Cette adresse email est déjà associée à un compte existant. Souhaitez-vous réinitialiser votre mot de passe ?';

  @override
  String get back => 'Retour';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get resetEmailSent =>
      'Email de réinitialisation envoyé. Vérifie ta boîte mail.';

  @override
  String get passwordMin8Chars =>
      'Le mot de passe doit contenir au moins 8 caractères';

  @override
  String get passwordRequirements =>
      'Le mot de passe doit contenir majuscule, minuscule et chiffre';

  @override
  String get resetNewPasswordTitle => 'Nouveau mot de passe';

  @override
  String get resetNewPasswordHeading => 'Choisis un nouveau mot de passe';

  @override
  String get resetNewPasswordSubtitle =>
      'Saisis ton nouveau mot de passe ci-dessous.';

  @override
  String get newPasswordLabel => 'Nouveau mot de passe';

  @override
  String get confirmPasswordLabel => 'Confirme le mot de passe';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get updatePasswordButton => 'Mettre à jour le mot de passe';

  @override
  String get passwordUpdatedSuccess => 'Mot de passe mis à jour.';

  @override
  String get mustAcceptTerms =>
      'Vous devez accepter les conditions d\'utilisation';

  @override
  String get accountCreatedCheckEmail => 'Compte créé, vérifie tes emails.';

  @override
  String get createAccountTitle => 'Créer un compte';

  @override
  String get joinLexDay => 'Rejoins LexDay';

  @override
  String get enterInfoToStart => 'Entre tes informations pour commencer à lire';

  @override
  String get name => 'Nom';

  @override
  String get yourName => 'Ton nom';

  @override
  String get yourEmail => 'ton.email@mail.com';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get alreadyHaveAccount => 'Déjà un compte ? Se connecter';

  @override
  String get legalNotices => 'Mentions légales';

  @override
  String get emailSent => 'Email envoyé';

  @override
  String get checkYourEmail => 'Vérifie ta boîte mail';

  @override
  String get confirmEmailSent =>
      'Nous t\'avons envoyé un lien pour confirmer ton adresse email.';

  @override
  String confirmEmailSentTo(String email) {
    return 'Nous avons envoyé un lien à $email. Clique dessus pour activer ton compte.';
  }

  @override
  String get iConfirmedMyEmail => 'J\'ai confirmé mon email';

  @override
  String get resendConfirmationEmail => 'Renvoyer l\'email de confirmation';

  @override
  String resendConfirmationCooldown(int seconds) {
    return 'Réessaie dans ${seconds}s';
  }

  @override
  String get resendConfirmationSent =>
      'Email de confirmation renvoyé. Vérifie ta boîte.';

  @override
  String resendConfirmationError(String message) {
    return 'Impossible de renvoyer l\'email : $message';
  }

  @override
  String get emailNotConfirmedTitle => 'Email non confirmé';

  @override
  String get emailNotConfirmedMessage =>
      'Ton compte n\'est pas encore activé. Clique sur le lien reçu par email, ou demande un nouveau lien.';

  @override
  String get suggestionsForYou => 'Suggestions pour toi';

  @override
  String bookAddedToLibrary(String title) {
    return '$title ajouté à votre bibliothèque';
  }

  @override
  String get errorAddingBook => 'Erreur lors de l\'ajout du livre';

  @override
  String get recentSessions => 'Sessions récentes';

  @override
  String get recentBadges => 'Badges récents';

  @override
  String get friendsActivity => 'Activité de tes amis';

  @override
  String get refresh => 'Rafraîchir';

  @override
  String get friendsNotReadToday =>
      'Tes amis n\'ont pas encore lu aujourd\'hui';

  @override
  String get noActivityYet => 'Pas encore d\'activité';

  @override
  String get addFriendsToSeeActivity =>
      'Ajoutez des amis pour voir leurs lectures!';

  @override
  String get shareInviteText =>
      '📖 Rejoins-moi sur LexDay !\n\nTu lis quoi en ce moment ? 👀\nhttps://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String errorGeneric(String message) {
    return 'Erreur: $message';
  }

  @override
  String get myLibrary => 'Ma Bibliothèque';

  @override
  String get refreshTooltip => 'Rafraîchir';

  @override
  String get searchBook => 'Rechercher un livre...';

  @override
  String get statusLabel => 'Statut';

  @override
  String get genreLabel => 'Genre';

  @override
  String get noBooksInLibrary => 'Aucun livre dans votre bibliothèque';

  @override
  String get scanOrSyncBooks =>
      'Scannez une couverture ou synchronisez vos livres Kindle';

  @override
  String authorFoundForBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return 'Auteur trouvé pour $count livre$_temp0';
  }

  @override
  String get noAuthorFound => 'Aucun auteur trouvé';

  @override
  String get errorSearchingAuthors => 'Erreur lors de la recherche des auteurs';

  @override
  String get searchingInProgress => 'Recherche en cours...';

  @override
  String get searchMissingAuthors => 'Rechercher les auteurs manquants';

  @override
  String get settings => 'Paramètres';

  @override
  String get profileSection => 'Profil';

  @override
  String get editName => '✏️ Modifier le nom';

  @override
  String get uploadingPhoto => '📸 Upload en cours...';

  @override
  String get changeProfilePicture => '📸 Changer la photo de profil';

  @override
  String get subscriptionSection => 'Abonnement';

  @override
  String get upgradeToPremium => 'Passer à Premium';

  @override
  String get freeTrial => 'Essai gratuit';

  @override
  String freeTrialUntil(String date) {
    return 'Essai gratuit (jusqu\'au $date)';
  }

  @override
  String get premiumActive => 'Premium actif';

  @override
  String premiumActiveUntil(String date) {
    return 'Premium actif (jusqu\'au $date)';
  }

  @override
  String get manageSubscriptionTitle => 'Gérer mon abonnement';

  @override
  String manageSubscriptionButton(String store) {
    return 'Gérer sur $store';
  }

  @override
  String manageSubscriptionHint(String store) {
    return 'Pour modifier ou annuler ton abonnement, ouvre la gestion des abonnements de $store. L\'annulation prend effet à la fin de la période en cours.';
  }

  @override
  String get subPlanLabel => 'Formule';

  @override
  String get subPriceLabel => 'Prix';

  @override
  String get subStartDateLabel => 'Abonné depuis';

  @override
  String get subNextRenewalLabel => 'Prochain renouvellement';

  @override
  String get subEndsOnLabel => 'Se termine le';

  @override
  String get subAutoRenewLabel => 'Renouvellement automatique';

  @override
  String get enabled => 'Activé';

  @override
  String get disabled => 'Désactivé';

  @override
  String get noActiveSubscription => 'Aucun abonnement actif';

  @override
  String get noActiveSubscriptionHint =>
      'Tu utilises LexDay dans sa version gratuite. Passe à Premium pour débloquer toutes les fonctionnalités.';

  @override
  String get purchasesRestored => 'Achats restaurés avec succès';

  @override
  String get noPurchasesToRestore => 'Aucun achat à restaurer';

  @override
  String get privacySection => 'Confidentialité';

  @override
  String get privateProfile => '🔒 Profil privé';

  @override
  String get statsHidden => 'Tes statistiques sont cachées';

  @override
  String get statsPublic => 'Tes statistiques sont publiques';

  @override
  String get privateProfileInfoOn =>
      'Les autres utilisateurs ne verront que ton nom et ta photo de profil.';

  @override
  String get privateProfileInfoOff =>
      'Les autres utilisateurs pourront voir tes badges, livres, flow et statistiques.';

  @override
  String get hideReadingHours => '⏱️ Masquer les heures de lecture';

  @override
  String get readingHoursHidden => 'Tes heures de lecture sont cachées';

  @override
  String get readingHoursVisible => 'Tes heures de lecture sont visibles';

  @override
  String get readingHoursInfo =>
      'Les autres utilisateurs ne verront pas ton temps de lecture total.';

  @override
  String get profilePrivateEnabled =>
      'Profil privé activé. Seuls tes amis verront tes statistiques.';

  @override
  String get profilePublicEnabled =>
      'Profil public activé. Tout le monde peut voir tes statistiques.';

  @override
  String get readingHoursHiddenSnack => 'Heures de lecture masquées.';

  @override
  String get readingHoursVisibleSnack => 'Heures de lecture visibles.';

  @override
  String get readingSection => 'Lecture';

  @override
  String get editReadingGoal => '🎯 Modifier l\'objectif de lecture';

  @override
  String get flowNotifications => '🔔 Notifications de flow';

  @override
  String get kindleSection => 'Kindle';

  @override
  String get resyncKindle => '📚 Resynchroniser Kindle';

  @override
  String get connectKindle => '📚 Connecter Kindle';

  @override
  String lastSync(String date) {
    return '✅ Dernière sync: $date';
  }

  @override
  String get autoSync => 'Sync automatique';

  @override
  String get kindleAutoSyncDescription =>
      'Synchronise tes livres Kindle à chaque ouverture';

  @override
  String get kindleSyncedSuccess => 'Kindle synchronisé avec succès !';

  @override
  String get kindleDisconnect => 'Déconnecter mon Kindle';

  @override
  String get kindleDisconnectConfirmTitle => 'Déconnecter le compte Kindle ?';

  @override
  String get kindleDisconnectConfirmMessage =>
      'Tes livres déjà importés seront conservés dans ta bibliothèque LexDay. Les cookies de connexion, le cache local et tes statistiques Kindle seront supprimés.';

  @override
  String get kindleDisconnectedSuccess => 'Compte Kindle déconnecté';

  @override
  String get notionSection => 'Notion';

  @override
  String connectedTo(String name) {
    return 'Connecté à $name';
  }

  @override
  String get notionSheetsDescription =>
      'Tes fiches de lecture peuvent être envoyées vers Notion';

  @override
  String get reconnect => 'Reconnecter';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get connectNotion => '📝 Connecter Notion';

  @override
  String get notionSyncDescription =>
      'Synchronise tes fiches de lecture IA vers une base Notion';

  @override
  String get disconnectNotionTitle => 'Déconnecter Notion ?';

  @override
  String get disconnectNotionMessage =>
      'Tes fiches déjà synchronisées resteront dans Notion.';

  @override
  String get notionDisconnected => 'Notion déconnecté';

  @override
  String get appearanceSection => 'Apparence';

  @override
  String get lightTheme => '🌞 Thème clair';

  @override
  String get lightThemeActive => '🌞 Thème clair (actif)';

  @override
  String get darkTheme => '🌙 Thème sombre';

  @override
  String get darkThemeActive => '🌙 Thème sombre (actif)';

  @override
  String get systemTheme => '📱 Automatique';

  @override
  String get systemThemeActive => '📱 Automatique (actif)';

  @override
  String get languageSection => 'Langue';

  @override
  String get frenchActive => '🇫🇷 Français (actif)';

  @override
  String get french => '🇫🇷 Français';

  @override
  String get english => '🇬🇧 English';

  @override
  String get englishActive => '🇬🇧 English (active)';

  @override
  String get spanish => '🇪🇸 Español';

  @override
  String get spanishActive => '🇪🇸 Español (activo)';

  @override
  String get accountSection => 'Compte';

  @override
  String get manageConnections => '🖥️ Gérer connexions & appareils';

  @override
  String get legalSection => 'Légal';

  @override
  String get termsOfService => '📜 Conditions d\'utilisation';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get legalNoticesItem => '⚖️ Mentions légales';

  @override
  String get logoutTitle => 'Se déconnecter ?';

  @override
  String get logoutMessage => 'Tu vas être déconnecté. Continuer ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get logout => '❌ Se déconnecter';

  @override
  String get dangerZone => 'Zone de danger';

  @override
  String get deleteAccountWarning =>
      'La suppression du compte est irréversible.';

  @override
  String get deleteMyAccount => 'Supprimer mon compte';

  @override
  String get deleteAccountTitle => 'Supprimer ton compte ?';

  @override
  String get deleteAccountMessage =>
      'Cette action est irréversible. Toutes tes données (livres, sessions de lecture, badges, amis, groupes) seront définitivement supprimées.';

  @override
  String get continueButton => 'Continuer';

  @override
  String get confirmDeletion => 'Confirmer la suppression';

  @override
  String get typeDeleteToConfirm =>
      'Pour confirmer, tape SUPPRIMER ci-dessous :';

  @override
  String get deleteKeyword => 'SUPPRIMER';

  @override
  String get deleteForever => 'Supprimer définitivement';

  @override
  String errorDeletingAccount(String error) {
    return 'Erreur lors de la suppression : $error';
  }

  @override
  String get editNameTitle => 'Modifier le nom';

  @override
  String get displayName => 'Nom d\'affichage';

  @override
  String get save => 'Enregistrer';

  @override
  String get nameMinLength => 'Le nom doit contenir au moins 2 caractères';

  @override
  String get nameMaxLength => 'Le nom ne doit pas dépasser 50 caractères';

  @override
  String get nameUpdated => 'Nom mis à jour!';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get chooseFromGallery => 'Choisir dans la galerie';

  @override
  String get imageTooLarge => 'Image trop grande. Taille maximum: 5MB';

  @override
  String get unsupportedFormat =>
      'Format non supporté. Utilisez JPG, PNG ou WebP';

  @override
  String get notConnected => 'Non connecté';

  @override
  String get profilePictureUpdated => '✅ Photo de profil mise à jour!';

  @override
  String timeAgoMinutes(int minutes) {
    return 'il y a $minutes min';
  }

  @override
  String timeAgoHours(int hours) {
    return 'il y a ${hours}h';
  }

  @override
  String timeAgoDays(int days) {
    return 'il y a ${days}j';
  }

  @override
  String get libraryEmpty => 'Votre bibliothèque est vide';

  @override
  String get sessionAbandoned => 'Session abandonnée';

  @override
  String get muse => '💡 Muse';

  @override
  String get newBook => 'Nouveau livre';

  @override
  String get myLibraryFab => 'Ma bibliothèque';

  @override
  String get searchEllipsis => 'Rechercher...';

  @override
  String get noBookFound => 'Aucun livre trouvé';

  @override
  String get abandonSessionTitle => 'Abandonner la session';

  @override
  String get abandonSessionMessage =>
      'Voulez-vous vraiment abandonner cette session de lecture ?';

  @override
  String get no => 'Non';

  @override
  String get yes => 'Oui';

  @override
  String get leaveSessionTitle => 'Quitter la session';

  @override
  String get leaveSessionMessage =>
      'La session reste active. Vous pourrez la terminer plus tard.';

  @override
  String get stay => 'Rester';

  @override
  String get leave => 'Quitter';

  @override
  String get sessionInProgress => 'SESSION EN COURS';

  @override
  String get cancelSessionTitle => 'Annuler la session';

  @override
  String get cancelSessionMessage =>
      'Êtes-vous sûr de vouloir annuler cette session de lecture ?';

  @override
  String errorCapture(String error) {
    return 'Erreur lors de la capture: $error';
  }

  @override
  String get errorGoogleBooks => 'Erreur recherche Google Books';

  @override
  String get termsOfServiceTitle => 'Conditions d\'utilisation';

  @override
  String get privacyPolicyTitle => 'Politique de confidentialité';

  @override
  String get legalNoticesTitle => 'Mentions légales';

  @override
  String get iAcceptTerms => 'J\'accepte les conditions';

  @override
  String get sessionDuration => 'DURÉE DE SESSION';

  @override
  String get startPage => 'Page de départ';

  @override
  String get streakLabel => 'Série';

  @override
  String streakDays(int days) {
    return '$days jours';
  }

  @override
  String get endSessionSlide => 'Terminer la session';

  @override
  String get abandonButton => 'Abandonner';

  @override
  String quickStartBanner(String title, int page) {
    return 'Lecture de $title, p. $page';
  }

  @override
  String get quickStartChange => 'Changer';

  @override
  String get newAnnotation => 'Nouvelle annotation';

  @override
  String get annotationText => 'Texte';

  @override
  String get annotationPhoto => 'Photo';

  @override
  String get annotationVoice => 'Vocal';

  @override
  String get retakePhoto => 'Reprendre la photo';

  @override
  String get extractingText => 'Extraction du texte...';

  @override
  String get micPermissionRequired => 'Permission microphone requise';

  @override
  String get tapToRecord => 'Appuyez pour enregistrer';

  @override
  String get recordingInProgress => 'Enregistrement en cours...';

  @override
  String get retakeRecording => 'Refaire';

  @override
  String get transcriptionInProgress => 'Transcription en cours...';

  @override
  String get hintExtractedText => 'Texte extrait (modifiable)...';

  @override
  String get hintTranscription => 'Transcription (modifiable)...';

  @override
  String get hintAnnotation => 'Notez votre pensée, une citation...';

  @override
  String get voiceAnnotationSaved => 'Annotation vocale sauvegardée !';

  @override
  String get annotationSaved => 'Annotation sauvegardée !';

  @override
  String get transcribing => 'Transcription...';

  @override
  String get pageHint => 'Page';

  @override
  String errorSelection(String error) {
    return 'Erreur lors de la sélection: $error';
  }

  @override
  String get pageNotDetected =>
      'Numéro de page non détecté. Saisissez-le manuellement.';

  @override
  String get pageNotDetectedManual =>
      'Numéro de page non détecté. Vous pouvez le saisir manuellement ci-dessous.';

  @override
  String endPageBeforeStartDetailed(int endPage, int startPage) {
    return 'La page de fin ($endPage) ne peut pas être avant la page de début ($startPage).';
  }

  @override
  String ocrError(String error) {
    return 'Erreur OCR: $error';
  }

  @override
  String get invalidPageNumber => 'Veuillez saisir un numéro de page valide.';

  @override
  String get captureOrEnterPage =>
      'Veuillez capturer une photo ou saisir un numéro de page.';

  @override
  String get endPageBeforeStart =>
      'La page de fin ne peut pas être avant la page de début.';

  @override
  String get finishBookTitle => 'Terminer le livre';

  @override
  String get finishBookConfirm => 'Félicitations! Avez-vous terminé ce livre ?';

  @override
  String get yesFinished => 'Oui, terminé!';

  @override
  String get endReading => 'Terminer la lecture';

  @override
  String get currentSession => 'Session en cours';

  @override
  String startedAtPage(int page) {
    return 'Commencée à la page $page';
  }

  @override
  String durationValue(String duration) {
    return 'Durée: $duration';
  }

  @override
  String get instructions => 'Instructions';

  @override
  String get instructionEndPhoto => '1. Photographiez votre dernière page lue';

  @override
  String get instructionEndVisible =>
      '2. Assurez-vous que le numéro est visible';

  @override
  String get instructionEndValidate =>
      '3. Validez pour enregistrer votre progression';

  @override
  String get instructionStartPhoto =>
      '1. Photographiez la page où vous commencez';

  @override
  String get instructionStartVisible =>
      '2. Assurez-vous que le numéro de page est visible';

  @override
  String get instructionStartOcr =>
      '3. L\'OCR détectera automatiquement le numéro';

  @override
  String get takePhotoBtn => 'Prendre Photo';

  @override
  String get galleryBtn => 'Galerie';

  @override
  String get analyzing => 'Analyse en cours...';

  @override
  String get photoCaptured => 'Photo capturée:';

  @override
  String get pageCorrected => 'Page corrigée:';

  @override
  String get pageDetected => 'Page détectée:';

  @override
  String pagesReadCount(int count) {
    return 'Pages lues: $count';
  }

  @override
  String get correctNumber => 'Corriger le numéro';

  @override
  String get pageNumberLabel => 'Numéro de page';

  @override
  String startPagePrefix(int page) {
    return 'Page de début: $page';
  }

  @override
  String get validate => 'Valider';

  @override
  String get orEnterManually => 'Ou saisissez le numéro directement:';

  @override
  String get startReadingTitle => 'Démarrer une lecture';

  @override
  String get sessionAlreadyActive => 'Une session est déjà en cours';

  @override
  String get resumeSession => 'Reprendre la session';

  @override
  String get startReadingSession => 'Démarrer la session de lecture';

  @override
  String get congratulations => 'Félicitations!';

  @override
  String get bookFinishedExcl => 'Livre terminé!';

  @override
  String get continueExcl => 'Continuer!';

  @override
  String get flowBadgeTitle => 'Badge Flow!';

  @override
  String consecutiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 's',
      one: '',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$days jour$_temp0 consécutif$_temp1!';
  }

  @override
  String museBookFinished(String title) {
    return 'Bravo pour $title ! Envie que Muse te conseille ta prochaine lecture ?';
  }

  @override
  String get later => 'Plus tard';

  @override
  String get chatWithMuse => 'Discuter avec Muse';

  @override
  String get defaultUser => 'Utilisateur';

  @override
  String get mySessions => 'Mes Sessions';

  @override
  String get myStatistics => 'Statistiques';

  @override
  String get myLists => 'Mes Listes';

  @override
  String get statistics => 'Statistiques';

  @override
  String get readingStatistics => 'Statistiques de lecture';

  @override
  String get featureComingSoon => 'Fonctionnalité à venir';

  @override
  String get cannotAddBook => 'Impossible d\'ajouter ce livre';

  @override
  String get titleAuthorPagesRequired => 'Titre, auteur et pages requis';

  @override
  String get bookAdded => 'Livre ajouté';

  @override
  String get errorAdding => 'Erreur lors de l\'ajout';

  @override
  String get addBookTitle => 'Ajouter un livre';

  @override
  String get googleBooksSearchTitle => 'Recherche Google Books';

  @override
  String get titleAuthorIsbn => 'Titre, auteur ou ISBN';

  @override
  String get noTitleDefault => 'Sans titre';

  @override
  String get addButton => 'Ajouter';

  @override
  String get manualAdd => 'Ajout manuel';

  @override
  String get titleHint => 'Titre';

  @override
  String get authorHint => 'Auteur';

  @override
  String get totalPages => 'Pages totales';

  @override
  String get activeSessionDialogTitle => 'Session en cours';

  @override
  String get activeSessionDialogMessage =>
      'Une session de lecture est déjà en cours pour ce livre.';

  @override
  String pageAtNumber(int page) {
    return 'Page $page';
  }

  @override
  String get whatDoYouWant => 'Que voulez-vous faire ?';

  @override
  String get resume => 'Reprendre';

  @override
  String get sessionCompleted => 'SESSION TERMINÉE';

  @override
  String get sessionCompletedTitle => 'Session terminée !';

  @override
  String get myReadingDefault => 'Ma lecture';

  @override
  String get durationStatLabel => 'durée';

  @override
  String get pagesReadStatLabel => 'pages lues';

  @override
  String get streakStatLabel => 'série';

  @override
  String streakDaysShort(int days) {
    return '$days j.';
  }

  @override
  String get readingPace => 'Rythme de lecture';

  @override
  String get avgTimePerPage => 'Temps moyen par page';

  @override
  String get estimatedBookEnd => 'Fin estimée du livre';

  @override
  String get vsYourAverage => 'vs. ta moyenne';

  @override
  String fasterPercent(int percent) {
    return '+$percent% plus rapide';
  }

  @override
  String slowerPercent(int percent) {
    return '$percent% plus lent';
  }

  @override
  String get withinAverage => 'Dans ta moyenne';

  @override
  String get sessionInsights => 'Insights de la session';

  @override
  String get viewFullReport => '✨ Voir le bilan complet';

  @override
  String get paceAndTrends => 'Rythme, tendances, estimation de fin et plus';

  @override
  String get tryPremium => 'Essayer';

  @override
  String get shareSession => 'Partager la session';

  @override
  String get hideSession => 'Masquer cette session';

  @override
  String get sessionHiddenFromRankings => 'Session masquée des classements';

  @override
  String get errorHidingSession => 'Erreur lors du masquage';

  @override
  String get skip => 'Passer';

  @override
  String nPages(int count) {
    return '$count pages';
  }

  @override
  String get bookCompletedHeader => 'LIVRE TERMINÉ';

  @override
  String get bookCompletedTitle => 'Livre terminé !';

  @override
  String get congratsFinished => 'Félicitations, tu as terminé';

  @override
  String get completed => 'Terminé';

  @override
  String get ofReading => 'de lecture';

  @override
  String get sessions => 'sessions';

  @override
  String readingDaysCount(int count) {
    return '$count jours de lecture';
  }

  @override
  String get bookReport => 'Bilan du livre';

  @override
  String get avgPace => 'Rythme moyen';

  @override
  String get preferredSlot => 'Créneau préféré';

  @override
  String get bestSession => 'Meilleure session';

  @override
  String get readingRegularity => 'Régularité de lecture';

  @override
  String get morningSlot => 'Matin (6h–12h)';

  @override
  String get afternoonSlot => 'Après-midi (12h–18h)';

  @override
  String get eveningSlot => 'Soir (18h–22h)';

  @override
  String get nightSlot => 'Nuit (22h–6h)';

  @override
  String get unknownSlot => 'Inconnu';

  @override
  String pagesInDuration(int pages, String duration) {
    return '$pages pages en $duration';
  }

  @override
  String daysPerWeek(String count) {
    return '$count j/sem';
  }

  @override
  String get unlockedBadges => 'Badges débloqués';

  @override
  String get share => 'Partager';

  @override
  String get backToHome => 'Retour à l\'accueil';

  @override
  String get paceAndSlots => 'Rythme, créneaux, régularité et plus';

  @override
  String get clubSubtitle => 'communauté';

  @override
  String get readingClubs => 'Clubs de lecture';

  @override
  String get readingClub => 'Club de lecture';

  @override
  String get myClubs => 'Mes clubs';

  @override
  String get myGroups => 'Mes groupes';

  @override
  String get discover => 'Découvrir';

  @override
  String get discoverReadersTitle => 'Découvrir des lecteurs';

  @override
  String get discoverReadersSubtitle => 'Trouve des profils qui te ressemblent';

  @override
  String get createClub => 'Créer un Club';

  @override
  String get noGroups => 'Aucun groupe';

  @override
  String get createOrJoinGroup => 'Créez ou rejoignez un groupe de lecture';

  @override
  String get noPublicGroups => 'Aucun groupe public';

  @override
  String get beFirstToCreate => 'Soyez le premier à créer un groupe public !';

  @override
  String get privateTag => 'Privé';

  @override
  String get adminTag => 'Admin';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$count membre$_temp0';
  }

  @override
  String byCreator(String name) {
    return 'par $name';
  }

  @override
  String get limitReached => 'Limite atteinte';

  @override
  String groupLimitMessage(int max) {
    return 'Tu as atteint la limite de $max clubs de lecture. Passe à Premium pour en rejoindre autant que tu veux !';
  }

  @override
  String get becomePremium => 'Devenir Premium';

  @override
  String get leaveGroupTitle => 'Quitter le groupe ?';

  @override
  String get leaveGroupMessage => 'Voulez-vous vraiment quitter ce groupe ?';

  @override
  String get leftGroup => 'Vous avez quitté le groupe';

  @override
  String get groupNotFound => 'Groupe introuvable';

  @override
  String get members => 'Membres';

  @override
  String get activities => 'Activités';

  @override
  String get activeChallenges => 'Défis actifs';

  @override
  String get createChallenge => 'Créer un défi';

  @override
  String get noChallengeActive => 'Aucun défi actif';

  @override
  String get groupActivities => 'Activités du groupe';

  @override
  String get noActivity => 'Aucune activité';

  @override
  String get activitiesWillAppear =>
      'Les activités des membres apparaîtront ici';

  @override
  String readPagesOf(int pages, String title) {
    return 'a lu $pages pages de \"$title\"';
  }

  @override
  String finishedBook(String title) {
    return 'a terminé \"$title\" 🎉';
  }

  @override
  String get joinedGroup => 'a rejoint le groupe';

  @override
  String recommendsBook(String title) {
    return 'recommande \"$title\"';
  }

  @override
  String get unknownActivity => 'activité inconnue';

  @override
  String get justNow => 'À l\'instant';

  @override
  String get createGroupTitle => 'Créer un groupe';

  @override
  String get addPhoto => 'Ajouter une photo';

  @override
  String get groupNameRequired => 'Nom du groupe *';

  @override
  String get groupNameHint => 'Ex: Club des lecteurs SF';

  @override
  String get nameRequired => 'Le nom est requis';

  @override
  String get descriptionOptional => 'Description (optionnel)';

  @override
  String get describeGroup => 'Décrivez votre groupe de lecture...';

  @override
  String get privateGroup => 'Groupe privé';

  @override
  String get inviteOnly => 'Uniquement accessible sur invitation';

  @override
  String get visibleToAll => 'Visible par tous les utilisateurs';

  @override
  String get creatorAdminInfo =>
      'En tant que créateur, vous serez automatiquement administrateur du groupe et pourrez inviter d\'autres membres.';

  @override
  String get createGroup => 'Créer le groupe';

  @override
  String get groupCreated => 'Groupe créé avec succès!';

  @override
  String get allFriendsInGroup => 'Tous vos amis sont déjà membres du groupe';

  @override
  String get inviteFriend => 'Inviter un ami';

  @override
  String invitationSent(String name) {
    return '✅ Invitation envoyée à $name';
  }

  @override
  String roleUpdated(String name) {
    return 'Rôle de $name mis à jour';
  }

  @override
  String get removeFromGroupTitle => 'Retirer du groupe ?';

  @override
  String removeFromGroupMessage(String name) {
    return 'Voulez-vous retirer $name du groupe ?';
  }

  @override
  String get removeButton => 'Retirer';

  @override
  String memberRemoved(String name) {
    return '$name a été retiré du groupe';
  }

  @override
  String get demoteToMember => 'Rétrograder en membre';

  @override
  String get promoteAdmin => 'Promouvoir admin';

  @override
  String get removeFromGroup => 'Retirer du groupe';

  @override
  String membersCount(int count) {
    return 'Membres ($count)';
  }

  @override
  String get noMembers => 'Aucun membre';

  @override
  String get youTag => 'Vous';

  @override
  String get administrator => 'Administrateur';

  @override
  String get memberRole => 'Membre';

  @override
  String get photoUpdated => 'Photo mise à jour';

  @override
  String get changesSaved => 'Modifications enregistrées';

  @override
  String get deleteGroupTitle => 'Supprimer le groupe ?';

  @override
  String get deleteGroupMessage =>
      'Cette action est irréversible. Tous les membres seront retirés et les données du groupe seront perdues.';

  @override
  String get deleteButton => 'Supprimer';

  @override
  String get confirmDeleteGroupTitle => 'Confirmer la suppression';

  @override
  String confirmDeleteGroupMessage(String name) {
    return 'Voulez-vous vraiment supprimer \"$name\" définitivement ?';
  }

  @override
  String get groupDeleted => 'Groupe supprimé';

  @override
  String get currentReading => 'Lecture du moment';

  @override
  String get noCurrentReading => 'Aucun livre en cours';

  @override
  String get setCurrentReading => 'Définir la lecture du groupe';

  @override
  String get inviteMembers => 'Inviter des membres';

  @override
  String get changeImage => 'Changer l\'image';

  @override
  String get groupSettings => 'Réglages du groupe';

  @override
  String get groupPhoto => 'Photo du groupe';

  @override
  String get information => 'Informations';

  @override
  String get description => 'Description';

  @override
  String get visibility => 'Visibilité';

  @override
  String get publicGroup => 'Groupe public';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get manageMembers => 'Gérer les membres';

  @override
  String get manageMembersSubtitle => 'Voir, inviter et gérer les rôles';

  @override
  String get deleteChallengeTitle => 'Supprimer le défi ?';

  @override
  String get deleteChallengeMessage => 'Cette action est irréversible.';

  @override
  String get challengeDeleted => 'Défi supprimé';

  @override
  String get expired => 'Expiré';

  @override
  String daysRemaining(int days) {
    return '${days}j restants';
  }

  @override
  String hoursRemaining(int hours) {
    return '${hours}h restantes';
  }

  @override
  String minutesRemaining(int minutes) {
    return '${minutes}min restantes';
  }

  @override
  String get readABook => 'Lire un livre';

  @override
  String pagesToRead(int count) {
    return '$count pages à lire';
  }

  @override
  String dailyChallenge(int minutes, int days) {
    return '$minutes min/jour pendant $days jours';
  }

  @override
  String get challengeDetail => 'Détail du défi';

  @override
  String get leaveChallenge => 'Quitter le défi';

  @override
  String get joinChallenge => 'Rejoindre le défi';

  @override
  String get leftChallenge => 'Vous avez quitté le défi';

  @override
  String get joinedChallenge => 'Vous participez au défi !';

  @override
  String participantsCount(int count) {
    return 'Participants ($count)';
  }

  @override
  String get noParticipants => 'Aucun participant';

  @override
  String get challengeCompleted => 'Terminé !';

  @override
  String get challengeInProgress => 'En cours...';

  @override
  String progressPages(int progress, int target) {
    return '$progress / $target pages';
  }

  @override
  String progressDays(int progress, int target) {
    return '$progress / $target jours';
  }

  @override
  String get myProgress => 'Ma progression';

  @override
  String get completedTag => 'Complété';

  @override
  String get newChallenge => 'Nouveau défi';

  @override
  String get challengeType => 'Type de défi';

  @override
  String get challengeTitleRequired => 'Titre du défi *';

  @override
  String get challengeTitleHint => 'Ex: Marathon de lecture';

  @override
  String get titleRequired => 'Le titre est requis';

  @override
  String get startDate => 'Date de début';

  @override
  String get startsOn => 'Commence le';

  @override
  String get startsToday => 'Aujourd\'hui';

  @override
  String get upcoming => 'À venir';

  @override
  String daysUntilStart(int days) {
    return 'Dans ${days}j';
  }

  @override
  String get challengeStartNotifTitle => 'Le défi commence aujourd\'hui !';

  @override
  String get deadline => 'Date limite';

  @override
  String get createChallengeBtn => 'Créer le défi';

  @override
  String get challengeCreated => 'Défi créé !';

  @override
  String get pagesType => 'Pages';

  @override
  String get bookType => 'Livre';

  @override
  String get dailyType => 'Quotidien';

  @override
  String get bookToRead => 'Livre à lire';

  @override
  String get goalLabel => 'Objectif';

  @override
  String get pagesCountRequired => 'Nombre de pages *';

  @override
  String get pagesCountHint => 'Ex: 200';

  @override
  String get pagesUnit => 'pages';

  @override
  String get required => 'Requis';

  @override
  String get invalidNumber => 'Nombre invalide';

  @override
  String get dailyGoal => 'Objectif quotidien';

  @override
  String get dailyMinutesRequired => 'Minutes de lecture par jour *';

  @override
  String get dailyMinutesHint => 'Ex: 30';

  @override
  String get minPerDay => 'min/jour';

  @override
  String get daysCountRequired => 'Nombre de jours *';

  @override
  String get daysCountHint => 'Ex: 7';

  @override
  String get daysUnit => 'jours';

  @override
  String get oneWeek => '1 sem.';

  @override
  String get twoWeeks => '2 sem.';

  @override
  String get oneMonth => '1 mois';

  @override
  String get expiresOn => 'Expire le';

  @override
  String get chooseBook => 'Choisir un livre';

  @override
  String get searchBookHint => 'Rechercher un livre...';

  @override
  String get noResult => 'Aucun résultat';

  @override
  String get selectBookPrompt => 'Veuillez sélectionner un livre';

  @override
  String readBookTitle(String title) {
    return 'Lire \"$title\"';
  }

  @override
  String get privateProfileLabel => 'Profil privé';

  @override
  String privateProfileMessage(String name) {
    return 'Ce profil est privé. Ajoutez $name en ami pour voir ses statistiques.';
  }

  @override
  String get books => 'Livres';

  @override
  String get viewFullProfile => 'Voir le profil complet';

  @override
  String get followLabel => 'Ajouter cet ami';

  @override
  String get pagesLabel => 'Pages';

  @override
  String get readingLabel => 'Lecture';

  @override
  String get flowLabel => 'Flow';

  @override
  String get recentActivity => 'Activité récente';

  @override
  String get noRecentActivity => 'Aucune activité récente';

  @override
  String get theirBadges => 'Ses badges';

  @override
  String get theirBooks => 'Ses lectures';

  @override
  String get finishedBooksSection => 'Terminés';

  @override
  String get noBooksYet => 'Aucun livre pour le moment';

  @override
  String get removeFriend => 'Retirer des amis';

  @override
  String get cancelRequest => 'Annuler la demande';

  @override
  String get addFriend => 'Ajouter en ami';

  @override
  String get removeFriendTitle => 'Retirer cet ami ?';

  @override
  String removeFriendMessage(String name) {
    return 'Voulez-vous retirer $name de vos amis ?';
  }

  @override
  String get requestSent => 'Demande envoyée';

  @override
  String get requestCancelled => 'Demande annulée';

  @override
  String get friendRemoved => 'Ami retiré';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String daysAgo(int days) {
    return 'Il y a $days jours';
  }

  @override
  String get myFriends => 'Mes amis';

  @override
  String get findFriends => 'Trouver des amis';

  @override
  String get retry => 'Réessayer';

  @override
  String get noFriendFound => 'Aucun ami trouvé';

  @override
  String get addFriendsToSeeActivityMessage =>
      'Ajoutez des amis pour voir leur activité !';

  @override
  String get friendRemovedSnack => 'Ami retiré';

  @override
  String cannotRemoveFriend(String error) {
    return 'Impossible de retirer cet ami: $error';
  }

  @override
  String get searchLabel => 'Rechercher';

  @override
  String get friends => 'Amis';

  @override
  String get groups => 'Groupes';

  @override
  String get searchByName => 'Rechercher par nom';

  @override
  String get groupName => 'Nom du groupe';

  @override
  String get inviteToRead => 'Invite tes amis à lire';

  @override
  String get shareWhatYouRead => 'Partage ce que tu lis en ce moment';

  @override
  String get typeMin2Chars => 'Tape au moins 2 caractères pour chercher';

  @override
  String get invitationSentShort => 'Invitation envoyée';

  @override
  String get cannotAddFriend => 'Impossible d\'ajouter cet ami';

  @override
  String get cannotCancelRequest => 'Impossible d\'annuler la demande';

  @override
  String relationAlreadyExists(String status) {
    return 'Relation déjà $status';
  }

  @override
  String get invalidUser => 'Utilisateur invalide';

  @override
  String get connectToAddFriend => 'Connecte-toi pour ajouter un ami';

  @override
  String get errorDuringSearch => 'Erreur lors de la recherche';

  @override
  String get firstSessionBravo =>
      'Bravo pour ta première\nsession de lecture !';

  @override
  String get friendsReadToo =>
      'Tes amis lisent aussi.\nAjoute-les pour voir leur activité !';

  @override
  String get findMyFriends => 'Trouver mes amis';

  @override
  String get searchingContacts => 'Recherche de tes amis...';

  @override
  String get noContactOnLexDay => 'Aucun contact n\'utilise encore LexDay';

  @override
  String friendsFoundOnLexDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$count ami$_temp0 trouvé$_temp1 sur LexDay';
  }

  @override
  String get inviteFriendsToJoin => 'Invite tes amis à rejoindre LexDay !';

  @override
  String get sent => 'Envoyé';

  @override
  String get contactsAccessDenied => 'Accès aux contacts refusé';

  @override
  String get cannotAccessContacts => 'Impossible d\'accéder aux contacts';

  @override
  String get authorizeContactsSettings =>
      'Pour trouver tes amis, autorise l\'accès aux contacts dans les réglages.';

  @override
  String get errorOccurredRetryLater =>
      'Une erreur est survenue. Réessaie plus tard.';

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get findContactsFriends => 'Trouver des amis';

  @override
  String get searchingYourContacts => 'Recherche dans tes contacts...';

  @override
  String get noContactFound => 'Aucun contact trouvé';

  @override
  String get contactsNotOnLexDay =>
      'Tes contacts ne semblent pas encore utiliser LexDay.';

  @override
  String get alreadyOnLexDay => 'Déjà sur LexDay';

  @override
  String get inviteToLexDay => 'Inviter sur LexDay';

  @override
  String get invited => 'Invité';

  @override
  String get invite => 'Inviter';

  @override
  String get authorizeContacts =>
      'Pour trouver tes amis, autorise l\'accès à tes contacts.';

  @override
  String get cannotAccessContactsRetry =>
      'Impossible d\'accéder à tes contacts. Réessaie plus tard.';

  @override
  String get badgeUnlockedByFriend => 'a débloqué un badge';

  @override
  String get timeAgoRecently => 'Récemment';

  @override
  String get onboardingAddBookTitle => 'Quel livre lis-tu en ce moment ?';

  @override
  String get onboardingAddBookSubtitle =>
      'Scanne sa couverture ou recherche-le par titre pour commencer';

  @override
  String get onboardingSearchHint => 'Titre ou auteur...';

  @override
  String get onboardingBooksAddedHeader => 'Livres ajoutés';

  @override
  String onboardingBooksAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$count livre$_temp0 ajouté$_temp1';
  }

  @override
  String get feedFindFriendsTitle => 'Lis avec tes amis !';

  @override
  String get feedFindFriendsSubtitle =>
      'Ajoute des amis pour découvrir leurs lectures\net partager tes sessions avec eux';

  @override
  String get feedEmptyTitle => 'Ton feed est vide';

  @override
  String get feedEmptySubtitle => 'Invite des amis pour le remplir !';

  @override
  String get feedOrSearchFriends => 'Ou cherche des amis sur LexDay';

  @override
  String get feedShareLink => 'Partager le lien';

  @override
  String get feedPeopleYouMayKnow => 'Tu pourrais connaître';

  @override
  String get feedRequestPending => 'En attente';

  @override
  String get feedReadersToDiscover => 'Lecteurs à découvrir';

  @override
  String get feedTrendingBooksTitle => 'Top livres du moment';

  @override
  String get feedListsCuratedBy => 'Sélections curatées par lexday';

  @override
  String get feedSeeAllArrow => 'Voir tout →';

  @override
  String get feedSeeAllListsArrow => 'Voir toutes\nles listes →';

  @override
  String get feedDiscoverCommunity => 'Découvre la communauté';

  @override
  String get feedActiveReadersTitle => 'En train de lire';

  @override
  String get feedLiveBadge => 'EN DIRECT';

  @override
  String feedSinceMinutes(int minutes) {
    return 'Depuis ${minutes}min';
  }

  @override
  String feedSinceHours(int hours) {
    return 'Depuis ${hours}h';
  }

  @override
  String feedPageOfTotal(int current, int total) {
    return 'Page $current / $total';
  }

  @override
  String get feedBookFinishedShout => 'LIVRE TERMINÉ';

  @override
  String get statsPeriodAllTime => 'Toujours';

  @override
  String get statsHeroWeekEyebrow => 'VOTRE SEMAINE';

  @override
  String get statsHeroMonthEyebrow => 'VOTRE MOIS';

  @override
  String get statsHeroYearEyebrow => 'VOTRE ANNÉE EN LECTURE';

  @override
  String get statsHeroAllTimeEyebrow => 'VOTRE BIBLIOTHÈQUE';

  @override
  String get statsHeroWeekSubtitle => 'pages, cette semaine';

  @override
  String get statsHeroMonthSubtitle => 'pages, ce mois';

  @override
  String get statsHeroYearSubtitle => 'pages, depuis janvier';

  @override
  String get statsHeroAllTimeSubtitle => 'pages, depuis votre première session';

  @override
  String get statsHeadlineDefault => 'Vos lectures, mois après mois';

  @override
  String statsHeadlinePeakMonth(String month) {
    return '$month reste votre mois le plus dense';
  }

  @override
  String get statsHeadlineLibrary => 'Ce qui compose votre bibliothèque';

  @override
  String statsHeadlineTopGenre(String genre) {
    return '$genre reste votre boussole';
  }

  @override
  String get statsNoDataYet => 'Pas encore de données';

  @override
  String get statsGenreOne => 'GENRE';

  @override
  String get statsGenreMany => 'GENRES';

  @override
  String get statsYourBadges => 'Tes badges';

  @override
  String get statsNoBadgeUnlocked => 'Aucun badge débloqué';

  @override
  String get statsPersonalRecords => 'Records personnels';

  @override
  String get statsRecordLongestSession => 'Plus longue session';

  @override
  String get statsRecordBestFlow => 'Meilleur flow';

  @override
  String get statsRecordPagesRead => 'Pages lues';

  @override
  String get statsRecordBooksFinished => 'Livres terminés';

  @override
  String get statsRecordSessions => 'Sessions';

  @override
  String get statsRecordReadingHours => 'Heures de lecture';

  @override
  String statsDaysShort(int days) {
    return '${days}j';
  }

  @override
  String get statsSlotMorning => 'Matin';

  @override
  String get statsSlotNoon => 'Midi';

  @override
  String get statsSlotEvening => 'Soir';

  @override
  String get statsSlotNight => 'Nuit';

  @override
  String get purchasePending =>
      'Achat annulé ou non confirmé pour l\'instant. Si tu as été débité, ton accès Premium s\'activera dès la confirmation du store — tu peux aussi toucher « Restaurer mes achats ».';

  @override
  String get purchaseFailed =>
      'L\'achat n\'a pas pu aboutir. Vérifie ta connexion et ton moyen de paiement, puis réessaie.';

  @override
  String get errorOccurred => 'Une erreur est survenue';

  @override
  String get shareInviteToLexDay =>
      'Rejoins-moi sur LexDay pour suivre nos lectures ensemble ! Télécharge l\'app : https://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String get friendRequests => 'Demandes d\'amis';

  @override
  String get cannotGetRequests => 'Impossible de récupérer les demandes';

  @override
  String get friendAdded => 'Ami ajouté';

  @override
  String get requestDeclined => 'Demande refusée';

  @override
  String get actionImpossible => 'Action impossible';

  @override
  String get noRequest => 'Aucune demande';

  @override
  String get museGreeting =>
      'Salut, je suis Muse, ta conseillère lecture. Qu\'as-tu envie de lire ?';

  @override
  String get museRecommendNovel => 'Recommande-moi un roman';

  @override
  String get museSimilarBook => 'Un livre similaire à mon dernier';

  @override
  String get museClassic => 'Un classique à découvrir';

  @override
  String get museGiftChip => '🎁 Un livre à offrir';

  @override
  String get museFollowLessKnown => 'Des pistes moins connues';

  @override
  String get museFollowShorter => 'Plus court, moins de 250 pages';

  @override
  String get museAlreadyRead => 'Déjà lu';

  @override
  String get museNotForMe => 'Pas pour moi';

  @override
  String get museFeedbackNoted => 'Noté, je ne te le reproposerai pas.';

  @override
  String get museFollowSameAuthor => 'Un autre livre du même auteur';

  @override
  String museStarterAfterReading(String title) {
    return 'Je lis « $title », que lire ensuite ?';
  }

  @override
  String museStarterLikeFinished(String title) {
    return 'Quelque chose dans l\'esprit de « $title »';
  }

  @override
  String get recoLimitedHint =>
      'Tes recommandations IA gratuites du mois sont épuisées : voici les dernières générées.';

  @override
  String get museGiftPrefill => 'Quel livre pourrais-je offrir à ';

  @override
  String get museAssistantLabel => 'Assistant littéraire';

  @override
  String get museHeroSubtitle => 'Un livre, une question, une envie…';

  @override
  String get museComposerHint => 'Que cherches-tu aujourd\'hui ?';

  @override
  String get museComposerSubhint => 'Titre, auteur, question…';

  @override
  String get museModeChat => 'Discuter';

  @override
  String get museModeSearch => 'Chercher un livre';

  @override
  String get museChipFavorite => 'Coup de cœur du moment';

  @override
  String get museFavoritePrompt => 'Quel est ton coup de cœur du moment ?';

  @override
  String get museSectionRecent => 'Récente';

  @override
  String get museSectionConversations => 'Conversations';

  @override
  String get museSeeAll => 'Tout voir';

  @override
  String get museContinueConversation => 'Continuer la conversation';

  @override
  String museSearchPrefix(String query) {
    return 'Je cherche un livre : $query';
  }

  @override
  String freeMessagesUsed(int max) {
    return 'Tu as utilisé tes $max messages gratuits ce mois-ci';
  }

  @override
  String get subscribeForUnlimited =>
      'Abonne-toi pour discuter sans limite avec Muse !';

  @override
  String get discoverSubscription => 'Découvrir l\'abonnement';

  @override
  String get askRecommendation => 'Demande une recommandation...';

  @override
  String cannotLoadBook(String error) {
    return 'Impossible de charger le livre : $error';
  }

  @override
  String get inBookstore => 'En librairie';

  @override
  String get findNearMe => 'Trouver près de moi';

  @override
  String get enableLocationSettings =>
      'Activez la localisation dans les réglages';

  @override
  String get locationAccessRequired => 'Accès à la localisation requis';

  @override
  String get addToList => 'Ajouter à une liste';

  @override
  String get addToThisList => 'Ajouter à la liste';

  @override
  String get addToMyLibrary => 'Ajouter à ma bibliothèque';

  @override
  String get seeAllAuthorBooks => 'Voir tous ses livres';

  @override
  String get noPersonalList => 'Aucune liste personnelle.';

  @override
  String get createNewList => 'Créer une nouvelle liste';

  @override
  String addedToList(String title) {
    return 'Ajouté à \"$title\"';
  }

  @override
  String get deleteConversation => 'Supprimer la conversation';

  @override
  String get deleteConversationConfirm =>
      'Es-tu sûr de vouloir supprimer cette conversation ?';

  @override
  String get unlimitedChatbot =>
      'Utilisation illimitée du chatbot, abonnez-vous';

  @override
  String messagesUsedCount(int used, int max) {
    return '$used/$max messages utilisés ce mois-ci';
  }

  @override
  String get noConversation => 'Aucune conversation';

  @override
  String get startConversationMuse =>
      'Démarre une conversation avec Muse pour obtenir des recommandations de livres personnalisées.';

  @override
  String get newConversation => 'Nouvelle conversation';

  @override
  String get readingLists => 'Listes de lecture';

  @override
  String nBooks(int count) {
    return '$count livres';
  }

  @override
  String nReaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$count lecteur$_temp0';
  }

  @override
  String nRead(int read, int total) {
    return '$read/$total lus';
  }

  @override
  String get deleteListTitle => 'Supprimer cette liste ?';

  @override
  String deleteListMessage(String title) {
    return 'La liste \"$title\" sera définitivement supprimée.';
  }

  @override
  String get editButton => 'Modifier';

  @override
  String get addBookToList => 'Ajouter un livre';

  @override
  String get noBooksInList => 'Aucun livre dans cette liste';

  @override
  String get addBooksFromLibrary =>
      'Ajoute des livres depuis ta bibliothèque ou en recherchant un titre.';

  @override
  String get removeBookTitle => 'Retirer ce livre ?';

  @override
  String removeBookMessage(String title) {
    return 'Retirer \"$title\" de cette liste ?';
  }

  @override
  String get removeFromLibraryTitle => 'Supprimer de ma bibliothèque ?';

  @override
  String removeFromLibraryMessage(String title) {
    return 'Supprimer \"$title\" définitivement de ta bibliothèque ?';
  }

  @override
  String get removeFromLibraryAction => 'Supprimer';

  @override
  String get bookRemovedFromLibrary => 'Livre supprimé de ta bibliothèque';

  @override
  String get myListsSection => 'Mes listes';

  @override
  String get savedLists => 'Listes sauvegardées';

  @override
  String get noList => 'Aucune liste';

  @override
  String get createListCta =>
      'Crée ta propre liste de lecture ou découvre nos sélections curatées.';

  @override
  String get createList => 'Créer une liste';

  @override
  String listLimitMessage(int max) {
    return 'Tu as atteint la limite de $max listes de lecture. Passe à Premium pour en créer autant que tu veux !';
  }

  @override
  String get ok => 'OK';

  @override
  String get goPremium => 'Passer Premium';

  @override
  String get editList => 'Modifier la liste';

  @override
  String get newList => 'Nouvelle liste';

  @override
  String get listName => 'Nom de la liste';

  @override
  String get listNameHint => 'Ex : Livres à lire cet été';

  @override
  String get iconLabel => 'Icône';

  @override
  String get colorLabel => 'Couleur';

  @override
  String get createListBtn => 'Créer la liste';

  @override
  String get defaultListName => 'Ma liste';

  @override
  String get publicList => 'Liste publique';

  @override
  String get privateList => 'Liste privée';

  @override
  String get publicListDescription => 'Visible par tes amis sur ton profil';

  @override
  String get privateListDescription => 'Visible uniquement par toi';

  @override
  String get listShareMakePublicTitle => 'Rendre la liste publique ?';

  @override
  String listShareMakePublicMessage(String title) {
    return 'Pour partager « $title », la liste doit être publique. Toute personne avec le lien pourra la voir.';
  }

  @override
  String get makePublicButton => 'Rendre publique';

  @override
  String get listShareLinkOption => 'Partager le lien';

  @override
  String get listShareLinkSubtitle => 'Page web consultable sans l\'app';

  @override
  String get listShareImageOption => 'Partager en image';

  @override
  String get listShareImageSubtitle => 'Une carte pour Instagram ou TikTok';

  @override
  String listShareText(String title, String url) {
    return '📚 Ma liste « $title » sur LexDay :\n$url';
  }

  @override
  String listByOwner(String name) {
    return 'Liste de $name';
  }

  @override
  String get addBooksTitle => 'Ajouter des livres';

  @override
  String get myLibraryTab => 'Ma bibliothèque';

  @override
  String get searchTab => 'Rechercher';

  @override
  String get emptyLibrary => 'Bibliothèque vide';

  @override
  String get useSearchTab =>
      'Utilise l\'onglet Rechercher pour trouver et ajouter des livres.';

  @override
  String get filterLibrary => 'Filtrer ma bibliothèque...';

  @override
  String get searchTitleAuthor => 'Rechercher un titre ou un auteur...';

  @override
  String get tryMoreSpecific => 'Essaie avec un titre plus précis';

  @override
  String get searchByTitleAuthor => 'Recherche un livre par titre ou auteur';

  @override
  String get themePickerTitle => 'Thème de couleurs';

  @override
  String get themePickerSubtitle =>
      'Personnalise les couleurs de l\'app. Sage est le thème par défaut, les autres sont disponibles avec Premium.';

  @override
  String get themePickerSettingsLabel => 'Thème de couleurs';

  @override
  String get noReadingSession => 'Aucune session de lecture';

  @override
  String get startSessionPrompt => 'Lancez une session pour commencer !';

  @override
  String get unknownBook => 'Livre inconnu';

  @override
  String get inProgressTag => 'En cours';

  @override
  String nPagesRead(int count) {
    return '$count pages';
  }

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String get thisMonth => 'Ce mois';

  @override
  String get sessionTag => 'SESSION';

  @override
  String get makeVisible => 'Rendre visible';

  @override
  String get hideSessionBtn => 'Masquer la session';

  @override
  String get sessionHiddenInfo => 'Session masquée des classements et du feed';

  @override
  String get bookProgression => 'Progression du livre';

  @override
  String get durationLabel => 'durée';

  @override
  String get pagesReadLabel => 'pages lues';

  @override
  String get paceLabel => 'rythme';

  @override
  String get sessionProgression => 'Progression de la session';

  @override
  String plusPages(int count) {
    return '+$count pages';
  }

  @override
  String get startLabel => 'Début';

  @override
  String get endLabel => 'Fin';

  @override
  String get timeline => 'Chronologie';

  @override
  String get sessionStart => 'début de session';

  @override
  String ofReadingDuration(String duration) {
    return '$duration de lecture';
  }

  @override
  String get sessionEnd => 'fin de session';

  @override
  String get unlockInsights => '✨ Débloquer tes insights';

  @override
  String get deleteSessionTitle => 'Supprimer la session';

  @override
  String get deleteSessionMessage =>
      'Voulez-vous vraiment supprimer cette session de lecture ? Cette action est irréversible.';

  @override
  String get sessionVisible => 'Session visible dans les classements';

  @override
  String get errorModifying => 'Erreur lors de la modification';

  @override
  String get sessionTooLongBanner =>
      'Cette session dépasse 6h : elle ne compte pas dans ton flow ni tes badges, mais reste enregistrée sur ce livre. Pense à clôturer tes sessions plus tôt la prochaine fois.';

  @override
  String get sessionTooFastBanner =>
      'Le rythme de cette session semble trop rapide pour compter dans tes stats. Elle reste enregistrée sur ce livre.';

  @override
  String get surpriseSessionBanner => 'Session parfaite — petit bonus du jour';

  @override
  String get errorDeleting => 'Erreur lors de la suppression';

  @override
  String get endSessionError =>
      'Impossible de terminer la session pour le moment. Réessaie dans un instant.';

  @override
  String get loadingError => 'Erreur de chargement';

  @override
  String get pagesReadByMonth => 'Pages lues par mois';

  @override
  String get genreDistribution => 'Répartition des genres';

  @override
  String get whenDoYouRead => 'Quand lis-tu';

  @override
  String get favoriteSchedules => 'Tes horaires favoris de la semaine';

  @override
  String get yourGoals => 'Tes objectifs';

  @override
  String get noGoalDefined => 'Aucun objectif défini';

  @override
  String get defineGoals => 'Définir tes objectifs';

  @override
  String get notifications => 'Notifications';

  @override
  String get readingReminders => 'Rappels de lecture';

  @override
  String get remindersDescription =>
      'Reste motivé avec des rappels quotidiens pour maintenir ton flow de lecture.';

  @override
  String get enableNotifications => 'Activer les notifications';

  @override
  String get receiveDailyReminders => 'Reçois des rappels quotidiens';

  @override
  String get reminderDays => 'Jours de rappel';

  @override
  String get whichDays => 'Quels jours veux-tu être notifié ?';

  @override
  String get reminderTime => 'Heure du rappel';

  @override
  String get whenReminder => 'Quand veux-tu recevoir le rappel ?';

  @override
  String get aboutNotifications => 'À propos des notifications';

  @override
  String get notificationInfo =>
      'Tu recevras une notification les jours sélectionnés pour te rappeler de lire et maintenir ton flow.';

  @override
  String get notificationCenter => 'Centre de notifications';

  @override
  String get notificationCenterDescription =>
      'Gère tes préférences de notifications.';

  @override
  String get friendRequestNotifications => 'Demandes d\'ami';

  @override
  String get friendRequestNotificationsDesc =>
      'Être notifié des nouvelles demandes d\'ami';

  @override
  String get emailSection => 'Emails';

  @override
  String get emailSectionDescription =>
      'Choisis les notifications que tu veux recevoir par email.';

  @override
  String get friendRequestEmail => 'Demandes d\'ami par email';

  @override
  String get friendRequestEmailDesc =>
      'Recevoir un email quand quelqu\'un t\'envoie une demande d\'ami';

  @override
  String get commentEmail => 'Commentaires par email';

  @override
  String get commentEmailDesc =>
      'Recevoir un email quand quelqu\'un commente une de tes lectures';

  @override
  String get pushSection => 'Notifications push';

  @override
  String get pushSectionDescription => 'Notifications sur ton appareil.';

  @override
  String get settingsSaved => 'Préférences enregistrées';

  @override
  String get myGoals => 'Mes objectifs';

  @override
  String get goalsDescription =>
      'Personnalise tes objectifs pour rester motivé et suivre ta progression.';

  @override
  String get goalsSaved => 'Objectifs enregistrés !';

  @override
  String get freeGoal => 'Objectif libre';

  @override
  String get selectedGoals => '💡 Objectifs sélectionnés';

  @override
  String get goalPrefix => 'Objectif :';

  @override
  String get saveMyGoals => 'Enregistrer mes objectifs';

  @override
  String get goalsModifiable =>
      'Tu pourras modifier tes objectifs à tout moment';

  @override
  String get upgradeToLabel => 'Passez à';

  @override
  String get lexdayPremium => 'LexDay Premium';

  @override
  String get unlockPotential => 'Débloquez tout le potentiel de votre lecture';

  @override
  String get whatPremiumUnlocks => 'Ce que Premium débloque';

  @override
  String get seeLess => 'Voir moins';

  @override
  String moreFeatures(int count) {
    return '+$count fonctionnalités';
  }

  @override
  String get choosePlan => 'Choisir un plan';

  @override
  String get cannotLoadOffers => 'Impossible de charger les offres';

  @override
  String get startFreeTrial => 'Commencer l\'essai gratuit';

  @override
  String get subscribe => 'S\'abonner';

  @override
  String get freeTrialInfo =>
      'Essai gratuit de 7 jours. Aucun paiement immédiat.\nAnnulable à tout moment.';

  @override
  String get monthlyBillingInfo =>
      'Facturé chaque mois. Annulable à tout moment.';

  @override
  String get restorePurchases => 'Restaurer mes achats';

  @override
  String get termsOfUse => 'Conditions d\'utilisation';

  @override
  String get welcomePremium => 'Bienvenue dans LexDay Premium !';

  @override
  String get subscriptionRestored => 'Abonnement restauré !';

  @override
  String get noSubscriptionFound => 'Aucun abonnement trouvé';

  @override
  String get featureHeader => 'FONCTIONNALITÉ';

  @override
  String get freeHeader => 'GRATUIT';

  @override
  String get premiumHeader => 'PREMIUM';

  @override
  String get alreadyFree => 'DÉJÀ INCLUS GRATUITEMENT';

  @override
  String get annual => 'Annuel';

  @override
  String get monthly => 'Mensuel';

  @override
  String get yourReadingFlow => 'Ton flow de lecture';

  @override
  String consecutiveDaysActive(int days) {
    return '$days jours consécutifs, actif';
  }

  @override
  String get daysLabel => 'jours';

  @override
  String get currentFlow => 'Flow actuel';

  @override
  String get totalDays => 'jours au total';

  @override
  String get recordDays => 'jours au record';

  @override
  String get flowFreeze => 'Flow Freeze';

  @override
  String get autoFreezeActive => 'Auto-freeze actif';

  @override
  String get protect => 'Protéger';

  @override
  String get unlimited => 'Illimité';

  @override
  String freezesAvailable(int count) {
    return '$count/2 dispo';
  }

  @override
  String get exhausted => 'Épuisé';

  @override
  String get premiumAutoFreezes =>
      'Passe Premium pour des auto-freezes illimités et le freeze manuel.';

  @override
  String get useFreezeTitle => 'Utiliser le freeze ?';

  @override
  String get useFreezeMessage =>
      'Cela protégera ton flow pour hier en utilisant un freeze manuel.';

  @override
  String get flowHistory => 'Historique du flow';

  @override
  String get flowHistoryDescription =>
      'Navigue dans tout ton historique de lecture mois par mois';

  @override
  String get unlockWithPremium => 'Débloquer avec Premium';

  @override
  String beatPercentile(int percentile) {
    return 'Tu as battu $percentile % des lecteurs réguliers.';
  }

  @override
  String get bravoExcl => 'Bravo! ';

  @override
  String get keepReadingTomorrow =>
      'Continue ta lecture demain pour maintenir ton flow!';

  @override
  String get iAcceptThe => 'J\'accepte les ';

  @override
  String get termsOfUseLink => 'Conditions Générales d\'Utilisation';

  @override
  String get ofLexDay => ' de LexDay';

  @override
  String readingNow(String label) {
    return 'En train de lire · $label';
  }

  @override
  String get amazon => 'Amazon';

  @override
  String get libraryTitle => 'Bibliothèque';

  @override
  String get librarySubtitle => 'ta collection';

  @override
  String get filterAll => 'Tous';

  @override
  String get filterReading => 'En cours';

  @override
  String get filterRead => 'Lu';

  @override
  String get filterMyLists => 'Mes listes';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get currentlyReading => 'En cours';

  @override
  String get readBooks => 'Lu';

  @override
  String get noCurrentlyReading => 'Aucun livre en cours';

  @override
  String get noReadBooks => 'Aucun livre lu';

  @override
  String get allReadingBooks => 'Livres en cours';

  @override
  String get allFinishedBooks => 'Livres lus';

  @override
  String get newSessionSubtitle => 'NOUVELLE SESSION';

  @override
  String get startSessionTitle => 'Démarrer';

  @override
  String get startFromBeginning => 'Commencer au début';

  @override
  String addBookManuallyCta(String query) {
    return 'Ajouter « $query » manuellement';
  }

  @override
  String get titleAuthorRequired => 'Titre et auteur requis';

  @override
  String get cameraPermissionDenied => 'Accès à la caméra refusé';

  @override
  String get cameraPermissionHint =>
      'Autorise la caméra dans les réglages pour scanner, ou cherche le livre par son titre.';

  @override
  String get searchByTitleButton => 'Rechercher par titre';

  @override
  String get scanBookCta => 'Scanner un livre';

  @override
  String get endActiveSessionCta => 'Terminer la session en cours';

  @override
  String get referralSection => 'Parrainage';

  @override
  String get referralInvite => 'Inviter un ami · 14 jours offerts';

  @override
  String get whatPageAreYouAt => 'À QUELLE PAGE ES-TU ?';

  @override
  String get scanPageBtn => 'Scanner la page';

  @override
  String get galleryPageBtn => 'Galerie';

  @override
  String get launchSessionBtn => 'Lancer la session';

  @override
  String continueFromPage(int page) {
    return 'Continuer depuis la page $page';
  }

  @override
  String lastSessionPage(int page) {
    return 'Dernière session — page $page';
  }

  @override
  String pagesProgress(int current, int total) {
    return '$current / $total pages';
  }

  @override
  String get noPreviousSession => 'Première session';

  @override
  String sharedByUser(String name) {
    return 'Partagé par $name';
  }

  @override
  String get sessionAnnotations => 'Annotations de la session';

  @override
  String get annotateButton => 'Annoter';

  @override
  String get comments => 'Commentaires';

  @override
  String get writeComment => 'Écrire un commentaire...';

  @override
  String get commentBeingValidated => 'Commentaire en cours de validation...';

  @override
  String get commentPending => 'En attente';

  @override
  String get noCommentsYet => 'Aucun commentaire pour le moment';

  @override
  String get beFirstToComment => 'Sois le premier à commenter !';

  @override
  String get replyAction => 'Répondre';

  @override
  String replyingTo(String name) {
    return 'Réponse à $name';
  }

  @override
  String get send => 'Envoyer';

  @override
  String get reactionPremiumOnly => 'Réaction réservée aux membres Premium';

  @override
  String get nearbyBookstores => 'Librairies proches';

  @override
  String get noBookstoresFound => 'Aucune librairie trouvée à proximité';

  @override
  String get bookstoresLoadError =>
      'Impossible de charger les librairies. Vérifiez votre connexion et réessayez.';

  @override
  String get openNow => 'Ouvert';

  @override
  String get closed => 'Fermé';

  @override
  String get navigate => 'Itinéraire';

  @override
  String get searchingBookstores => 'Recherche de librairies...';

  @override
  String get loadMoreBookstores => 'Voir plus de librairies';

  @override
  String get offlineBanner =>
      'Hors ligne — les sessions seront synchronisées automatiquement';

  @override
  String get updateAvailableBanner =>
      'Une nouvelle version de LexDay est disponible';

  @override
  String get updateAvailableAction => 'Mettre à jour';

  @override
  String get sessionSavedOffline =>
      'Session enregistrée hors ligne. Elle sera synchronisée à la reconnexion.';

  @override
  String offlineSyncSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions synchronisées',
      one: '1 session synchronisée',
    );
    return '$_temp0';
  }

  @override
  String get markAllRead => 'Tout lire';

  @override
  String get newNotifications => 'Nouvelles';

  @override
  String get recentNotifications => 'Récentes';

  @override
  String get noNotifications => 'Aucune notification';

  @override
  String get noNotificationsDesc =>
      'Tu seras notifié des likes, commentaires et demandes d\'amis';

  @override
  String get notifTypeFriends => 'Amis';

  @override
  String get notifTypeLike => 'Like';

  @override
  String get notifTypeComment => 'Commentaire';

  @override
  String get notifTypeClub => 'Club';

  @override
  String get accept => 'Accepter';

  @override
  String get ignore => 'Ignorer';

  @override
  String sentYouFriendRequest(String name) {
    return '$name vous a envoyé une demande d\'ami';
  }

  @override
  String sentGroupJoinRequest(String name, String groupName) {
    return '$name souhaite rejoindre $groupName';
  }

  @override
  String likedYourReading(String name, String bookTitle) {
    return '$name a aimé votre lecture de $bookTitle';
  }

  @override
  String commentedYourReading(String name, String bookTitle) {
    return '$name a commenté votre lecture de $bookTitle';
  }

  @override
  String repliedYourComment(String name, String bookTitle) {
    return '$name a répondu à votre commentaire sur $bookTitle';
  }

  @override
  String get prizeSelections => 'Sélections LexDay';

  @override
  String get prizeSelectionsSubtitle => 'Prix littéraires officiels';

  @override
  String get officialLexDay => 'Officielle LexDay';

  @override
  String get bookSummary => 'Résumé du livre';

  @override
  String get noDescriptionAvailable => 'Aucun résumé disponible pour ce livre.';

  @override
  String get buyOnAmazon => 'Acheter sur Amazon';

  @override
  String get amazonAffiliateDisclosure =>
      'En tant que Partenaire Amazon, je réalise un bénéfice sur les achats remplissant les conditions requises.';

  @override
  String get requestToJoin => 'Demander à rejoindre';

  @override
  String get joinRequestSent => 'Demande envoyée !';

  @override
  String get joinRequestPending => 'Demande en attente…';

  @override
  String get joinRequestCancelled => 'Demande annulée';

  @override
  String joinRequestAccepted(String name) {
    return '$name a été accepté(e) dans le club';
  }

  @override
  String joinRequestRejected(String name) {
    return 'Demande de $name refusée';
  }

  @override
  String pendingJoinRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes en attente',
      one: '1 demande en attente',
    );
    return '$_temp0';
  }

  @override
  String get reject => 'Refuser';

  @override
  String get readingForLabel => 'JE LIS POUR';

  @override
  String get readingForJustMe => 'Moi';

  @override
  String get readingForDaughter => 'Ma fille';

  @override
  String get readingForSon => 'Mon fils';

  @override
  String get readingForFriend => 'Un(e) ami(e)';

  @override
  String get readingForGrandmother => 'Ma grand-mère';

  @override
  String get readingForGrandfather => 'Mon grand-père';

  @override
  String get readingForPartner => 'Mon/Ma partenaire';

  @override
  String get readingForFather => 'Mon père';

  @override
  String get readingForMother => 'Ma mère';

  @override
  String get readingForOther => 'Autre';

  @override
  String get readingForAddPrompt => 'Lu pour quelqu\'un ?';

  @override
  String readingForDisplay(String person) {
    return 'Lu pour $person';
  }

  @override
  String readWithDisplay(String person) {
    return 'Lu avec $person';
  }

  @override
  String get readingForStatsTitle => 'Lectures partagées';

  @override
  String get readingForStatsSubtitle => 'Temps passé à lire pour vos proches';

  @override
  String readingForNoStats(String person) {
    return 'Vous n\'\'avez pas encore de session de lecture pour $person';
  }

  @override
  String readingForSessions(int count) {
    return '$count sessions';
  }

  @override
  String readingForMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String readingForPages(int pages) {
    return '$pages pages';
  }

  @override
  String get refreshCovers => 'Actualiser les couvertures';

  @override
  String get refreshingCovers => 'Actualisation en cours…';

  @override
  String coversRefreshed(int count) {
    return '$count couverture(s) mise(s) à jour';
  }

  @override
  String get coversUpToDate => 'Toutes les couvertures sont déjà à jour';

  @override
  String get friendsLabel => 'Amis';

  @override
  String get kindleLoginTitle => 'Connexion Kindle';

  @override
  String get kindleTrustBanner =>
      'Connexion directe à Amazon. Tes identifiants ne transitent jamais par LexDay.';

  @override
  String kindleBooksFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'livres trouvés',
      one: 'livre trouvé',
    );
    return '$_temp0';
  }

  @override
  String get kindleStepLibrary => 'Livres';

  @override
  String get kindleStepInsights => 'Stats';

  @override
  String get kindleStepImport => 'Import';

  @override
  String get kindlePhaseLoginTitle => 'Connecte-toi à Amazon';

  @override
  String get kindlePhaseLoginSubtitle =>
      'Tes identifiants restent sur Amazon,\nnous n\'y avons jamais accès.';

  @override
  String get kindlePhaseConnectingTitle => 'Connexion réussie !';

  @override
  String get kindlePhaseConnectingSubtitle =>
      'Redirection vers ta bibliothèque…';

  @override
  String get kindlePhaseLibraryTitle => 'Récupération de tes livres…';

  @override
  String get kindlePhaseLibrarySubtitle =>
      'On parcourt ta bibliothèque Kindle.';

  @override
  String get kindlePhaseInsightsTitle => 'Analyse de tes habitudes…';

  @override
  String get kindlePhaseInsightsSubtitle =>
      'On récupère tes statistiques de lecture.';

  @override
  String get kindlePhaseImportingTitle => 'Import en cours…';

  @override
  String get kindlePhaseImportingSubtitle =>
      'Tes livres arrivent dans ta bibliothèque LexDay.';

  @override
  String get kindlePhaseDoneTitle => 'C\'est tout bon !';

  @override
  String get kindlePhaseDoneSubtitle =>
      'Ta bibliothèque Kindle est synchronisée.';

  @override
  String get kindleOnboardingTitle => 'Connecte ton Kindle';

  @override
  String get kindleOnboardingSubtitle =>
      'Importe automatiquement ta bibliothèque Kindle.\nTes identifiants restent sur Amazon,\nnous n\'y avons jamais accès.';

  @override
  String get kindleOnboardingButton => 'Connecter mon Kindle';

  @override
  String get kindleOnboardingSkip => 'Passer cette étape';

  @override
  String get kindlePhaseErrorTitle => 'La synchronisation a pris trop de temps';

  @override
  String get kindlePhaseErrorSubtitle =>
      'Amazon n\'a pas répondu à temps.\nTu peux réessayer, ça prend généralement quelques secondes.';

  @override
  String get kindleRetryButton => 'Réessayer';

  @override
  String get kindleReviewTitle => 'Choisis tes livres';

  @override
  String get kindleReviewSubtitle =>
      'Décoche ceux que tu ne veux pas voir dans ta bibliothèque LexDay.';

  @override
  String get kindleReviewSelectAll => 'Tout sélectionner';

  @override
  String get kindleReviewDeselectAll => 'Tout désélectionner';

  @override
  String kindleReviewSelectedCount(int selected, int total) {
    return '$selected/$total sélectionnés';
  }

  @override
  String kindleReviewImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importer $count livres',
      one: 'Importer 1 livre',
      zero: 'Aucun livre à importer',
    );
    return '$_temp0';
  }

  @override
  String get kindleReviewStatusReading => 'En cours';

  @override
  String get kindleReviewStatusFinished => 'Terminé';

  @override
  String get kindleReviewStatusToRead => 'À lire';

  @override
  String get premiumFeature => 'Fonctionnalité Premium';

  @override
  String get unlockFeatureWith => 'Débloquer avec Premium';

  @override
  String get premiumUpsellCta => 'Découvrir Premium';

  @override
  String get billingIssueTitle => 'Problème de paiement';

  @override
  String get billingIssueSubtitle =>
      'Vérifie ton moyen de paiement pour continuer';

  @override
  String savingsPercent(int percent) {
    return 'Économisez $percent%';
  }

  @override
  String get trialBadge => '7 jours gratuits';

  @override
  String get perMonth => '/mois';

  @override
  String thenPerYear(String price) {
    return 'puis $price/an';
  }

  @override
  String get noCommitment => 'Sans engagement';

  @override
  String get recommended => '✦ Recommandé';

  @override
  String get freeIncludedSessions => 'Sessions illimitées';

  @override
  String get freeIncludedLibrary => 'Bibliothèque illimitée';

  @override
  String get freeIncludedStats => 'Statistiques & suivi de lecture complets';

  @override
  String get freeIncludedFeed => 'Feed social';

  @override
  String get freeIncludedGoals => 'Objectifs & badges de base';

  @override
  String get freeIncludedWrapped => 'Wrapped mensuel & annuel';

  @override
  String get freeIncludedWidget => 'Widget iOS';

  @override
  String get fabTooltip => 'Démarrer une lecture';

  @override
  String get shareMySession => 'Partager ma session';

  @override
  String get saveImage => 'Enregistrer l\'image';

  @override
  String get imageSaved => 'Image enregistrée';

  @override
  String get staleSessionModalTitle => 'Session en cours';

  @override
  String get staleSessionModalBody =>
      'Tu as une session de lecture active. Tu as fini de lire ?';

  @override
  String get staleSessionFinishButton => 'Terminer';

  @override
  String get staleSessionContinueButton => 'Continuer';

  @override
  String get staleSessionNotifTitle => 'Session de lecture en cours';

  @override
  String get staleSessionNotifBody =>
      'Tu as laissé une session de lecture ouverte. Tu as fini ?';

  @override
  String wrappedBannerTitle(String month) {
    return 'Ton Wrapped $month est là !';
  }

  @override
  String get wrappedBannerSubtitle => 'Plonge dans ton mois en chiffres';

  @override
  String get wrappedBannerDismiss => 'Fermer';

  @override
  String get groupLibrary => 'Bibliothèque';

  @override
  String get groupLibrarySubtitle => 'Listes de lecture du club';

  @override
  String get groupLibraryEmpty => 'Aucune liste pour l\'instant';

  @override
  String get groupLibraryEmptyHint =>
      'Crée une première liste pour partager tes lectures avec le club.';

  @override
  String get groupLibraryViewAll => 'Voir tout';

  @override
  String get groupLibraryNewList => 'Nouvelle liste';

  @override
  String get groupLibraryListTitle => 'Nom de la liste';

  @override
  String get groupLibraryListTitlePlaceholder => 'Ex. Lectures de l\'été';

  @override
  String get groupLibraryListDescription => 'Description (optionnel)';

  @override
  String get groupLibraryListDescriptionPlaceholder =>
      'À quoi sert cette liste ?';

  @override
  String get groupLibraryCreateList => 'Créer la liste';

  @override
  String get groupLibraryDeleteList => 'Supprimer la liste';

  @override
  String groupLibraryDeleteListConfirm(String title) {
    return 'Supprimer « $title » ? Les livres référencés seront retirés de la liste.';
  }

  @override
  String groupLibraryBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
      zero: 'Aucun livre',
    );
    return '$_temp0';
  }

  @override
  String get groupLibraryAddBook => 'Ajouter un livre';

  @override
  String get groupLibraryAddBookFromLibrary => 'Depuis ma bibliothèque';

  @override
  String get groupLibraryAddBookFromSearch => 'Rechercher un livre';

  @override
  String get groupLibraryRemoveBook => 'Retirer de la liste';

  @override
  String get groupLibraryListEmpty => 'Aucun livre dans cette liste';

  @override
  String get groupLibraryListEmptyHint =>
      'Tape sur « + » pour ajouter un livre.';

  @override
  String groupLibraryAddedBy(String name) {
    return 'Ajouté par $name';
  }

  @override
  String groupLibraryCreatedBy(String name) {
    return 'Créée par $name';
  }

  @override
  String get reportSheetTitle => 'Signaler';

  @override
  String get reportSheetSubtitle =>
      'Dis-nous ce qui ne va pas. Les signalements sont confidentiels et examinés par notre équipe.';

  @override
  String get reportDetailsLabel => 'Détails supplémentaires (optionnel)';

  @override
  String get reportDetailsHint =>
      'Ajoute du contexte pour nous aider à modérer plus vite…';

  @override
  String get reportSubmitButton => 'Envoyer le signalement';

  @override
  String get reportSubmittedMessage =>
      'Signalement envoyé. Merci de protéger la communauté.';

  @override
  String get reportAlreadySubmittedMessage => 'Tu as déjà signalé ce contenu.';

  @override
  String get reportNotAuthenticatedMessage =>
      'Tu dois être connecté pour signaler.';

  @override
  String get reportErrorMessage =>
      'Impossible d\'envoyer le signalement. Réessaie.';

  @override
  String get reportReasonSpam => 'Spam ou trompeur';

  @override
  String get reportReasonHarassment => 'Harcèlement ou intimidation';

  @override
  String get reportReasonHateSpeech => 'Discours haineux';

  @override
  String get reportReasonSexualContent => 'Contenu sexuel ou explicite';

  @override
  String get reportReasonViolence => 'Violence ou comportement dangereux';

  @override
  String get reportReasonSelfHarm => 'Automutilation ou suicide';

  @override
  String get reportReasonMisinformation => 'Fausse information';

  @override
  String get reportReasonImpersonation => 'Usurpation d\'identité';

  @override
  String get reportReasonIllegal => 'Activité illégale';

  @override
  String get reportReasonOther => 'Autre raison';

  @override
  String get reportUserAction => 'Signaler cet utilisateur';

  @override
  String get reportCommentAction => 'Signaler le commentaire';

  @override
  String get reportActivityAction => 'Signaler cette publication';

  @override
  String get blockUserAction => 'Bloquer l\'utilisateur';

  @override
  String get unblockUserAction => 'Débloquer';

  @override
  String blockUserConfirmTitle(String name) {
    return 'Bloquer $name ?';
  }

  @override
  String get blockUserConfirmMessage =>
      'Cette personne ne pourra plus te trouver ou interagir avec toi, et tu ne verras plus son contenu. Si vous étiez amis, le lien d\'amitié sera supprimé.';

  @override
  String get blockUserConfirmCta => 'Bloquer';

  @override
  String get userBlockedMessage => 'Utilisateur bloqué.';

  @override
  String get userUnblockedMessage => 'Utilisateur débloqué.';

  @override
  String get blockUserErrorMessage =>
      'Impossible de bloquer cet utilisateur. Réessaie.';

  @override
  String get blockedUsersTitle => 'Utilisateurs bloqués';

  @override
  String get blockedUsersEmpty => 'Tu n\'as bloqué personne.';

  @override
  String get manualSearchTitle => 'Rechercher un livre';

  @override
  String get manualSearchHint => 'Titre, auteur ou ISBN';

  @override
  String get manualSearchClear => 'Effacer';

  @override
  String get manualSearchRetry => 'Réessayer';

  @override
  String get manualSearchEmptyTitle => 'Trouve ton livre en quelques lettres';

  @override
  String get manualSearchEmptyHint =>
      'Tape un titre, un auteur ou un ISBN. Les suggestions apparaissent au fur et à mesure.';

  @override
  String get manualSearchTipTitle => 'Ex : « Harry Potter sorcier »';

  @override
  String get manualSearchTipAuthor => 'Ex : « Harari Sapiens »';

  @override
  String get manualSearchTipIsbn =>
      'Tu peux aussi coller un ISBN (10 ou 13 chiffres)';

  @override
  String get manualSearchTrendingTitle => 'Tendances en ce moment';

  @override
  String get manualSearchNoResults => 'Aucun livre trouvé';

  @override
  String get manualSearchNoResultsHint =>
      'Essaie une autre orthographe, ajoute le nom de l\'auteur, ou retire des mots.';

  @override
  String get totalPagesUnknownLabel => 'Nombre de pages total';

  @override
  String get totalPagesUnknownHint =>
      'On ne l\'a pas pour ce livre — renseigne-le pour suivre ta progression.';

  @override
  String get totalPagesPlaceholder => 'ex. 320';

  @override
  String get totalPagesSaveBtn => 'Enregistrer';

  @override
  String get totalPagesSaved => 'Nombre de pages enregistré ✓';

  @override
  String get totalPagesSaveError => 'Impossible d\'enregistrer. Réessaie.';

  @override
  String get totalPagesInvalid => 'Entre un nombre valide (> 0).';

  @override
  String get statsPageTitle => 'Statistiques';

  @override
  String get statsPageHeading => 'Statistiques de lecture';

  @override
  String get statsPageComingSoon => 'Fonctionnalité à venir';

  @override
  String get allBadgesPageTitle => 'Mes badges';

  @override
  String get badgesFilterAll => 'Tous';

  @override
  String get badgeUnlockWhy => 'Pourquoi ce badge';

  @override
  String get peopleYouMayKnowPageTitle => 'À découvrir';

  @override
  String get addBookPageTitle => 'Ajouter un livre';

  @override
  String get addBookSearchHeading => 'Recherche Google Books';

  @override
  String get addBookSearchHint => 'Titre, auteur ou ISBN';

  @override
  String get addBookSaveBtn => 'Enregistrer';

  @override
  String get startReadingPageTitle => 'Démarrer une lecture';

  @override
  String get startReadingSelectedBook => 'Livre sélectionné';

  @override
  String get feedSectionListsForYou => 'Listes pour toi';

  @override
  String get feedSectionTrending => 'Tendances';

  @override
  String get feedSectionPublicClubs => 'Clubs publics à découvrir';

  @override
  String get feedGuestCtaTitle => 'Rejoins LexDay';

  @override
  String get feedGuestCtaSubtitle =>
      'Suis tes lectures, tes amis, tes objectifs.';

  @override
  String get legalNoticeTitle => 'Mentions légales';

  @override
  String get onboardingHabitQuestion => 'Comment lis-tu\nle plus souvent ?';

  @override
  String get onboardingHabitEreaderLabel => 'Liseuse';

  @override
  String get onboardingHabitEreaderSubtitle => 'Kindle, Kobo...';

  @override
  String get onboardingHabitPaperLabel => 'Papier';

  @override
  String get onboardingHabitPaperSubtitle => 'Livres physiques';

  @override
  String get onboardingHabitMixLabel => 'Un mix';

  @override
  String get onboardingHabitMixSubtitle => 'Les deux !';

  @override
  String get autoFreezeUsedTitle => 'Ton flow a été protégé !';

  @override
  String autoFreezeUsedBody(int days) {
    return 'Un freeze automatique a sauvé ta série de $days jours. Lis quelques pages aujourd\'hui pour la faire continuer.';
  }

  @override
  String get autoFreezeUsedCta => 'Continuer ma série';

  @override
  String get feedGoalsCardTitle => 'Mes objectifs';

  @override
  String get feedGoalsCta => 'Fixe-toi un objectif de lecture';

  @override
  String get rateBookSheetTitle => 'Noter ce livre';

  @override
  String rateBookSheetTitleWithBook(String title) {
    return 'Tu as terminé « $title » !';
  }

  @override
  String get rateBookSheetSubtitle => 'Qu\'en as-tu pensé ?';

  @override
  String get bookRatingSaved => 'Note enregistrée !';

  @override
  String get bookRatingError => 'Impossible d\'enregistrer la note';

  @override
  String get yourRating => 'Ma note';

  @override
  String get rateThisBook => 'Noter ce livre';

  @override
  String get rateBookRefine => 'Affiner ton avis';

  @override
  String get criteriaWriting => 'Écriture';

  @override
  String get criteriaStory => 'Histoire';

  @override
  String get criteriaPace => 'Rythme';

  @override
  String get criteriaDifficulty => 'Difficulté';

  @override
  String get criteriaLevelWeak => 'Bof';

  @override
  String get criteriaLevelGood => 'Bien';

  @override
  String get criteriaLevelExcellent => 'Excellent';

  @override
  String get paceSlow => 'Lent';

  @override
  String get paceBalanced => 'Équilibré';

  @override
  String get paceFast => 'Haletant';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyMedium => 'Moyen';

  @override
  String get difficultyHard => 'Exigeant';

  @override
  String get emotionTagsLabel => 'Ce livre était…';

  @override
  String get emotionMoving => 'Bouleversant';

  @override
  String get emotionFunny => 'Drôle';

  @override
  String get emotionInstructive => 'Instructif';

  @override
  String get emotionComforting => 'Réconfortant';

  @override
  String get emotionDisturbing => 'Dérangeant';

  @override
  String get emotionGripping => 'Captivant';

  @override
  String get emotionInspiring => 'Inspirant';

  @override
  String get emotionDark => 'Sombre';

  @override
  String get emotionPoetic => 'Poétique';

  @override
  String get emotionMindBlowing => 'Renversant';

  @override
  String get reviewHint => 'Ton avis en quelques mots…';

  @override
  String get wouldRecommendLabel => 'Je le recommande';

  @override
  String get wouldRereadLabel => 'Je le relirais';

  @override
  String get shareWithFriends => 'Partager avec mes amis';

  @override
  String get feedRatedBook => 'a noté un livre';

  @override
  String get feedRecommendedBadge => 'Recommandé';

  @override
  String get filterAbandoned => 'Abandonnés';

  @override
  String get abandonedBooks => 'Livres abandonnés';

  @override
  String get noAbandonedBooks => 'Aucun livre abandonné';

  @override
  String get abandonBookAction => 'Abandonner ce livre';

  @override
  String get abandonBookConfirmTitle => 'Abandonner ce livre ?';

  @override
  String get abandonBookConfirmBody =>
      'Tu pourras le reprendre plus tard depuis ta bibliothèque.';

  @override
  String get abandonBookConfirmYes => 'Oui, j\'arrête';

  @override
  String get abandonSheetTitle => 'Tu abandonnes ce livre';

  @override
  String get abandonSheetSubtitle => 'Une note quand même ? C\'est optionnel.';

  @override
  String get watchCatchupTitle => 'Lecture depuis ta Watch';

  @override
  String watchCatchupBody(int minutes) {
    return '$minutes min enregistrées depuis ton Apple Watch. Complète les pages pour mettre à jour ta progression.';
  }

  @override
  String get watchCatchupStartPage => 'Page de début';

  @override
  String get watchCatchupEndPage => 'Page de fin';

  @override
  String get watchCatchupScan => 'Scanner la page';

  @override
  String get watchCatchupSave => 'Enregistrer';

  @override
  String get watchCatchupSkip => 'Ignorer';

  @override
  String get watchCatchupEnterPages => 'Indique les pages de début et de fin.';

  @override
  String get watchCatchupOcrFailed =>
      'Numéro de page non détecté, réessaie ou saisis-le à la main.';

  @override
  String get watchCatchupError => 'Enregistrement impossible. Réessaie.';

  @override
  String get addPastSessionButton => 'Ajouter une lecture passée';

  @override
  String get addPastSessionTitle => 'Lecture passée';

  @override
  String get addPastSessionDuration => 'Combien de temps as-tu lu ?';

  @override
  String get addPastSessionCustomDuration => 'Durée (minutes)';

  @override
  String get addPastSessionToday => 'Aujourd\'hui';

  @override
  String get addPastSessionSave => 'Enregistrer la lecture';

  @override
  String get addPastSessionSaved => 'Lecture enregistrée !';

  @override
  String get addPastSessionEnterDuration => 'Indique la durée de ta lecture.';

  @override
  String get addPastSessionBackdatedInfo =>
      'Cette lecture comptera dans tes stats mais pas pour ta flamme.';

  @override
  String get addPastSessionTooShortWarning =>
      'Moins de 2 min ou aucune page : cette lecture ne comptera pas pour ta flamme.';

  @override
  String get addPastSessionActiveSessionError =>
      'Termine d\'abord ta session en cours sur ce livre.';

  @override
  String scanIsbnDetected(String code) {
    return 'ISBN détecté : $code';
  }

  @override
  String get scanNoBookForIsbn =>
      'Aucun livre trouvé pour cet ISBN. Essayez le scan de couverture.';

  @override
  String scanSearchError(String error) {
    return 'Erreur de recherche : $error';
  }

  @override
  String get scanNoTextDetected => 'Aucun texte détecté sur la couverture.';

  @override
  String get scanNoBookFound =>
      'Aucun livre trouvé. Essayez la recherche manuelle.';

  @override
  String get scanIsbnTitle => 'Scanner ISBN';

  @override
  String get scanCoverTitle => 'Scanner couverture';

  @override
  String get manualSearchTooltip => 'Recherche manuelle';

  @override
  String get coverLabel => 'Couverture';

  @override
  String get scanPaused => 'Scanner en pause';

  @override
  String get scanPointCamera => 'Pointez la caméra vers le code-barres ISBN';

  @override
  String get scanBarcodeHint => '(au dos du livre, commence par 978 ou 979)';

  @override
  String get scanNoBarcodeHint =>
      'Pas de code-barres ? Utilisez l\'onglet \"Couverture\"';

  @override
  String get scanAnalyzingCover => 'Analyse de la couverture...';

  @override
  String get scanScannedCover => 'Couverture scannée :';

  @override
  String get scanDetectedText => 'Texte détecté';

  @override
  String get scanPhotographCover => 'Photographiez la couverture';

  @override
  String get scanCoverExplain => 'On détecte le titre et trouve le livre';

  @override
  String get scanStepDetection => 'Détection';

  @override
  String get scanStepSearch => 'Recherche';

  @override
  String get scanIsbnAutoDetect =>
      'Si l\'ISBN est visible, il sera détecté automatiquement';

  @override
  String get scanResults => 'Résultats :';

  @override
  String bookAddedShort(String title) {
    return '$title ajouté';
  }

  @override
  String get emptyLibraryUseSearch =>
      'Utilise l\'onglet Rechercher pour trouver et ajouter des livres.';

  @override
  String get searchBookByTitleAuthorHint =>
      'Recherche un livre par titre ou auteur';

  @override
  String get chooseCoverTitle => 'Choisir une couverture';

  @override
  String get noCoversAvailable => 'Aucune couverture disponible';

  @override
  String get coversComingSoon => 'La bibliothèque sera bientôt enrichie.';

  @override
  String get bookHiddenFromOthers => 'Livre masqué des autres utilisateurs';

  @override
  String get bookVisibleToOthers =>
      'Livre visible pour les autres utilisateurs';

  @override
  String get errorUpdating => 'Erreur lors de la mise à jour';

  @override
  String get markBookFinishedQuestion => 'Marquer ce livre comme terminé ?';

  @override
  String get bookMarkedFinished => 'Livre marqué comme terminé !';

  @override
  String get bookHiddenTooltip => 'Livre masqué aux autres';

  @override
  String get hideBookTooltip => 'Masquer ce livre';

  @override
  String get kindleBook => 'Livre Kindle';

  @override
  String get scannedBook => 'Livre scanné';

  @override
  String get addGenre => 'Ajouter un genre';

  @override
  String sessionStartedAtPage(int page) {
    return 'Commencée à la page $page';
  }

  @override
  String sinceDuration(String duration) {
    return 'Depuis $duration';
  }

  @override
  String get endThisReading => 'Terminer cette lecture';

  @override
  String get progressPhotoHint =>
      'Suivez votre progression en prenant une photo ou en saisissant le numéro de page.';

  @override
  String get markAsFinished => 'Marquer comme terminé';

  @override
  String currentlyAtPage(String page) {
    return 'Actuellement à la page $page';
  }

  @override
  String remainingAiSummaries(int count, int max) {
    return '$count/$max résumés restants';
  }

  @override
  String get noAnnotationsForBook =>
      'Aucune annotation pour ce livre.\nAnnotez pendant vos sessions !';

  @override
  String aiSheetExplain(int count) {
    return 'L\'IA analyse vos $count annotations pour créer une fiche de lecture personnalisée : thèmes clés, citations marquantes, progression et synthèse.';
  }

  @override
  String get generateMySheet => 'Générer ma fiche';

  @override
  String get regenerate => 'Régénérer';

  @override
  String get sheetTakeaways => 'Idées à retenir';

  @override
  String get sheetOpenQuestions => 'Questions ouvertes';

  @override
  String get sheetSentToNotion => 'Fiche envoyée vers Notion !';

  @override
  String get aiSummaryLabel => 'Résumé IA';

  @override
  String get summarizing => 'Résumé en cours...';

  @override
  String get summarizeAction => 'Résumer';

  @override
  String usedMonthlySummaries(int count) {
    return 'Vous avez utilisé vos $count résumés du mois';
  }

  @override
  String get premiumSummariesUpsell =>
      'Passez en Premium pour résumer tous vos passages sans limite';

  @override
  String get retryNextMonth => 'Réessayer le mois prochain';

  @override
  String addedToListNamed(String title) {
    return 'Ajouté à \"$title\"';
  }

  @override
  String get barcodeLabel => 'Code-barres';

  @override
  String get scanStepPhoto => 'Photo';

  @override
  String get chooseGenre => 'Choisir le genre';

  @override
  String get profileCurrentSection => 'En ce moment';

  @override
  String profileCurrentSince(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'depuis $count jours',
      one: 'depuis 1 jour',
    );
    return '$_temp0';
  }

  @override
  String profilePageProgress(int current, int total) {
    return 'p. $current / $total';
  }

  @override
  String get profileFavoritesSection => 'Ses coups de cœur';

  @override
  String get profileCommonSection => 'Vous avez lu les deux';

  @override
  String get profileCommonSubtitle =>
      'Les livres présents dans vos deux bibliothèques';

  @override
  String get profileYouLabel => 'Toi';

  @override
  String get profileLibrarySection => 'Sa bibliothèque';

  @override
  String get profileToReadChip => 'Envies';

  @override
  String get profileSeeFullLibrary => 'Voir toute sa bibliothèque';

  @override
  String memberSinceDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membre depuis $count jours',
      one: 'Membre depuis 1 jour',
    );
    return '$_temp0';
  }

  @override
  String memberSinceWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membre depuis $count semaines',
      one: 'Membre depuis 1 semaine',
    );
    return '$_temp0';
  }

  @override
  String memberSinceMonths(int count) {
    return 'Membre depuis $count mois';
  }

  @override
  String memberSinceYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membre depuis $count ans',
      one: 'Membre depuis 1 an',
    );
    return '$_temp0';
  }

  @override
  String get profileTheirRating => 'Sa note';

  @override
  String sessionPageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get chooseNameTitle => 'Comment veux-tu apparaître ?';

  @override
  String get chooseNameSubtitle =>
      'C\'est le nom que verront tes amis et les autres lecteurs sur LexDay.';

  @override
  String get nameRejected =>
      'Ce pseudo n\'a pas pu être accepté. Essaie-en un autre.';

  @override
  String get feedbackTooltip => 'Donner mon avis';

  @override
  String get feedbackSheetTitle => 'Donner mon avis';

  @override
  String get feedbackSheetSubtitle =>
      'Un bug, une idée, quelque chose qui te gêne ? Dis-nous tout — chaque retour nous aide à améliorer LexDay.';

  @override
  String get feedbackMessageLabel => 'Ton message';

  @override
  String get feedbackMessageHint => 'Écris ton retour ici…';

  @override
  String get feedbackSubmitButton => 'Envoyer';

  @override
  String get feedbackSentMessage => 'Merci pour ton retour !';

  @override
  String get feedbackErrorMessage =>
      'Impossible d\'envoyer ton retour. Réessaie.';

  @override
  String get fabLogPastRead => 'J\'ai lu';

  @override
  String get highlightTitle => 'Surligne le passage';

  @override
  String get highlightAnalyzing => 'Lecture de la photo…';

  @override
  String get highlightHint => 'Glisse ton doigt sur le passage';

  @override
  String get highlightNoText =>
      'Aucun texte détecté. Essaie une photo plus nette, ou laisse l\'IA relire la page.';

  @override
  String get highlightSelectAll => 'Tout sélectionner';

  @override
  String get highlightClear => 'Effacer';

  @override
  String get highlightUse => 'Utiliser';

  @override
  String get highlightOneWord => '1 mot surligné';

  @override
  String highlightWordCount(int count) {
    return '$count mots surlignés';
  }

  @override
  String get highlightEnhanceAi => 'Corriger avec l\'IA';

  @override
  String get highlightExtractAi => 'Lire avec l\'IA';

  @override
  String get highlightEnhancing => 'Relecture…';

  @override
  String get highlightAiDone => 'Passage relu par l\'IA';

  @override
  String get highlightAiLabel => 'Texte relu par l\'IA';

  @override
  String get highlightModeMove => 'Zoomer / déplacer';

  @override
  String get highlightModeSelect => 'Surligner';

  @override
  String get highlightImageError => 'Impossible d\'ouvrir cette photo.';

  @override
  String get highlightRetakePhoto => 'Reprendre la photo';

  @override
  String get takePhotoAction => 'Prendre une photo';

  @override
  String get editHighlight => 'Modifier le surlignage';

  @override
  String pageDetectedSuggestion(int page) {
    return 'Page $page détectée';
  }

  @override
  String get capturePassageFab => 'Garder un passage';

  @override
  String get capturePassageTitle => 'Garder ce passage';

  @override
  String get capturePassageSave => 'Enregistrer';

  @override
  String get capturePassageSaved => 'Passage gardé';

  @override
  String get capturePassageNoBook => 'Choisir un livre';

  @override
  String get capturePassageNeedBook => 'Choisis un livre pour ce passage.';

  @override
  String get capturePassagePageLabel => 'Page';

  @override
  String get capturePassageChooseBook => 'Quel livre ?';

  @override
  String get capturePassageScanCover =>
      'Scanner la couverture d\'un nouveau livre';

  @override
  String get capturePassageCameraError =>
      'Impossible d\'ouvrir l\'appareil photo.';

  @override
  String get myPassages => 'Mes passages';

  @override
  String get myPassagesSearchHint => 'Rechercher dans mes passages…';

  @override
  String get myPassagesNoResult =>
      'Aucun passage ne correspond à cette recherche.';

  @override
  String get myPassagesEmptyTitle => 'Rien de gardé pour l\'instant';

  @override
  String get myPassagesEmptyBody =>
      'Photographie une page, surligne le passage au doigt : il t\'attendra ici.';

  @override
  String myPassagesPage(int page) {
    return 'p. $page';
  }

  @override
  String get myPassagesCopy => 'Copier le texte';

  @override
  String get myPassagesCopied => 'Passage copié';

  @override
  String get myPassagesDeleteTitle => 'Supprimer ce passage ?';

  @override
  String get myPassagesDeleteBody =>
      'Le texte et la photo seront définitivement supprimés.';

  @override
  String get myPassagesDeleteConfirm => 'Supprimer';

  @override
  String get myPassagesSourceKindle => 'Kindle';

  @override
  String get myPassagesNoteLabel => 'Ma note';

  @override
  String get myPassagesUnknownBook => 'Livre inconnu';

  @override
  String myPassagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$count passage$_temp0';
  }

  @override
  String get startPageOptionalLabel => 'PAGE DE DÉPART · FACULTATIF';

  @override
  String willResumeAtPage(int page) {
    return 'Tu reprendras à la page $page';
  }

  @override
  String get willStartAtBeginning => 'Tu commenceras au début';

  @override
  String abandonSessionElapsed(String duration) {
    return 'Tu lis depuis $duration.';
  }

  @override
  String get abandonDeletesTime =>
      'Abandonner supprime définitivement ce temps de lecture.';

  @override
  String get abandonKeepReading => 'Continuer la lecture';

  @override
  String get abandonEndInstead => 'Terminer la session';

  @override
  String get abandonDiscard => 'Supprimer quand même';

  @override
  String get focusModeSettingsEntry => 'Mode sans distraction';

  @override
  String get focusModeTitle => 'Mode sans distraction';

  @override
  String get focusModeIntroTitle =>
      'Coupe les notifications pendant que tu lis';

  @override
  String get focusModeIntroBody =>
      'Avec deux automatisations dans l\'app Raccourcis d\'Apple, ton iPhone passe en « Ne pas déranger » dès que tu ouvres LexDay, et redevient normal quand tu la quittes. Réglage unique, en 2 minutes.';

  @override
  String get focusModeAutomation1Title => 'À l\'ouverture de LexDay';

  @override
  String get focusModeAutomation1Subtitle =>
      'Activer Ne pas déranger automatiquement';

  @override
  String get focusModeAutomation2Title => 'À la fermeture de LexDay';

  @override
  String get focusModeAutomation2Subtitle => 'Désactiver Ne pas déranger';

  @override
  String get focusModeStepOpenShortcuts =>
      'Ouvre l\'app Raccourcis (préinstallée sur ton iPhone)';

  @override
  String get focusModeStepAutomationTab =>
      'Onglet « Automatisation », puis « Nouvelle automatisation »';

  @override
  String get focusModeStepChooseApp =>
      'Choisis « App », puis sélectionne LexDay';

  @override
  String get focusModeStepIsOpened =>
      'Coche « Est ouverte » et « Exécuter immédiatement »';

  @override
  String get focusModeStepIsClosed =>
      'Coche « Est fermée » et « Exécuter immédiatement »';

  @override
  String get focusModeStepActionOn =>
      'Ajoute l\'action « Régler le mode de concentration » → Ne pas déranger → Activer';

  @override
  String get focusModeStepActionOff =>
      'Ajoute l\'action « Régler le mode de concentration » → Ne pas déranger → Désactiver';

  @override
  String get focusModeOpenShortcuts => 'Ouvrir Raccourcis';

  @override
  String get focusModeNote =>
      'Réglage 100 % iOS : LexDay n\'accède à rien et tu peux supprimer l\'automatisation à tout moment dans Raccourcis.';

  @override
  String get focusModeShortcutsUnavailable =>
      'Impossible d\'ouvrir Raccourcis. Réinstalle-la depuis l\'App Store.';

  @override
  String get focusSuggestionTitle => 'Lire sans être dérangé ?';

  @override
  String get focusSuggestionBody =>
      'Ton iPhone peut passer en « Ne pas déranger » automatiquement à chaque session. Réglage unique, en 2 minutes.';

  @override
  String get focusSuggestionCta => 'Voir comment';

  @override
  String get onboardingFirstSessionReady => 'Prêt à lire ?';

  @override
  String get onboardingFirstSessionHint =>
      '5 minutes suffisent pour démarrer. Tu pourras t’arrêter quand tu veux.';

  @override
  String get onboardingFirstSessionCta => 'Lire 5 minutes maintenant';

  @override
  String get onboardingFirstSessionLater => 'Pas maintenant';

  @override
  String get onboardingNoBookTitle => 'Tout est prêt !';

  @override
  String get onboardingNoBookBody =>
      'Ajoute un livre quand tu veux pour démarrer ta première session de lecture.';

  @override
  String get onboardingNoBookCta => 'C’est parti';

  @override
  String get onboardingReminderTitle => 'On te rappelle demain ?';

  @override
  String onboardingReminderBody(String title) {
    return 'Un seul rappel pour reprendre « $title » — et rien d’autre tant que tu n’as pas lu.';
  }

  @override
  String get onboardingReminderYes => 'Oui, rappelle-moi';

  @override
  String get onboardingReminderNo => 'Non merci';

  @override
  String get onboardingReminderPick => 'Ou choisis quand tu lis :';

  @override
  String get onboardingReminderTonight => 'Ce soir · 21h';

  @override
  String get onboardingReminderTomorrowMorning => 'Demain matin · 8h';

  @override
  String get onboardingReminderTomorrowEvening => 'Demain soir · 21h';

  @override
  String get onboardingReminderNone => 'Sans rappel';

  @override
  String get onboardingBookInHandQuestion => 'Tu as ton livre sous la main ?';

  @override
  String get onboardingBookInHandHint =>
      '5 minutes suffisent pour démarrer. Sinon, on te le rappelle au bon moment.';

  @override
  String get onboardingBookInHandYes => 'Oui, je lis 5 minutes';

  @override
  String onboardingBookInHandNo(String slot) {
    return 'Non, rappelle-moi ($slot)';
  }

  @override
  String onboardingRemindMeAt(String slot) {
    return 'Rappelle-moi : $slot';
  }

  @override
  String get firstSessionRetryTitle => 'Pas ton livre sous la main ?';

  @override
  String get firstSessionRetryBody =>
      'Pas de souci. Choisis quand tu liras, on te le rappellera.';

  @override
  String get firstSessionRetryNotifBody =>
      '5 minutes de lecture ? Ton livre t’attend.';

  @override
  String get onboardingReminderNotifTitle => 'C’est l’heure de lire 📖';

  @override
  String onboardingReminderNotifBody(String title) {
    return '5 minutes avec « $title » ? Ton livre t’attend.';
  }

  @override
  String get firstSessionGoalTitle => 'Fixe-toi un petit objectif';

  @override
  String get firstSessionGoalBody =>
      'Choisis-en un pour garder le rythme. Tu pourras le changer quand tu veux.';

  @override
  String get firstSessionGoalPresetMinutes => '10 min par jour';

  @override
  String get firstSessionGoalPresetDays => '3 jours par semaine';

  @override
  String get firstSessionGoalPresetBook => '1 livre par mois';

  @override
  String get firstSessionGoalLater => 'Plus tard';

  @override
  String get firstSessionGoalSaved => 'Objectif enregistré ✓';

  @override
  String get goalReminderTitle => 'On te rappelle pour ton objectif ?';

  @override
  String goalReminderBody(String goal) {
    return 'Un rappel par jour pour tenir « $goal », tant que tu n’as pas lu. Tu peux le couper quand tu veux dans les réglages.';
  }

  @override
  String get friendChallengeTitle => 'Lis avec un ami';

  @override
  String get friendChallengeBody =>
      'Un défi à deux, c\'est plus facile de s\'y tenir : 10 minutes par jour pendant 7 jours. On t\'écrit le message.';

  @override
  String get friendChallengeCta => 'Envoyer le défi';

  @override
  String friendChallengeShareText(String link) {
    return '📚 Défi : on lit 10 minutes par jour pendant 7 jours ?\n\nJe suis sur LexDay pour suivre ma lecture, rejoins-moi et on se motive !\n$link';
  }

  @override
  String referralSmsText(String link) {
    return 'Rejoins-moi sur LexDay pour suivre nos lectures ensemble ! On gagne tous les deux 14 jours de premium : $link';
  }

  @override
  String referralProgressTitle(int target) {
    return 'Prochain palier : $target amis';
  }

  @override
  String get referralReward3 => '+1 mois de premium offert';

  @override
  String get referralReward5 => '+3 mois de premium offerts';

  @override
  String get referralProgressHint =>
      'Un ami compte dès qu\'il a terminé sa première session de lecture.';

  @override
  String get referralProgressDone =>
      'Tous les paliers sont atteints. Merci de faire grandir LexDay 🎉';

  @override
  String get referralPageHeadline =>
      'Invite un ami, gagnez tous les deux 14 jours de premium';

  @override
  String get referralPageSubtitle =>
      'Partage ton code. Dès que ton ami commence à lire, vous recevez chacun 14 jours de premium.';

  @override
  String get referralPageYourCode => 'Ton code';

  @override
  String get referralPageCopy => 'Copier';

  @override
  String get referralPageCopied => 'Code copié !';

  @override
  String get referralPageShareButton => 'Partager mon lien';

  @override
  String get referralPageShareSubject => 'Rejoins-moi sur LexDay';

  @override
  String get referralPageInvited => 'Amis invités';

  @override
  String get referralPageRewards => 'Récompenses';

  @override
  String get referralPageHaveCode => 'Tu as un code ?';

  @override
  String get referralPagePasteTooltip => 'Coller le code';

  @override
  String get referralPageValidate => 'Valider';

  @override
  String get referralPageNoClipboardCode =>
      'Aucun code valide dans le presse-papier';

  @override
  String get referralPageApplied =>
      'Code appliqué ! Commence à lire pour débloquer vos 14 jours de premium.';

  @override
  String get referralPageInvalidCode => 'Ce code n\'existe pas.';

  @override
  String get referralPageSelfReferral =>
      'Tu ne peux pas utiliser ton propre code.';

  @override
  String get referralPageAlreadyReferred =>
      'Tu as déjà utilisé un code de parrainage.';

  @override
  String get referralPageNotEligible =>
      'Le parrainage est réservé aux nouveaux comptes.';

  @override
  String get referralPageError => 'Une erreur est survenue. Réessaie.';

  @override
  String get referralPromptBookTitle =>
      'Et si vous lisiez le prochain à deux ?';

  @override
  String get referralPromptBookBody =>
      'Envoie un message à un ami qui aime lire : vous gagnez chacun 14 jours de premium dès qu\'il commence à lire.';

  @override
  String referralPromptStreakTitle(int days) {
    return '$days jours de lecture d\'affilée 🔥';
  }

  @override
  String get referralPromptStreakBody =>
      'C\'est plus facile de tenir à deux. Invite un ami : vous gagnez chacun 14 jours de premium dès qu\'il commence à lire.';

  @override
  String referralBookShareText(String title, String link) {
    return '📚 Je viens de terminer « $title » ! On lit le prochain ensemble ? Je suis mes lectures avec LexDay : rejoins-moi, on gagne tous les deux 14 jours de premium quand tu commences à lire.\n$link';
  }

  @override
  String referralStreakShareText(int days, String link) {
    return '🔥 $days jours de lecture d\'affilée ! Tu me suis ? Je tiens le rythme avec LexDay : rejoins-moi, on gagne tous les deux 14 jours de premium quand tu commences à lire.\n$link';
  }

  @override
  String get referralPromptChallengeTitle => 'Défi réussi 🎉';

  @override
  String get referralPromptChallengeBody =>
      'Prêt pour le prochain ? Invite un ami à te suivre : vous gagnez chacun 14 jours de premium dès qu\'il commence à lire.';

  @override
  String referralChallengeShareText(String link) {
    return '🎯 Je viens de réussir mon défi lecture sur LexDay ! Tu fais le prochain avec moi ? On gagne tous les deux 14 jours de premium quand tu commences à lire.\n$link';
  }

  @override
  String referralShareCodeLine(String code) {
    return 'Mon code de parrainage : $code';
  }

  @override
  String get referralPromptCta => 'Inviter un ami';

  @override
  String referralPromptShareText(String link) {
    return '📚 Je suis mes lectures avec LexDay. Rejoins-moi : on gagne tous les deux 14 jours de premium quand tu commences à lire !\n$link';
  }

  @override
  String get referralInviteTooltip => 'Inviter un ami';

  @override
  String get ffTitleAdvancedReactions => 'Réactions avancées';

  @override
  String get ffTitleFlowManualFreeze => 'Freeze manuel';

  @override
  String get ffTitleAdvancedStats => 'Statistiques avancées';

  @override
  String get ffTitleCustomThemes => 'Thèmes personnalisés';

  @override
  String get ffTitlePremiumBadges => 'Badges Premium';

  @override
  String get ffTitleFlowHistory => 'Historique du flow';

  @override
  String get ffTitleKindleAutoSync => 'Sync Kindle automatique';

  @override
  String get ffTitleCustomLists => 'Listes de lecture';

  @override
  String get ffTitleAiChat => 'Muse - Conseillère lecture';

  @override
  String get ffTitleAiSummary => 'Résumés IA';

  @override
  String get ffTitleReadingSheet => 'Fiche de lecture IA';

  @override
  String get ffDescAdvancedReactions =>
      'Réagis aux activités de tes amis avec des emojis uniques';

  @override
  String get ffDescFlowManualFreeze =>
      'Protège manuellement ton flow quand tu ne peux pas lire';

  @override
  String get ffDescAdvancedStats =>
      'Accède à des statistiques détaillées sur ta lecture';

  @override
  String get ffDescCustomThemes =>
      'Personnalise l\'apparence de ton application';

  @override
  String get ffDescPremiumBadges =>
      'Débloque 65+ badges exclusifs, animés et secrets';

  @override
  String get ffDescFlowHistory =>
      'Navigue dans tout ton historique de lecture mois par mois';

  @override
  String get ffDescKindleAutoSync =>
      'Synchronise automatiquement ta bibliothèque Kindle à chaque ouverture';

  @override
  String get ffDescCustomLists =>
      'Crée tes propres listes de lecture personnalisées';

  @override
  String get ffDescAiChat =>
      'Discute avec Muse pour obtenir des recommandations de livres personnalisées';

  @override
  String get ffDescAiSummary =>
      'Résume tes passages annotés en un tap grâce à l\'IA';

  @override
  String get ffDescReadingSheet =>
      'Une fiche pour chaque livre terminé, à partir de 3 questions ou de tes passages';

  @override
  String get ffFreeBasic => 'Basiques';

  @override
  String get ffFreeLocked => 'Verrouillés';

  @override
  String get ffFreeAiChat => '3 msg/mois';

  @override
  String get ffFreeAiSummary => '3/mois';

  @override
  String get ffFreeCustomLists => '5 max';

  @override
  String get ffFreeCustomThemes => 'Clair / Sombre';

  @override
  String get ffFreeManual => 'Manuel';

  @override
  String get ffFreeSimpleCounter => 'Compteur simple';

  @override
  String get ffFreeLikes => 'Likes';

  @override
  String get ffFreeUnavailable => 'Non disponible';

  @override
  String get ffPremAdvancedStats => 'Anneaux, heatmap, graphiques';

  @override
  String get ffPremPremiumBadges => 'Animés, secrets, genres';

  @override
  String get ffPremUnlimited => 'Illimité';

  @override
  String get ffPremUnlimitedPlural => 'Illimitées';

  @override
  String get ffPremCustomThemes => 'Thèmes supplémentaires';

  @override
  String get ffPremAutomatic => 'Automatique';

  @override
  String get ffPremFreezeHistory => 'Freeze + historique';

  @override
  String get ffPremAdvancedReactions => 'Emojis personnalisés';

  @override
  String get ffPremReadingSheet => 'Illimitée';

  @override
  String get ffTitleShelfScan => 'Scan d\'étagère';

  @override
  String get ffDescShelfScan =>
      'Photographie tes étagères pour remplir ta bibliothèque';

  @override
  String get ffFreeShelfScan => '2/mois';

  @override
  String get ffPremShelfScan => '60/mois';

  @override
  String get kindlePremiumOffer =>
      'Ton Kindle est connecté. Avec Premium, il se synchronise tout seul à chaque ouverture de l\'app.';

  @override
  String get shelfScanLastFree =>
      'C\'était ton dernier scan gratuit du mois. Avec Premium, tu peux scanner jusqu\'à 60 étagères par mois.';

  @override
  String priceSlashYear(String price) {
    return '$price/an';
  }

  @override
  String priceSlashMonth(String price) {
    return '$price/mois';
  }

  @override
  String get listSuggestionSummer => 'À lire cet été';

  @override
  String get listSuggestionFavorites => 'Coups de cœur';

  @override
  String get listSuggestionClassics => 'Mes classiques';

  @override
  String get listSuggestionGifts => 'Idées cadeaux';

  @override
  String get customizeList => 'Personnaliser';

  @override
  String get createListAddBooks => 'Créer et ajouter des livres';

  @override
  String addSelectionCount(int count) {
    return 'Ajouter ($count)';
  }

  @override
  String get firstSessionBannerTitle => 'Commence ta première session';

  @override
  String firstSessionBannerSubtitle(String title) {
    return 'Ouvre « $title » : 5 minutes suffisent, tu t’arrêtes quand tu veux.';
  }

  @override
  String get firstSessionBannerCta => 'Lire maintenant';

  @override
  String get shelfScanCta => 'Scanner mon étagère';

  @override
  String get shelfScanTitle => 'Scanner mon étagère';

  @override
  String get shelfScanIntroTitle => 'Crée ta bibliothèque en une photo';

  @override
  String get shelfScanIntroBody =>
      'Photographie une étagère : on repère les livres, tu valides, et ils rejoignent ta bibliothèque dans « Lus ».';

  @override
  String get shelfScanTip1 => 'Une étagère à la fois';

  @override
  String get shelfScanTip2 => 'Bien de face, avec de la lumière';

  @override
  String get shelfScanTip3 => 'Les tranches doivent être lisibles';

  @override
  String get shelfScanTakePhoto => 'Prendre une photo';

  @override
  String get shelfScanFromGallery => 'Choisir dans la galerie';

  @override
  String get shelfScanAnalyzing => 'Lecture des tranches…';

  @override
  String shelfScanResolving(int done, int total) {
    return 'Recherche des livres ($done/$total)';
  }

  @override
  String get shelfScanNothingFound =>
      'Aucun livre reconnu sur cette photo. Rapproche-toi, évite les reflets et réessaie.';

  @override
  String shelfScanFoundSummary(int found, int selected) {
    return '$found livres repérés · $selected sélectionnés';
  }

  @override
  String get shelfScanReviewHint => 'Touche une couverture pour la retirer.';

  @override
  String get shelfScanAlreadyInLibrary => 'Déjà dans ta bibliothèque';

  @override
  String get shelfScanNotFound => 'Non retrouvé — cherche-le';

  @override
  String get shelfScanUncertain => 'Lecture incertaine';

  @override
  String get shelfScanWrongBook => 'Pas le bon livre ?';

  @override
  String shelfScanAddCount(int count) {
    return 'Ajouter $count livres';
  }

  @override
  String shelfScanAdding(int done, int total) {
    return 'Ajout en cours ($done/$total)';
  }

  @override
  String shelfScanAddedTitle(int count) {
    return '$count livres ajoutés';
  }

  @override
  String shelfScanAddedFailed(int count) {
    return '$count n\'ont pas pu être ajoutés.';
  }

  @override
  String get shelfScanStartTonight => 'Par lequel commences-tu ce soir ?';

  @override
  String get shelfScanDone => 'Terminer';

  @override
  String get shelfScanAnother => 'Scanner une autre étagère';

  @override
  String get shelfScanLimitReached =>
      'Tu as atteint ta limite de scans d\'étagère ce mois-ci.';

  @override
  String get shelfScanSeePremium => 'Voir Premium';

  @override
  String get shelfScanError => 'Le scan a échoué. Réessaie dans un instant.';

  @override
  String get quickCommentGreatRead => 'Belle lecture ! 📚';

  @override
  String get quickCommentOnMyList => 'Il est dans ma liste 🔖';

  @override
  String get quickCommentDidYouLikeIt => 'Tu as aimé ?';

  @override
  String get quickCommentBravo => 'Bravo 👏';

  @override
  String get buddyReadTitle => 'Lire ensemble';

  @override
  String get buddyReadInviteCta => 'Lire ensemble';

  @override
  String get buddyReadInvited => 'Invitation envoyée';

  @override
  String buddyReadInviteSent(String name) {
    return 'Invitation envoyée à $name';
  }

  @override
  String get buddyReadInviteError => 'Impossible d\'envoyer l\'invitation.';

  @override
  String get buddyReadActionError =>
      'Une erreur est survenue. Réessaie dans un instant.';

  @override
  String buddyReadInvitedYou(String name, String title) {
    return '$name t\'invite à lire « $title » ensemble';
  }

  @override
  String get buddyReadAccept => 'Accepter';

  @override
  String get buddyReadDecline => 'Refuser';

  @override
  String buddyReadWaiting(String name, String title) {
    return 'En attente de $name pour lire « $title » ensemble';
  }

  @override
  String get buddyReadCancelInvite => 'Annuler l\'invitation';

  @override
  String get buddyReadStop => 'Arrêter la lecture commune';

  @override
  String get buddyReadYou => 'Toi';

  @override
  String get buddyReadNotStarted => 'Pas encore commencé';

  @override
  String buddyReadPageProgress(int current, int total) {
    return 'p. $current / $total';
  }

  @override
  String buddyReadPageOnly(int current) {
    return 'p. $current';
  }

  @override
  String buddyReadMinutesWeek(int minutes) {
    return '$minutes min cette semaine';
  }

  @override
  String get challengeDuoTitle => 'Défi à deux';

  @override
  String challengeDuoRules(int minutes, int days) {
    return '$minutes min par jour pendant $days jours';
  }

  @override
  String challengeDuoCta(String name) {
    return 'Défier $name';
  }

  @override
  String challengeDuoInviteSent(String name) {
    return 'Défi envoyé à $name';
  }

  @override
  String get challengeDuoInviteError => 'Impossible d\'envoyer le défi.';

  @override
  String get challengeDuoActionError =>
      'Une erreur est survenue. Réessaie dans un instant.';

  @override
  String challengeDuoInvitedYou(String name, int minutes, int days) {
    return '$name te défie : $minutes min de lecture par jour pendant $days jours';
  }

  @override
  String get challengeDuoAccept => 'Relever le défi';

  @override
  String get challengeDuoDecline => 'Refuser';

  @override
  String challengeDuoWaiting(String name) {
    return 'En attente de $name';
  }

  @override
  String get challengeDuoCancelInvite => 'Annuler le défi';

  @override
  String get challengeDuoStop => 'Abandonner le défi';

  @override
  String get challengeDuoYou => 'Toi';

  @override
  String challengeDuoDayOf(int current, int total) {
    return 'Jour $current sur $total';
  }

  @override
  String challengeDuoDaysProgress(int done, int total) {
    return '$done / $total jours';
  }

  @override
  String challengeDuoTodayLeft(int minutes) {
    return 'Encore $minutes min aujourd\'hui';
  }

  @override
  String get challengeDuoTodayDone => 'Objectif du jour atteint ✓';

  @override
  String get challengeDuoFinished => 'Défi terminé';

  @override
  String get challengeDuoSuccess => 'Défi réussi 🎉';

  @override
  String get challengeDuoProfilePending =>
      'Défi envoyé · en attente de réponse';

  @override
  String challengeDuoProfileActive(int done, int total) {
    return 'Défi en cours · $done / $total jours';
  }

  @override
  String get importPastReadsTitle => 'Tu as déjà des livres lus ailleurs ?';

  @override
  String get importPastReadsBody =>
      'Importe ton export Goodreads ou StoryGraph : tes livres rejoignent ta bibliothèque et tes stats, sans apparaître dans le feed de tes amis.';

  @override
  String get importPastReadsCta => 'Importer mes lectures';

  @override
  String get importPastReadsSettingsLabel =>
      'Importer depuis Goodreads / StoryGraph';

  @override
  String get dataSection => 'Mes données';

  @override
  String get bookSeriesTitle => 'Séries';

  @override
  String get bookSeriesEmptyTitle => 'Aucune série pour l\'instant';

  @override
  String get bookSeriesEmptyBody =>
      'Regroupe les tomes d\'une saga pour suivre ta progression et savoir quel tome lire ensuite. Ouvre un livre de ta bibliothèque et choisis « Ajouter à une série ».';

  @override
  String bookSeriesProgress(int read, int total) {
    return '$read/$total lus';
  }

  @override
  String bookSeriesVolume(String n) {
    return 'Tome $n';
  }

  @override
  String get bookSeriesNextVolume => 'Prochain tome';

  @override
  String bookSeriesStartVolume(String n) {
    return 'Commencer le tome $n';
  }

  @override
  String bookSeriesMissingVolume(String n) {
    return 'Tome $n · pas dans ta bibliothèque';
  }

  @override
  String bookSeriesNextMissing(String n) {
    return 'Le tome $n n\'est pas dans ta bibliothèque';
  }

  @override
  String get bookSeriesSuggestTitle => 'Ajouter à une série ?';

  @override
  String bookSeriesSuggestBody(String name, String n) {
    return '« $name » : on dirait le tome $n.';
  }

  @override
  String bookSeriesSuggestBodyNoName(String n) {
    return 'On dirait le tome $n d\'une série.';
  }

  @override
  String get bookSeriesAddCta => 'Ajouter à une série';

  @override
  String bookSeriesInSeries(String name, String n) {
    return '$name · Tome $n';
  }

  @override
  String get bookSeriesEdit => 'Modifier la série';

  @override
  String get bookSeriesSheetTitle => 'Ranger dans une série';

  @override
  String get bookSeriesNameLabel => 'Nom de la série';

  @override
  String get bookSeriesAuthorLabel => 'Auteur';

  @override
  String get bookSeriesVolumeLabel => 'Numéro du tome';

  @override
  String get bookSeriesTotalLabel => 'Nombre de tomes (facultatif)';

  @override
  String get bookSeriesYourSeries => 'Tes séries';

  @override
  String get bookSeriesNew => 'Nouvelle série';

  @override
  String get bookSeriesSave => 'Enregistrer';

  @override
  String get bookSeriesRemoveBook => 'Retirer de la série';

  @override
  String get bookSeriesDelete => 'Supprimer la série';

  @override
  String get bookSeriesDeleteConfirm =>
      'Tes livres restent dans ta bibliothèque ; seul le regroupement est supprimé.';

  @override
  String get bookSeriesCompleted => 'Série terminée';

  @override
  String get bookSeriesReminderTitle => 'Et si tu enchaînais ?';

  @override
  String bookSeriesReminderBody(String n, String name) {
    return 'Prêt pour le tome $n de $name ?';
  }

  @override
  String get bookSeriesInvalidVolume => 'Numéro de tome invalide';

  @override
  String get bookSeriesNameRequired => 'Donne un nom à la série';

  @override
  String get readingCalendarTitle => 'Calendrier de lecture';

  @override
  String get readingCalendarEntrySubtitle => 'Ton mois en couvertures';

  @override
  String get readingCalendarToday => 'Aujourd\'hui';

  @override
  String readingCalendarDaysRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours lus',
      one: '1 jour lu',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarBooksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get readingCalendarShelfTitle => 'L\'étagère du mois';

  @override
  String get readingCalendarEmptyMonth => 'Aucune lecture ce mois-ci';

  @override
  String get readingCalendarLoadError => 'Impossible de charger le calendrier';

  @override
  String get soloMode => '🧘 Mode solo';

  @override
  String get soloModeOn => 'Tu lis pour toi : rien n\'est publié';

  @override
  String get soloModeOff =>
      'Tes lectures peuvent apparaître dans le feed de tes amis';

  @override
  String get soloModeInfo =>
      'Ton profil reste privé, tu n\'apparais ni dans la recherche ni dans les suggestions, et tes lectures ne sont plus publiées dans le feed. Ta flamme et tes statistiques restent intactes. Tes amis actuels gardent l\'accès à tes statistiques.';

  @override
  String get soloModeEnabledSnack => 'Mode solo activé.';

  @override
  String get soloModeDisabledSnack =>
      'Mode solo désactivé. Ton profil reste privé : tu peux le changer dans les réglages.';

  @override
  String get badgeCatReadingTime => 'Temps de lecture';

  @override
  String get badgeCatHabit => 'Habitude de lecture';

  @override
  String get badgeCatGoals => 'Objectifs';

  @override
  String get badgeCatSocial => 'Social';

  @override
  String get badgeCatGenres => 'Exploration & Genres';

  @override
  String get badgeCatEngagement => 'Engagement';

  @override
  String get badgeCatAnimated => 'Badges animés';

  @override
  String get badgeCatSecret => 'Badges secrets';

  @override
  String get badgeCatStyle => 'Style & Personnalité';

  @override
  String get badgeCatMonthly => 'Challenges mensuels';

  @override
  String get badgeCatYearly => 'Année & Récap';

  @override
  String get badgeCatAnniversary => 'Anniversaire';

  @override
  String get badgeCatAnnualBooks => 'Livres annuels';

  @override
  String get badgeCatOccasion => 'Occasions spéciales';

  @override
  String get badgesHelpTitle => 'Comment ça marche ?';

  @override
  String get badgesHelpRead =>
      'Lisez des livres et complétez des sessions pour débloquer des badges';

  @override
  String get badgesHelpLocked =>
      'Les badges verrouillés montrent votre progression';

  @override
  String get badgesHelpPremium =>
      'Les badges Premium sont exclusifs aux abonnés';

  @override
  String get badgesHelpSecret =>
      'Les badges secrets ont des conditions cachées';

  @override
  String badgesUnlockedCount(int count) {
    return '$count badges débloqués';
  }

  @override
  String badgesOutOfTotal(int total) {
    return ' sur $total';
  }

  @override
  String get badgesPremiumTeaserTitle => 'Débloque des badges exclusifs';

  @override
  String get badgesPremiumTeaserSubtitle => 'Badges Premium + défis secrets';

  @override
  String get seePremium => 'Voir Premium';

  @override
  String get badgesFilterUnlocked => 'Débloqués';

  @override
  String get badgesEmptyUnlocked =>
      'Aucun badge débloqué pour le moment.\nContinuez à lire pour en débloquer !';

  @override
  String get badgesEmptyAllUnlocked =>
      'Tous les badges sont débloqués.\nFélicitations !';

  @override
  String get badgesEmptyNone => 'Aucun badge disponible.';

  @override
  String get badgeSecretHint =>
      'Condition cachée... Continuez à lire pour le découvrir !';

  @override
  String get badgeUnlockedLabel => 'Débloqué';

  @override
  String badgeUnlockedOn(String date) {
    return 'Le $date';
  }

  @override
  String get badgeUpgradeToUnlock => 'Passez à Premium pour débloquer';

  @override
  String pagesPerSessionValue(String count) {
    return '$count pages/session';
  }

  @override
  String secPerPageValue(int count) {
    return '$count sec/page';
  }

  @override
  String minPerPageValue(String count) {
    return '$count min/page';
  }

  @override
  String timeAgoWeeks(int weeks) {
    return 'il y a $weeks sem';
  }

  @override
  String get activityBookFinished => 'a terminé un livre';

  @override
  String get activityPreviousBookAdded => 'a ajouté un livre déjà lu';

  @override
  String get activityReadOnePage => 'a lu 1 page';

  @override
  String activityReadPages(int count) {
    return 'a lu $count pages';
  }

  @override
  String get activitySessionFinished => 'a terminé une session de lecture';

  @override
  String get shareDefaultBook => 'un livre';

  @override
  String shareByAuthor(String author) {
    return ' de $author';
  }

  @override
  String shareFinishedText(String title, String author, String url) {
    return 'Je viens de terminer \"$title\"$author ! 📚✨\n\n#Lecture #LexDay\n$url';
  }

  @override
  String shareReadPagesPrefix(int count) {
    return '$count pages de ';
  }

  @override
  String shareReadText(String pages, String title, String author, String url) {
    return 'Je viens de lire $pages\"$title\"$author 📖\n\n#Lecture #LexDay\n$url';
  }

  @override
  String get friendDefaultName => 'Un ami';

  @override
  String get previousReadTitle => 'Lecture précédente';

  @override
  String get previousReadAddedToLibrary => '· ajoutée à la bibliothèque';

  @override
  String get sessionDetailsTitle => 'Détails de la session';

  @override
  String get shareAchievement => 'Partager cette réussite';

  @override
  String dateAtTime(String date, String time) {
    return '$date à $time';
  }

  @override
  String get moreRewardsOne =>
      '+1 autre récompense débloquée — à retrouver dans ton profil';

  @override
  String moreRewardsMany(int count) {
    return '+$count autres récompenses débloquées — à retrouver dans ton profil';
  }

  @override
  String get thisBookFallback => 'ce livre';

  @override
  String museFinishedPrompt(String title, String author) {
    return 'Je viens de terminer \"$title\"$author. Qu\'est-ce que tu me conseillerais de lire ensuite ?';
  }

  @override
  String startedAtPageDuration(String page, String duration) {
    return 'Démarrée page $page · $duration';
  }

  @override
  String get iFinishedTheBook => 'J\'ai terminé le livre';

  @override
  String get congratsExclaim => 'Félicitations !';

  @override
  String consecutiveDaysOne(int days) {
    return '$days jour consécutif !';
  }

  @override
  String consecutiveDaysMany(int days) {
    return '$days jours consécutifs !';
  }

  @override
  String get statsKpiStreak => 'SÉRIE';

  @override
  String get statsKpiFinished => 'TERMINÉS';

  @override
  String get statsKpiReading => 'LECTURE';

  @override
  String get statsKpiPace => 'RYTHME';

  @override
  String get statsUnitDay => 'j';

  @override
  String get statsUnitBook => 'livre';

  @override
  String get statsUnitBooks => 'livres';

  @override
  String get statsUnitPagesPerSession => 'p./séance';

  @override
  String get statsAuthorsHeadlineOne => 'Une plume vous accompagne';

  @override
  String get statsAuthorsHeadlineTwo => 'Deux plumes vous accompagnent';

  @override
  String get statsAuthorsHeadlineThree => 'Trois plumes vous accompagnent';

  @override
  String get statsEyebrowPagesPerMonth => 'PAGES PAR MOIS';

  @override
  String get statsEyebrowCurrentRhythm => 'RYTHME — LIVRE EN COURS';

  @override
  String get statsEyebrowGenres => 'RÉPARTITION DES GENRES';

  @override
  String get statsEyebrowWhen => 'QUAND LISEZ-VOUS ?';

  @override
  String get statsHeadlineWeeklySlots =>
      'Vos rendez-vous favoris de la semaine';

  @override
  String get statsEyebrowAuthors => 'VOS AUTEURS';

  @override
  String statsBooksReadOne(int count) {
    return '$count livre lu';
  }

  @override
  String statsBooksReadMany(int count) {
    return '$count livres lus';
  }

  @override
  String get detailsTitle => 'Détails';

  @override
  String get goalsQtyTitle => 'Objectif de quantité';

  @override
  String get goalsQtySubtitle => 'Combien de livres veux-tu lire cette année ?';

  @override
  String get goalsRegTitle => 'Objectifs de régularité';

  @override
  String get goalsRegSubtitle =>
      'La constance est la clé. Choisis ce qui te motive.';

  @override
  String get goalsQualTitle => 'Objectifs de qualité';

  @override
  String get goalsQualSubtitle => 'Donne une intention à tes lectures.';

  @override
  String get goalsPreset6 => '6 livres par an';

  @override
  String get goalsPresetSoft => 'Soft / débutant';

  @override
  String goalsBooksPerYear(int count) {
    return '$count livres/an';
  }

  @override
  String get goalsPresetMonthly1 => '1 livre par mois';

  @override
  String get goalsPresetMonthly2 => '2 livres par mois';

  @override
  String get goalsPresetWeekly => '1 livre par semaine';

  @override
  String goalsTimeMinPerDay(int minutes) {
    return '~$minutes min/jour';
  }

  @override
  String get goalsTimeHourPerDay => '~1h/jour';

  @override
  String get goalsDaysPerWeekHeader => 'Jours de lecture par semaine';

  @override
  String goalsDaysCount(int count) {
    return '$count jours';
  }

  @override
  String get goalsFlowHeader => 'Maintenir un flow de';

  @override
  String get goalsMinutesHeader => 'Minutes de lecture par jour';

  @override
  String goalsMinutesCount(int count) {
    return '$count min';
  }

  @override
  String goalsSummaryDaysPerWeek(int count) {
    return 'Lire $count jours/semaine';
  }

  @override
  String goalsSummaryFlow(int count) {
    return 'Flow de $count jours';
  }

  @override
  String goalsSummaryMinutes(int count) {
    return '$count min/jour';
  }

  @override
  String get goalNonfiction => 'Livres de non-fiction';

  @override
  String get goalFiction => 'Romans';

  @override
  String get goalFinishStarted => 'Finir les livres commencés';

  @override
  String get goalDifferentGenres => 'Explorer différents genres';

  @override
  String get readingSessionTitle => 'Session de lecture';

  @override
  String get readingInProgressEllipsis => 'Lecture en cours...';

  @override
  String get startAReading => 'Commencer une lecture';

  @override
  String get myReadingSheet => 'Ma fiche de lecture';

  @override
  String aiAnalyzingAnnotations(int count) {
    return 'L\'IA analyse vos $count annotations...';
  }

  @override
  String get sheetMainThemes => 'Thèmes principaux';

  @override
  String get sheetThoughtProgression => 'Progression de pensée';

  @override
  String get sheetPersonalSynthesis => 'Synthèse personnelle';

  @override
  String get deleteAnnotationQuestion => 'Supprimer cette annotation ?';

  @override
  String fasterThanAverage(int percent) {
    return '+$percent% plus rapide';
  }

  @override
  String slowerThanAverage(int percent) {
    return '$percent% plus lent';
  }

  @override
  String pageAbbrev(int page) {
    return 'p.$page';
  }

  @override
  String sessionShareText(
    int pages,
    String title,
    String author,
    String duration,
    String url,
  ) {
    return 'Je viens de lire $pages pages de \"$title\"$author en $duration ! 📚\n\n#LexDay #Lecture\n$url';
  }

  @override
  String get groupCommentFallback => 'a laissé un commentaire';

  @override
  String get flowAutoProtectPremium =>
      'Ton flow sera protégé automatiquement, ou utilise le freeze manuel.';

  @override
  String get flowAutoProtectFree =>
      'Ton flow sera protégé automatiquement si tu ne lis pas aujourd\'hui.';

  @override
  String get flowLimitReachedPremium =>
      'Limite de jours consécutifs atteinte. Lis aujourd\'hui pour protéger ton flow !';

  @override
  String get flowLimitReachedFree =>
      'Auto-freezes épuisés ce mois. Lis aujourd\'hui pour protéger ton flow !';

  @override
  String flowFreezeInfoPremium(int max) {
    return 'Ton flow est protégé automatiquement si tu ne lis pas. Max $max jours consécutifs sans lire.';
  }

  @override
  String flowFreezeInfoFree(int max) {
    return '2 auto-freezes/mois. Max $max jour(s) consécutif(s) sans lire.';
  }

  @override
  String get notifChannelMonthly => 'Résumé mensuel';

  @override
  String get notifChannelMonthlyDesc =>
      'Notification mensuelle pour consulter ton résumé de lecture';

  @override
  String get notifChannelChallenge => 'Début de défi';

  @override
  String get notifChannelChallengeDesc =>
      'Notification quand un défi de club commence';

  @override
  String get notifChannelStale => 'Session en cours';

  @override
  String get notifChannelStaleDesc =>
      'Rappel quand une session de lecture est oubliée en arrière-plan';

  @override
  String get notifChannelReading => 'Rappels de lecture';

  @override
  String get notifChannelReadingDesc => 'Rappels quotidiens pour lire';

  @override
  String monthlyReadyTitle(String month) {
    return 'Ton résumé de $month est prêt !';
  }

  @override
  String get monthlyReadyBody =>
      'Découvre tes stats de lecture du mois dernier';

  @override
  String get readingReminderTitle => '📚 C\'est l\'heure de lire !';

  @override
  String get readingReminderBody =>
      'Prends quelques minutes pour avancer dans ton livre';

  @override
  String get goalLabelBooksPerYear => 'Livres par an';

  @override
  String get goalLabelDaysPerWeek => 'Jours de lecture / semaine';

  @override
  String get goalLabelStreakTarget => 'Flow cible';

  @override
  String get goalLabelMinutesPerDay => 'Minutes de lecture / jour';

  @override
  String get goalLabelDifferentGenres => 'Genres différents';

  @override
  String goalUnitBooks(int count) {
    return '$count livres';
  }

  @override
  String goalUnitDaysPerWeek(int count) {
    return '$count jours/sem';
  }

  @override
  String goalUnitNovels(int count) {
    return '$count romans';
  }

  @override
  String goalUnitGenres(int count) {
    return '$count genres';
  }

  @override
  String get goalUnitAll => 'Tous';

  @override
  String suggReasonFriendReads(String name) {
    return '$name lit ce livre';
  }

  @override
  String suggReasonFriendsReading(int count) {
    return '$count de tes amis lisent ce livre';
  }

  @override
  String get suggReasonPopularFriends => 'Populaire chez tes amis';

  @override
  String get suggReasonSameAuthor => 'Du même auteur que ton dernier livre';

  @override
  String suggReasonLiked(String title) {
    return 'Suggéré car tu as aimé \"$title\"';
  }

  @override
  String suggReasonUsersAdded(int count) {
    return '$count lecteurs ont ajouté ce livre';
  }

  @override
  String suggReasonGenre(String genre) {
    return 'Parce que tu aimes le genre $genre';
  }

  @override
  String get suggReasonAI => 'Recommandé par l\'IA';

  @override
  String wrpFinalSummary(int books, int hours, int sessions) {
    return 'Une année exceptionnelle.\n$books livres. $hours heures. $sessions sessions.';
  }

  @override
  String get wrpLabelFlow => 'flow';

  @override
  String wrpShareMyWrapped(int year) {
    return 'Partager mon Wrapped $year';
  }

  @override
  String wrpShareText(int year, String time, int books, int flow, int rank) {
    return 'Mon Wrapped $year sur LexDay :\n$time de lecture\n$books livres terminés\n$flow jours de flow !\nTop $rank% des lecteurs';
  }

  @override
  String get wrpCopied => 'Copié dans le presse-papier !';

  @override
  String wrpBravo(String name) {
    return 'Bravo $name';
  }

  @override
  String get wrpReaderProfile => 'Ton profil de lecteur';

  @override
  String wrpNightPeak(int percent, String hour) {
    return '$percent% de tes sessions après 21h\nTon heure de pointe : $hour';
  }

  @override
  String get wrpActiveDays => 'Jours actifs';

  @override
  String get wrpOutOf365 => 'sur 365';

  @override
  String get wrpBestFlow => 'Meilleur flow';

  @override
  String get wrpSessionRecord => 'Record session';

  @override
  String get wrpSessionsLabel => 'Sessions';

  @override
  String wrpAvgMinutes(int minutes) {
    return '$minutes min en moyenne';
  }

  @override
  String get wrpAmongCommunity => 'Parmi la communauté LexDay';

  @override
  String get wrpMostDevoted => 'des lecteurs les plus assidus';

  @override
  String get wrpMetricReadingTime => 'Temps de lecture';

  @override
  String get wrpMetricBooksFinished => 'Livres terminés';

  @override
  String get wrpMetricLongestFlow => 'Flow le plus long';

  @override
  String get wrpMetricNightSessions => 'Sessions de nuit';

  @override
  String wrpHumanizedHours(int hours) {
    return 'Soit $hours heures de lecture pure';
  }

  @override
  String wrpHumanizedDays(int days, int hours) {
    return 'Soit $days jours et $hours heures de lecture pure';
  }

  @override
  String get annivNewBadge => 'Tu as un nouveau badge !';

  @override
  String get annivTapToDiscover => 'Appuie pour le découvrir';

  @override
  String get annivDiscover => 'Découvrir ✨';

  @override
  String get annivBookRead => 'livre lu';

  @override
  String get annivBooksRead => 'livres lus';

  @override
  String get annivHoursReading => 'h de lecture';

  @override
  String get annivConsecutiveDay => 'jour consécutif';

  @override
  String get annivConsecutiveDaysMax => 'jours consécutifs max';

  @override
  String get annivComment => 'commentaire';

  @override
  String get annivComments => 'commentaires';

  @override
  String annivYearsOneShare(String icon, String url) {
    return '1 an sur LexDay ! $icon #LexDay\n$url';
  }

  @override
  String annivYearsManyShare(int years, String icon, String url) {
    return '$years ans sur LexDay ! $icon #LexDay\n$url';
  }

  @override
  String wrpShareMonthly(String month) {
    return 'Partager mon Wrapped $month';
  }

  @override
  String wrpMonthWas(String month) {
    return '$month a été\n';
  }

  @override
  String get wrpGreatMonth => 'un super mois';

  @override
  String get wrpQuietMonth => 'un mois tranquille';

  @override
  String get notifYourReading => 'votre lecture';

  @override
  String get notifYourClub => 'votre club';

  @override
  String notifLiked(String name, String title) {
    return '$name a aimé votre lecture de $title';
  }

  @override
  String notifCommented(String name, String title) {
    return '$name a commenté votre lecture de $title';
  }

  @override
  String notifReplied(String name, String title) {
    return '$name a répondu à votre commentaire sur $title';
  }

  @override
  String notifFriendRequest(String name) {
    return '$name vous a envoyé une demande d\'ami';
  }

  @override
  String notifGroupJoin(String name, String group) {
    return '$name souhaite rejoindre $group';
  }

  @override
  String wrpPeriodSameMonth(int start, int end, String month) {
    return 'Du $start au $end $month';
  }

  @override
  String wrpPeriodTwoMonths(
    int startDay,
    String startMonth,
    int endDay,
    String endMonth,
  ) {
    return 'Du $startDay $startMonth au $endDay $endMonth';
  }

  @override
  String wrpMilestoneFlow(int days) {
    return 'Flow de $days jours consécutifs';
  }

  @override
  String wrpMilestoneMarathon(String duration) {
    return 'Session marathon de $duration';
  }

  @override
  String wrpMilestoneBestMonth(int count) {
    return 'Mois le plus productif — $count livres';
  }

  @override
  String get unstableConnectionRetry =>
      'Connexion instable, réessaie dans un instant.';

  @override
  String loadingErrorWithMessage(String message) {
    return 'Erreur lors du chargement: $message';
  }

  @override
  String get pymkEmptyTitle => 'Aucune suggestion pour l\'instant';

  @override
  String get pymkEmptyBody =>
      'Lis quelques livres, rejoins un club ou ajoute des amis pour qu\'on puisse te suggérer des lecteurs avec des affinités.';

  @override
  String get pymkMutualFriendsOne => '1 ami en commun';

  @override
  String pymkMutualFriendsMany(int count) {
    return '$count amis en commun';
  }

  @override
  String get pymkCommonBooksOne => '1 livre en commun';

  @override
  String pymkCommonBooksMany(int count) {
    return '$count livres en commun';
  }

  @override
  String get pymkSameClub => 'Membre du même club';

  @override
  String pymkCommonClubs(int count) {
    return '$count clubs en commun';
  }

  @override
  String get pymkSameGenre => 'Même genre préféré';

  @override
  String pymkCommonGenres(int count) {
    return '$count genres en commun';
  }

  @override
  String get splashTagline => 'UNE PAGE. CHAQUE JOUR.';

  @override
  String get motivatedReader => 'Lecteur motivé';

  @override
  String motivatedSince(String duration) {
    return 'Lecteur motivé depuis $duration';
  }

  @override
  String get durDaysOne => '1 jour';

  @override
  String durDaysMany(int count) {
    return '$count jours';
  }

  @override
  String get durWeeksOne => '1 semaine';

  @override
  String durWeeksMany(int count) {
    return '$count semaines';
  }

  @override
  String durMonths(int count) {
    return '$count mois';
  }

  @override
  String get durYearsOne => '1 an';

  @override
  String durYearsMany(int count) {
    return '$count ans';
  }

  @override
  String durAnd(String a, String b) {
    return '$a et $b';
  }

  @override
  String get flowStatusUnlimited => 'Auto-freeze illimité';

  @override
  String flowStatusLimitDays(int max) {
    return 'Limite de $max jours consécutifs atteinte';
  }

  @override
  String flowStatusRemaining(int count) {
    return '$count auto-freeze(s) restant(s) ce mois';
  }

  @override
  String flowStatusExhausted(int days) {
    return 'Auto-freezes épuisés (renouvellement dans $days j)';
  }

  @override
  String get flowStatusLimitReached => 'Limite de jours consécutifs atteinte';

  @override
  String get suggTypeSameAuthor => 'Du même auteur';

  @override
  String get suggTypeSimilarGenre => 'Genre similaire';

  @override
  String get suggTypeRecommended => 'Recommandé';

  @override
  String get suggTypeTrending => 'Tendance';

  @override
  String get oneDay => '1 jour';

  @override
  String sharePagesMinutes(int pages, String minutes) {
    return '$pages pages · $minutes min';
  }

  @override
  String get communityCatFlow => 'Flow de lecture';

  @override
  String get badgeShareFollow => 'Suis ma lecture sur lexday.app';

  @override
  String get badgeUnlockedBanner => 'BADGE DÉBLOQUÉ';

  @override
  String badgeRemainingOne(String unit) {
    return 'Plus qu\'1 $unit';
  }

  @override
  String badgeRemainingMany(int count, String unit) {
    return 'Plus que $count $unit';
  }

  @override
  String badgeNearHoursMinutes(int hours, String minutes) {
    return 'Encore ${hours}h$minutes';
  }

  @override
  String badgeNearHours(int hours) {
    return 'Encore ${hours}h';
  }

  @override
  String badgeNearMinutes(int minutes) {
    return 'Encore $minutes min';
  }

  @override
  String badgeShareText(String name, String url) {
    return 'Je viens de débloquer le badge \"$name\" 🏆 #LexDay\n$url';
  }

  @override
  String get shareOn => 'Partager sur';

  @override
  String get flowCannotFreezeFuture => 'Impossible de geler une date future';

  @override
  String genericErrorOccurred(String message) {
    return 'Une erreur est survenue: $message';
  }

  @override
  String get reminderChannelFirstSession => 'Rappel de première lecture';

  @override
  String get reminderChannelFirstSessionDesc =>
      'Un seul rappel pour lancer ta première session de lecture';

  @override
  String get reminderChannelNextVolume => 'Tome suivant';

  @override
  String get reminderChannelNextVolumeDesc =>
      'Rappel pour enchaîner sur le tome suivant d\'une série';

  @override
  String pageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get saveError => 'Erreur lors de la sauvegarde';

  @override
  String get anniv1Name => 'Première Bougie 🌱';

  @override
  String get anniv2Name => 'Lecteur Fidèle 📖';

  @override
  String get anniv3Name => 'Sage des Pages 🦉';

  @override
  String get anniv4Name => 'Étoile Littéraire ✨';

  @override
  String get anniv5Name => 'Légende Vivante 👑';

  @override
  String get anniv1Desc =>
      'Tu as planté la graine. Un an de lectures partagées, de sessions inspirantes et de découvertes.';

  @override
  String get anniv2Desc =>
      'Deux ans déjà ! Ta passion pour la lecture ne faiblit pas. Tu fais partie des piliers de la communauté.';

  @override
  String get anniv3Desc =>
      'Trois ans de sagesse littéraire. Ton parcours inspire les nouveaux lecteurs qui rejoignent l\'aventure.';

  @override
  String get anniv4Desc =>
      'Quatre ans d\'étoiles dans les yeux. Ta constance est remarquable, tu brilles dans la galaxie LexDay.';

  @override
  String get anniv5Desc =>
      'Cinq ans. Tu es une légende. Les livres t\'ont transformé et tu as transformé cette communauté.';

  @override
  String get anniversaryYearSingular => 'AN';

  @override
  String get anniversaryYearPlural => 'ANS';

  @override
  String get themeSageName => 'Sage';

  @override
  String get themeInkName => 'Encre';

  @override
  String get themeTerraName => 'Terra';

  @override
  String get themeLavenderName => 'Lavande';

  @override
  String get themeForestName => 'Forêt';

  @override
  String get themeDawnName => 'Aube';

  @override
  String get themeSageDesc => 'Lecture cosy, défaut LexDay';

  @override
  String get themeInkDesc => 'Bibliothèque classique';

  @override
  String get themeTerraDesc => 'Lecture café, automnal';

  @override
  String get themeLavenderDesc => 'Doux, romanesque';

  @override
  String get themeForestDesc => 'Nature, contemplatif';

  @override
  String get themeDawnDesc => 'Vibrant, moderne';

  @override
  String rsTitleByAuthor(String title, String author) {
    return '$title de $author';
  }

  @override
  String rsShareHeader(String book) {
    return '📖 Ma fiche de lecture de $book';
  }

  @override
  String rsAnnotationsAnalyzed(int count) {
    return '$count annotations analysées par l\'IA';
  }

  @override
  String rsThemesLine(String themes) {
    return 'Thèmes : $themes';
  }

  @override
  String rsSheetHeading(String book) {
    return 'FICHE DE LECTURE — $book';
  }

  @override
  String get rsTakeaways => 'IDÉES À RETENIR';

  @override
  String get rsMainThemes => 'THÈMES PRINCIPAUX';

  @override
  String get rsQuotes => 'CITATIONS NOTABLES';

  @override
  String get rsQuestions => 'QUESTIONS OUVERTES';

  @override
  String get rsProgression => 'PROGRESSION DE PENSÉE';

  @override
  String get rsSynthesis => 'SYNTHÈSE PERSONNELLE';

  @override
  String rsGeneratedBy(String url) {
    return 'Généré par LexDay — $url';
  }

  @override
  String get rsCopied => 'Fiche copiée dans le presse-papier';

  @override
  String get recapCardTitle => 'Garde une trace de ce livre';

  @override
  String get recapCardBody =>
      'Réponds à 3 questions, à l\'écrit ou à la voix. Muse en fait ta fiche et te rappelle l\'essentiel plus tard.';

  @override
  String get recapFirstFree => 'Première fiche offerte';

  @override
  String get recapStart => 'Créer ma fiche';

  @override
  String get recapView => 'Voir ma fiche';

  @override
  String get recapQuestion1 =>
      'Si tu racontais ce livre à un ami, tu dirais quoi ?';

  @override
  String get recapQuestion2 =>
      'Quel moment ou quelle idée t\'a le plus marqué ?';

  @override
  String get recapQuestion3 => 'Qu\'est-ce que tu aimerais ne pas oublier ?';

  @override
  String get recapAnswerHint => 'Quelques phrases suffisent';

  @override
  String get recapDictate => 'Répondre à la voix';

  @override
  String get recapStopDictation => 'Arrêter';

  @override
  String get recapNext => 'Suivant';

  @override
  String get recapSkip => 'Passer';

  @override
  String get recapBack => 'Retour';

  @override
  String get recapGenerating => 'Muse rédige ta fiche…';

  @override
  String get recapTooShort =>
      'Dis-en un peu plus : une phrase ou deux suffisent.';

  @override
  String get recapError =>
      'La fiche n\'a pas pu être créée. Tes réponses sont conservées, réessaie.';

  @override
  String get recapVoiceError =>
      'La dictée n\'a pas fonctionné. Réessaie ou écris ta réponse.';

  @override
  String get recapEditAnswers => 'Modifier mes réponses';

  @override
  String get recapReminderToggle => 'Me rappeler l\'essentiel';

  @override
  String get recapReminderDetail => 'Dans une semaine, puis dans un mois';

  @override
  String get recapReminderDenied =>
      'Autorise les notifications de LexDay dans les réglages du téléphone.';

  @override
  String recapReminderTitle(String title) {
    return 'Tu te souviens de « $title » ?';
  }

  @override
  String get reminderChannelBookRecap => 'Rappels de tes fiches';

  @override
  String get reminderChannelBookRecapDesc =>
      'L\'essentiel d\'un livre terminé, une semaine et un mois après';

  @override
  String get sheetQuotes => 'Citations marquantes';

  @override
  String get ffFreeReadingSheet => '1 offerte';

  @override
  String get storyRecallCardTitle => 'Où j\'en étais ?';

  @override
  String get storyRecallCardBody =>
      'Muse te rappelle l\'histoire et les personnages jusqu\'à ta page, sans spoiler.';

  @override
  String storyRecallFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rappels offerts',
      one: '1 rappel offert',
    );
    return '$_temp0';
  }

  @override
  String get storyRecallStart => 'Me rafraîchir la mémoire';

  @override
  String get storyRecallPageLabel => 'Tu en es à quelle page ?';

  @override
  String get storyRecallTotalLabel => 'Nombre de pages du livre';

  @override
  String get storyRecallPageInvalid => 'Vérifie le numéro de page.';

  @override
  String get storyRecallLoading => 'Muse relit l\'histoire jusqu\'à ta page…';

  @override
  String get storyRecallLoadingDetail =>
      'La première fois pour un livre, compte jusqu\'à une minute.';

  @override
  String get storyRecallLatest => 'Dernièrement';

  @override
  String get storyRecallEarlier => 'Avant ça';

  @override
  String get storyRecallCharacters => 'C\'est qui, déjà ?';

  @override
  String get storyRecallSearch => 'Cherche un personnage';

  @override
  String get storyRecallNoCharacter =>
      'Je n\'ai pas ce nom dans ce que tu as lu jusqu\'ici.';

  @override
  String get storyRecallUnknownTitle => 'Je ne connais pas assez ce livre';

  @override
  String get storyRecallUnknownBody =>
      'Plutôt que d\'inventer ou de te gâcher la suite, je préfère ne rien te dire. Ce rappel n\'est pas décompté.';

  @override
  String get storyRecallEarlyTitle => 'Tu es encore au tout début';

  @override
  String get storyRecallEarlyBody =>
      'Reviens après quelques chapitres, j\'aurai de quoi te rafraîchir la mémoire. Ce rappel n\'est pas décompté.';

  @override
  String get storyRecallError =>
      'Le rappel n\'a pas pu être préparé. Réessaie dans un instant.';

  @override
  String get storyRecallLimit =>
      'Tu as demandé beaucoup de nouveaux livres aujourd\'hui. Réessaie demain.';

  @override
  String get storyRecallDisclaimer =>
      'Muse s\'appuie sur des résumés trouvés en ligne et peut se tromper. Elle s\'arrête un peu avant ta page.';

  @override
  String get storyRecallChangePage => 'Changer de page';

  @override
  String storyRecallUpToPage(int page) {
    return 'Jusqu\'à la page $page';
  }

  @override
  String get ffTitleStoryRecall => 'Où j\'en étais ?';

  @override
  String get ffDescStoryRecall =>
      'Reprends un livre avec un rappel de l\'histoire jusqu\'à ta page, sans spoiler';

  @override
  String get ffFreeStoryRecall => '2 offerts';

  @override
  String get ffPremStoryRecall => 'Illimité';

  @override
  String get ambienceTitle => 'Ambiance de lecture';

  @override
  String get ambienceNone => 'Aucun son';

  @override
  String get ambienceRain => 'Pluie';

  @override
  String get ambienceFireplace => 'Feu de cheminée';

  @override
  String get ambienceCafe => 'Café';

  @override
  String get ambienceStream => 'Ruisseau';

  @override
  String get ambienceSummerNight => 'Nuit d\'été';

  @override
  String get ambiencePreviewHint => 'Extrait de 20 secondes';

  @override
  String get ambienceUnlock => 'Débloquer';

  @override
  String get ambienceSleepTitle => 'S\'arrête en douceur';

  @override
  String get ambienceSleepSession => 'Fin de session';

  @override
  String ambienceSleepMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get ambienceCredit =>
      'Pluie : « rain ambience » par alex36917 (freesound.org), CC BY 4.0, son modifié.';

  @override
  String get ffTitleAmbience => 'Ambiances de lecture';

  @override
  String get ffDescAmbience =>
      'Lis avec un feu de cheminée, un café, un ruisseau ou une nuit d\'été en fond sonore';

  @override
  String get ffFreeAmbience => 'Pluie';

  @override
  String get ffPremAmbience => '5 ambiances';

  @override
  String badgeUnlockedBy(String name) {
    return 'Débloqué par $name';
  }

  @override
  String get badgeReactPrompt => 'Réagis à ce badge';

  @override
  String badgeReactedNotif(String name, String badge) {
    return '$name a réagi à ton badge « $badge »';
  }

  @override
  String get badgeDescriptionError =>
      'La description n\'a pas pu être chargée.';

  @override
  String get onboardingSearchByTitleOrAuthor =>
      'Ou recherche par titre ou auteur';

  @override
  String get onboardingNoResultHint =>
      'Vérifie l\'orthographe, ou essaie avec le titre du livre.';

  @override
  String get bookNotFoundAddManually =>
      'Livre introuvable ? Ajoute-le à la main';

  @override
  String get googleSignInInterrupted =>
      'La connexion Google n\'a pas abouti. Réessaie, ou crée ton compte avec ton email.';

  @override
  String get googleSignInFailed =>
      'Impossible de se connecter avec Google. Réessaie, ou utilise ton email.';

  @override
  String get googleSignInNetworkError =>
      'Pas de connexion internet. Vérifie ton réseau et réessaie.';

  @override
  String get orSignUpWithEmail => 'ou avec ton email';

  @override
  String get clubDiscussions => 'Discussions';

  @override
  String get clubDiscussBook => 'Discuter';

  @override
  String get clubNewDiscussion => 'Parler d\'un livre';

  @override
  String get clubDiscussionsEmpty =>
      'Lance la première discussion : choisis un livre et dis ce que tu en penses.';

  @override
  String get clubChooseCurrentBook => 'Choisir un livre';

  @override
  String get clubChangeCurrentBook => 'Changer';

  @override
  String get clubRemoveCurrentBook => 'Retirer';

  @override
  String clubMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '1 message',
      zero: 'Aucun message',
    );
    return '$_temp0';
  }

  @override
  String get clubMessageHint => 'Ton avis, une question…';

  @override
  String get clubNoMessagesTitle => 'Personne n\'a encore parlé de ce livre';

  @override
  String get clubNoMessagesHint =>
      'Une question ou une première impression suffit pour lancer la discussion.';

  @override
  String get clubSpoilerMark => 'Contient un spoiler';

  @override
  String clubSpoilerUpTo(int page) {
    return 'Spoiler jusqu\'à la page $page';
  }

  @override
  String clubSpoilerHidden(int page) {
    return 'Spoiler : parle de la page $page. Touche pour lire quand même.';
  }

  @override
  String get clubSpoilerMaskedShort => 'Message masqué (spoiler)';

  @override
  String get clubSpoilerPageTitle => 'Jusqu\'à quelle page ?';

  @override
  String get clubSpoilerPageHelp =>
      'Ton message sera masqué pour ceux qui n\'ont pas encore lu cette page.';

  @override
  String get clubPageLabel => 'Page';

  @override
  String get clubMessageNotPublished => 'Non publié';

  @override
  String get clubMessageError => 'Impossible d\'envoyer le message. Réessaie.';

  @override
  String get clubMessageDelete => 'Supprimer le message';

  @override
  String get clubMessageReport => 'Signaler le message';

  @override
  String get clubJoinToTalk =>
      'Rejoins le club pour participer à la discussion.';

  @override
  String get clubPublicNotice =>
      'Club public : tous les lecteurs peuvent lire cette discussion.';

  @override
  String get clubLoadOlder => 'Voir les messages plus anciens';

  @override
  String get clubDiscussionLoadError => 'Impossible de charger la discussion.';

  @override
  String get clubRetry => 'Réessayer';

  @override
  String clubInvitedYou(String club, String name) {
    return '$name t\'invite à rejoindre « $club »';
  }

  @override
  String get clubInvitationDecline => 'Refuser';

  @override
  String clubTalkedAbout(String club, String name, String title) {
    return '$name parle de « $title » dans $club';
  }

  @override
  String clubRepliedToYou(String name, String title) {
    return '$name t\'a répondu à propos de « $title »';
  }
}
