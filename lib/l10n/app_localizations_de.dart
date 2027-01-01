// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navFeed => 'Feed';

  @override
  String get navLibrary => 'Bibliothek';

  @override
  String get navMuse => 'Muse';

  @override
  String get navClub => 'Club';

  @override
  String get navProfile => 'Mein Bereich';

  @override
  String get tutorialDashboardTitle => 'Dein Tagesüberblick';

  @override
  String get tutorialDashboardDescription =>
      'Deine Serie, die Minuten von heute und die Seiten dieser Woche – alles auf einen Blick, um deine Fortschritte zu verfolgen.';

  @override
  String get tutorialFeedTitle => 'Dein Feed';

  @override
  String get tutorialFeedDescription =>
      'Hier findest du die Aktivität deiner Freunde, Trends und deine aktuellen Lektüren.';

  @override
  String get tutorialMuseTitle => 'Muse, dein KI-Coach';

  @override
  String get tutorialMuseDescription =>
      'Chatte mit Muse für Empfehlungen, Zusammenfassungen oder um über deine Lektüre zu sprechen.';

  @override
  String get tutorialFabTitle => 'Starte eine Lesesession';

  @override
  String get tutorialFabDescription =>
      'Tippe hier, um eine Session zu einem Buch zu starten – wir stoppen die Zeit für dich.';

  @override
  String get tutorialProfileTitle => 'Dein Bereich';

  @override
  String get tutorialProfileDescription =>
      'Deine Statistiken, Badges, Ziele und Einstellungen findest du hier.';

  @override
  String get tutorialNext => 'Weiter';

  @override
  String get tutorialDone => 'Fertig';

  @override
  String get tutorialSkip => 'Überspringen';

  @override
  String get kindleSyncedAutomatically => 'Kindle automatisch synchronisiert';

  @override
  String get kindleSessionExpired =>
      'Deine Kindle-Verbindung ist abgelaufen. Melde dich erneut an, um weiter zu synchronisieren.';

  @override
  String get kindleReconnect => 'Erneut verbinden';

  @override
  String get kindleStopSyncing => 'Nicht mehr synchronisieren';

  @override
  String get kindleSyncDisabled =>
      'Kindle-Synchronisierung deaktiviert. Du kannst sie in den Einstellungen wieder aktivieren.';

  @override
  String get sessionSourceKindle => 'Auf Kindle gelesen · geschätzte Dauer';

  @override
  String kindleSessionsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kindle-Lektüren hinzugefügt',
      one: 'Deine Kindle-Lektüre wurde hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get enterEmailToReset =>
      'Gib deine E-Mail-Adresse ein, um das Passwort zurückzusetzen';

  @override
  String get emailSentCheckInbox => 'E-Mail gesendet, schau in dein Postfach.';

  @override
  String get errorSendingEmail => 'Fehler beim Senden der E-Mail';

  @override
  String tooManyAttemptsRetryIn(int seconds) {
    return 'Zu viele Versuche. Versuche es in $seconds s erneut';
  }

  @override
  String get emailAndPasswordRequired => 'E-Mail und Passwort erforderlich';

  @override
  String get loginFailed => 'Anmeldung fehlgeschlagen';

  @override
  String get unknownError => 'Unbekannter Fehler';

  @override
  String get errorSignInApple => 'Fehler bei der Anmeldung mit Apple';

  @override
  String get errorSignInGoogle => 'Fehler bei der Anmeldung mit Google';

  @override
  String get welcomeBack => 'Willkommen zurück,';

  @override
  String get reader => 'Leser:in.';

  @override
  String get email => 'E-MAIL';

  @override
  String get emailLower => 'E-Mail';

  @override
  String get password => 'PASSWORT';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get continueReading => 'Weiterlesen';

  @override
  String get or => 'oder';

  @override
  String get newToLexDay => 'Neu bei LexDay? ';

  @override
  String get createAnAccount => 'Konto erstellen';

  @override
  String get continueWithoutAccount => 'Ohne Konto fortfahren';

  @override
  String get guestModeBannerTitle => 'Gastmodus';

  @override
  String get guestModeBannerSubtitle =>
      'Erstelle ein Konto, um alle Funktionen zu nutzen.';

  @override
  String get guestRequireAccountTitle => 'Erstelle ein kostenloses Konto';

  @override
  String get sessionExpiredReconnect =>
      'Deine Sitzung ist abgelaufen. Melde dich erneut an, um fortzufahren.';

  @override
  String get guestRequireAccountSubtitle =>
      'Für diese Aktion brauchst du ein LexDay-Konto. Erstelle in wenigen Sekunden deins, um fortzufahren.';

  @override
  String get guestSignUpCta => 'Konto erstellen';

  @override
  String get guestSignInCta => 'Ich habe schon ein Konto';

  @override
  String get guestCancelCta => 'Später';

  @override
  String get emailAlreadyUsed => 'E-Mail bereits verwendet';

  @override
  String get emailAlreadyUsedMessage =>
      'Diese E-Mail-Adresse ist bereits mit einem bestehenden Konto verknüpft. Möchtest du dein Passwort zurücksetzen?';

  @override
  String get back => 'Zurück';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get resetEmailSent =>
      'E-Mail zum Zurücksetzen gesendet. Schau in dein Postfach.';

  @override
  String get passwordMin8Chars =>
      'Das Passwort muss mindestens 8 Zeichen lang sein';

  @override
  String get passwordRequirements =>
      'Das Passwort muss Groß- und Kleinbuchstaben sowie eine Ziffer enthalten';

  @override
  String get resetNewPasswordTitle => 'Neues Passwort';

  @override
  String get resetNewPasswordHeading => 'Wähle ein neues Passwort';

  @override
  String get resetNewPasswordSubtitle => 'Gib unten dein neues Passwort ein.';

  @override
  String get newPasswordLabel => 'Neues Passwort';

  @override
  String get confirmPasswordLabel => 'Passwort bestätigen';

  @override
  String get passwordsDoNotMatch => 'Die Passwörter stimmen nicht überein';

  @override
  String get updatePasswordButton => 'Passwort aktualisieren';

  @override
  String get passwordUpdatedSuccess => 'Passwort aktualisiert.';

  @override
  String get mustAcceptTerms => 'Du musst die Nutzungsbedingungen akzeptieren';

  @override
  String get accountCreatedCheckEmail =>
      'Konto erstellt, schau in deine E-Mails.';

  @override
  String get createAccountTitle => 'Konto erstellen';

  @override
  String get joinLexDay => 'Werde Teil von LexDay';

  @override
  String get enterInfoToStart =>
      'Gib deine Daten ein, um mit dem Lesen zu beginnen';

  @override
  String get name => 'Name';

  @override
  String get yourName => 'Dein Name';

  @override
  String get yourEmail => 'deine.email@mail.com';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get alreadyHaveAccount => 'Schon ein Konto? Anmelden';

  @override
  String get legalNotices => 'Impressum';

  @override
  String get emailSent => 'E-Mail gesendet';

  @override
  String get checkYourEmail => 'Schau in dein Postfach';

  @override
  String get confirmEmailSent =>
      'Wir haben dir einen Link zur Bestätigung deiner E-Mail-Adresse geschickt.';

  @override
  String confirmEmailSentTo(String email) {
    return 'Wir haben einen Link an $email gesendet. Klicke darauf, um dein Konto zu aktivieren.';
  }

  @override
  String get iConfirmedMyEmail => 'Ich habe meine E-Mail bestätigt';

  @override
  String get resendConfirmationEmail => 'Bestätigungs-E-Mail erneut senden';

  @override
  String resendConfirmationCooldown(int seconds) {
    return 'Versuche es in $seconds s erneut';
  }

  @override
  String get resendConfirmationSent =>
      'Bestätigungs-E-Mail erneut gesendet. Schau in dein Postfach.';

  @override
  String resendConfirmationError(String message) {
    return 'E-Mail konnte nicht erneut gesendet werden: $message';
  }

  @override
  String get emailNotConfirmedTitle => 'E-Mail nicht bestätigt';

  @override
  String get emailNotConfirmedMessage =>
      'Dein Konto ist noch nicht aktiviert. Klicke auf den Link in der E-Mail oder fordere einen neuen an.';

  @override
  String get suggestionsForYou => 'Vorschläge für dich';

  @override
  String bookAddedToLibrary(String title) {
    return '$title wurde deiner Bibliothek hinzugefügt';
  }

  @override
  String get errorAddingBook => 'Fehler beim Hinzufügen des Buchs';

  @override
  String get recentSessions => 'Letzte Sessions';

  @override
  String get recentBadges => 'Letzte Badges';

  @override
  String get friendsActivity => 'Aktivität deiner Freunde';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get friendsNotReadToday =>
      'Deine Freunde haben heute noch nicht gelesen';

  @override
  String get noActivityYet => 'Noch keine Aktivität';

  @override
  String get addFriendsToSeeActivity =>
      'Füge Freunde hinzu, um zu sehen, was sie lesen!';

  @override
  String get shareInviteText =>
      '📖 Lies mit mir auf LexDay!\n\nWas liest du gerade? 👀\nhttps://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String errorGeneric(String message) {
    return 'Fehler: $message';
  }

  @override
  String get myLibrary => 'Meine Bibliothek';

  @override
  String get refreshTooltip => 'Aktualisieren';

  @override
  String get searchBook => 'Buch suchen...';

  @override
  String get statusLabel => 'Status';

  @override
  String get genreLabel => 'Genre';

  @override
  String get noBooksInLibrary => 'Keine Bücher in deiner Bibliothek';

  @override
  String get scanOrSyncBooks =>
      'Scanne ein Cover oder synchronisiere deine Kindle-Bücher';

  @override
  String authorFoundForBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bücher',
      one: 'Buch',
    );
    return 'Autor für $count $_temp0 gefunden';
  }

  @override
  String get noAuthorFound => 'Kein Autor gefunden';

  @override
  String get errorSearchingAuthors => 'Fehler bei der Autorensuche';

  @override
  String get searchingInProgress => 'Suche läuft...';

  @override
  String get searchMissingAuthors => 'Fehlende Autoren suchen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get profileSection => 'Profil';

  @override
  String get editName => '✏️ Namen ändern';

  @override
  String get uploadingPhoto => '📸 Wird hochgeladen...';

  @override
  String get changeProfilePicture => '📸 Profilbild ändern';

  @override
  String get subscriptionSection => 'Abo';

  @override
  String get upgradeToPremium => 'Auf Premium upgraden';

  @override
  String get freeTrial => 'Gratis-Testphase';

  @override
  String freeTrialUntil(String date) {
    return 'Gratis-Testphase (bis $date)';
  }

  @override
  String get premiumActive => 'Premium aktiv';

  @override
  String premiumActiveUntil(String date) {
    return 'Premium aktiv (bis $date)';
  }

  @override
  String get manageSubscriptionTitle => 'Mein Abo verwalten';

  @override
  String manageSubscriptionButton(String store) {
    return 'In $store verwalten';
  }

  @override
  String manageSubscriptionHint(String store) {
    return 'Um dein Abo zu ändern oder zu kündigen, öffne die Abo-Verwaltung von $store. Die Kündigung wird zum Ende des laufenden Zeitraums wirksam.';
  }

  @override
  String get subPlanLabel => 'Tarif';

  @override
  String get subPriceLabel => 'Preis';

  @override
  String get subStartDateLabel => 'Abonniert seit';

  @override
  String get subNextRenewalLabel => 'Nächste Verlängerung';

  @override
  String get subEndsOnLabel => 'Endet am';

  @override
  String get subAutoRenewLabel => 'Automatische Verlängerung';

  @override
  String get enabled => 'Aktiviert';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get noActiveSubscription => 'Kein aktives Abo';

  @override
  String get noActiveSubscriptionHint =>
      'Du nutzt die kostenlose Version von LexDay. Wechsle zu Premium, um alle Funktionen freizuschalten.';

  @override
  String get purchasesRestored => 'Käufe erfolgreich wiederhergestellt';

  @override
  String get noPurchasesToRestore => 'Keine Käufe zum Wiederherstellen';

  @override
  String get privacySection => 'Datenschutz';

  @override
  String get privateProfile => '🔒 Privates Profil';

  @override
  String get statsHidden => 'Deine Statistiken sind verborgen';

  @override
  String get statsPublic => 'Deine Statistiken sind öffentlich';

  @override
  String get privateProfileInfoOn =>
      'Andere Nutzer sehen nur deinen Namen und dein Profilbild.';

  @override
  String get privateProfileInfoOff =>
      'Andere Nutzer können deine Badges, Bücher, deinen Flow und deine Statistiken sehen.';

  @override
  String get hideReadingHours => '⏱️ Lesezeit ausblenden';

  @override
  String get readingHoursHidden => 'Deine Lesezeit ist verborgen';

  @override
  String get readingHoursVisible => 'Deine Lesezeit ist sichtbar';

  @override
  String get readingHoursInfo =>
      'Andere Nutzer sehen deine gesamte Lesezeit nicht.';

  @override
  String get profilePrivateEnabled =>
      'Privates Profil aktiviert. Nur deine Freunde sehen deine Statistiken.';

  @override
  String get profilePublicEnabled =>
      'Öffentliches Profil aktiviert. Alle können deine Statistiken sehen.';

  @override
  String get readingHoursHiddenSnack => 'Lesezeit ausgeblendet.';

  @override
  String get readingHoursVisibleSnack => 'Lesezeit sichtbar.';

  @override
  String get readingSection => 'Lesen';

  @override
  String get editReadingGoal => '🎯 Leseziel ändern';

  @override
  String get flowNotifications => '🔔 Flow-Benachrichtigungen';

  @override
  String get kindleSection => 'Kindle';

  @override
  String get resyncKindle => '📚 Kindle neu synchronisieren';

  @override
  String get connectKindle => '📚 Kindle verbinden';

  @override
  String lastSync(String date) {
    return '✅ Letzte Synchronisierung: $date';
  }

  @override
  String get autoSync => 'Automatische Synchronisierung';

  @override
  String get kindleAutoSyncDescription =>
      'Synchronisiert deine Kindle-Bücher bei jedem Start';

  @override
  String get kindleSyncedSuccess => 'Kindle erfolgreich synchronisiert!';

  @override
  String get kindleDisconnect => 'Meinen Kindle trennen';

  @override
  String get kindleDisconnectConfirmTitle => 'Kindle-Konto trennen?';

  @override
  String get kindleDisconnectConfirmMessage =>
      'Bereits importierte Bücher bleiben in deiner LexDay-Bibliothek. Anmelde-Cookies, lokaler Cache und deine Kindle-Statistiken werden gelöscht.';

  @override
  String get kindleDisconnectedSuccess => 'Kindle-Konto getrennt';

  @override
  String get notionSection => 'Notion';

  @override
  String connectedTo(String name) {
    return 'Verbunden mit $name';
  }

  @override
  String get notionSheetsDescription =>
      'Deine Lesenotizen können an Notion gesendet werden';

  @override
  String get reconnect => 'Erneut verbinden';

  @override
  String get disconnect => 'Trennen';

  @override
  String get connectNotion => '📝 Notion verbinden';

  @override
  String get notionSyncDescription =>
      'Synchronisiere deine KI-Lesenotizen mit einer Notion-Datenbank';

  @override
  String get disconnectNotionTitle => 'Notion trennen?';

  @override
  String get disconnectNotionMessage =>
      'Bereits synchronisierte Notizen bleiben in Notion erhalten.';

  @override
  String get notionDisconnected => 'Notion getrennt';

  @override
  String get appearanceSection => 'Darstellung';

  @override
  String get lightTheme => '🌞 Helles Design';

  @override
  String get lightThemeActive => '🌞 Helles Design (aktiv)';

  @override
  String get darkTheme => '🌙 Dunkles Design';

  @override
  String get darkThemeActive => '🌙 Dunkles Design (aktiv)';

  @override
  String get systemTheme => '📱 Automatisch';

  @override
  String get systemThemeActive => '📱 Automatisch (aktiv)';

  @override
  String get languageSection => 'Sprache';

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
  String get accountSection => 'Konto';

  @override
  String get manageConnections => '🖥️ Verbindungen & Geräte verwalten';

  @override
  String get legalSection => 'Rechtliches';

  @override
  String get termsOfService => '📜 Nutzungsbedingungen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get legalNoticesItem => '⚖️ Impressum';

  @override
  String get logoutTitle => 'Abmelden?';

  @override
  String get logoutMessage => 'Du wirst abgemeldet. Fortfahren?';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get logout => '❌ Abmelden';

  @override
  String get dangerZone => 'Gefahrenbereich';

  @override
  String get deleteAccountWarning =>
      'Das Löschen des Kontos ist unwiderruflich.';

  @override
  String get deleteMyAccount => 'Mein Konto löschen';

  @override
  String get deleteAccountTitle => 'Dein Konto löschen?';

  @override
  String get deleteAccountMessage =>
      'Diese Aktion ist unwiderruflich. Alle deine Daten (Bücher, Lesesessions, Badges, Freunde, Gruppen) werden endgültig gelöscht.';

  @override
  String get continueButton => 'Weiter';

  @override
  String get confirmDeletion => 'Löschen bestätigen';

  @override
  String get typeDeleteToConfirm => 'Tippe zur Bestätigung unten LÖSCHEN ein:';

  @override
  String get deleteKeyword => 'LÖSCHEN';

  @override
  String get deleteForever => 'Endgültig löschen';

  @override
  String errorDeletingAccount(String error) {
    return 'Fehler beim Löschen: $error';
  }

  @override
  String get editNameTitle => 'Namen ändern';

  @override
  String get displayName => 'Anzeigename';

  @override
  String get save => 'Speichern';

  @override
  String get nameMinLength => 'Der Name muss mindestens 2 Zeichen lang sein';

  @override
  String get nameMaxLength => 'Der Name darf höchstens 50 Zeichen lang sein';

  @override
  String get nameUpdated => 'Name aktualisiert!';

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get chooseFromGallery => 'Aus der Galerie wählen';

  @override
  String get imageTooLarge => 'Bild zu groß. Maximale Größe: 5 MB';

  @override
  String get unsupportedFormat =>
      'Format nicht unterstützt. Verwende JPG, PNG oder WebP';

  @override
  String get notConnected => 'Nicht angemeldet';

  @override
  String get profilePictureUpdated => '✅ Profilbild aktualisiert!';

  @override
  String timeAgoMinutes(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String timeAgoHours(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String timeAgoDays(int days) {
    return 'vor $days T.';
  }

  @override
  String get libraryEmpty => 'Deine Bibliothek ist leer';

  @override
  String get sessionAbandoned => 'Session abgebrochen';

  @override
  String get muse => '💡 Muse';

  @override
  String get newBook => 'Neues Buch';

  @override
  String get myLibraryFab => 'Meine Bibliothek';

  @override
  String get searchEllipsis => 'Suchen...';

  @override
  String get noBookFound => 'Kein Buch gefunden';

  @override
  String get abandonSessionTitle => 'Session abbrechen';

  @override
  String get abandonSessionMessage =>
      'Möchtest du diese Lesesession wirklich abbrechen?';

  @override
  String get no => 'Nein';

  @override
  String get yes => 'Ja';

  @override
  String get leaveSessionTitle => 'Session verlassen';

  @override
  String get leaveSessionMessage =>
      'Die Session bleibt aktiv. Du kannst sie später beenden.';

  @override
  String get stay => 'Bleiben';

  @override
  String get leave => 'Verlassen';

  @override
  String get sessionInProgress => 'SESSION LÄUFT';

  @override
  String get cancelSessionTitle => 'Session abbrechen';

  @override
  String get cancelSessionMessage =>
      'Möchtest du diese Lesesession wirklich abbrechen?';

  @override
  String errorCapture(String error) {
    return 'Fehler bei der Aufnahme: $error';
  }

  @override
  String get errorGoogleBooks => 'Fehler bei der Google-Books-Suche';

  @override
  String get termsOfServiceTitle => 'Nutzungsbedingungen';

  @override
  String get privacyPolicyTitle => 'Datenschutzerklärung';

  @override
  String get legalNoticesTitle => 'Impressum';

  @override
  String get iAcceptTerms => 'Ich akzeptiere die Bedingungen';

  @override
  String get sessionDuration => 'SESSION-DAUER';

  @override
  String get startPage => 'Startseite';

  @override
  String get streakLabel => 'Serie';

  @override
  String streakDays(int days) {
    return '$days Tage';
  }

  @override
  String get endSessionSlide => 'Session beenden';

  @override
  String get abandonButton => 'Abbrechen';

  @override
  String quickStartBanner(String title, int page) {
    return 'Du liest $title, S. $page';
  }

  @override
  String get quickStartChange => 'Ändern';

  @override
  String get newAnnotation => 'Neue Notiz';

  @override
  String get annotationText => 'Text';

  @override
  String get annotationPhoto => 'Foto';

  @override
  String get annotationVoice => 'Sprache';

  @override
  String get retakePhoto => 'Foto erneut aufnehmen';

  @override
  String get extractingText => 'Text wird extrahiert...';

  @override
  String get micPermissionRequired => 'Mikrofonberechtigung erforderlich';

  @override
  String get tapToRecord => 'Zum Aufnehmen tippen';

  @override
  String get recordingInProgress => 'Aufnahme läuft...';

  @override
  String get retakeRecording => 'Neu aufnehmen';

  @override
  String get transcriptionInProgress => 'Transkription läuft...';

  @override
  String get hintExtractedText => 'Extrahierter Text (bearbeitbar)...';

  @override
  String get hintTranscription => 'Transkription (bearbeitbar)...';

  @override
  String get hintAnnotation => 'Halte einen Gedanken oder ein Zitat fest...';

  @override
  String get voiceAnnotationSaved => 'Sprachnotiz gespeichert!';

  @override
  String get annotationSaved => 'Notiz gespeichert!';

  @override
  String get transcribing => 'Transkription...';

  @override
  String get pageHint => 'Seite';

  @override
  String errorSelection(String error) {
    return 'Fehler bei der Auswahl: $error';
  }

  @override
  String get pageNotDetected =>
      'Seitenzahl nicht erkannt. Gib sie manuell ein.';

  @override
  String get pageNotDetectedManual =>
      'Seitenzahl nicht erkannt. Du kannst sie unten manuell eingeben.';

  @override
  String endPageBeforeStartDetailed(int endPage, int startPage) {
    return 'Die Endseite ($endPage) darf nicht vor der Startseite ($startPage) liegen.';
  }

  @override
  String ocrError(String error) {
    return 'OCR-Fehler: $error';
  }

  @override
  String get invalidPageNumber => 'Bitte gib eine gültige Seitenzahl ein.';

  @override
  String get captureOrEnterPage =>
      'Bitte mache ein Foto oder gib eine Seitenzahl ein.';

  @override
  String get endPageBeforeStart =>
      'Die Endseite darf nicht vor der Startseite liegen.';

  @override
  String get finishBookTitle => 'Buch beenden';

  @override
  String get finishBookConfirm => 'Glückwunsch! Hast du dieses Buch beendet?';

  @override
  String get yesFinished => 'Ja, fertig!';

  @override
  String get endReading => 'Lesen beenden';

  @override
  String get currentSession => 'Laufende Session';

  @override
  String startedAtPage(int page) {
    return 'Begonnen auf Seite $page';
  }

  @override
  String durationValue(String duration) {
    return 'Dauer: $duration';
  }

  @override
  String get instructions => 'Anleitung';

  @override
  String get instructionEndPhoto =>
      '1. Fotografiere deine zuletzt gelesene Seite';

  @override
  String get instructionEndVisible =>
      '2. Achte darauf, dass die Seitenzahl sichtbar ist';

  @override
  String get instructionEndValidate =>
      '3. Bestätige, um deinen Fortschritt zu speichern';

  @override
  String get instructionStartPhoto =>
      '1. Fotografiere die Seite, auf der du beginnst';

  @override
  String get instructionStartVisible =>
      '2. Achte darauf, dass die Seitenzahl sichtbar ist';

  @override
  String get instructionStartOcr => '3. Die OCR erkennt die Zahl automatisch';

  @override
  String get takePhotoBtn => 'Foto aufnehmen';

  @override
  String get galleryBtn => 'Galerie';

  @override
  String get analyzing => 'Analyse läuft...';

  @override
  String get photoCaptured => 'Foto aufgenommen:';

  @override
  String get pageCorrected => 'Seite korrigiert:';

  @override
  String get pageDetected => 'Seite erkannt:';

  @override
  String pagesReadCount(int count) {
    return 'Gelesene Seiten: $count';
  }

  @override
  String get correctNumber => 'Zahl korrigieren';

  @override
  String get pageNumberLabel => 'Seitenzahl';

  @override
  String startPagePrefix(int page) {
    return 'Startseite: $page';
  }

  @override
  String get validate => 'Bestätigen';

  @override
  String get orEnterManually => 'Oder gib die Zahl direkt ein:';

  @override
  String get startReadingTitle => 'Lesesession starten';

  @override
  String get sessionAlreadyActive => 'Es läuft bereits eine Session';

  @override
  String get resumeSession => 'Session fortsetzen';

  @override
  String get startReadingSession => 'Lesesession starten';

  @override
  String get congratulations => 'Glückwunsch!';

  @override
  String get bookFinishedExcl => 'Buch beendet!';

  @override
  String get continueExcl => 'Weiter so!';

  @override
  String get flowBadgeTitle => 'Flow-Badge!';

  @override
  String consecutiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return '$days $_temp0 in Folge!';
  }

  @override
  String museBookFinished(String title) {
    return 'Bravo zu $title! Soll Muse dir deine nächste Lektüre empfehlen?';
  }

  @override
  String get later => 'Später';

  @override
  String get chatWithMuse => 'Mit Muse chatten';

  @override
  String get defaultUser => 'Nutzer';

  @override
  String get mySessions => 'Meine Sessions';

  @override
  String get myStatistics => 'Statistiken';

  @override
  String get myLists => 'Meine Listen';

  @override
  String get statistics => 'Statistiken';

  @override
  String get readingStatistics => 'Lesestatistiken';

  @override
  String get featureComingSoon => 'Funktion folgt bald';

  @override
  String get cannotAddBook => 'Dieses Buch kann nicht hinzugefügt werden';

  @override
  String get titleAuthorPagesRequired =>
      'Titel, Autor und Seitenzahl erforderlich';

  @override
  String get bookAdded => 'Buch hinzugefügt';

  @override
  String get errorAdding => 'Fehler beim Hinzufügen';

  @override
  String get addBookTitle => 'Buch hinzufügen';

  @override
  String get googleBooksSearchTitle => 'Google-Books-Suche';

  @override
  String get titleAuthorIsbn => 'Titel, Autor oder ISBN';

  @override
  String get noTitleDefault => 'Ohne Titel';

  @override
  String get addButton => 'Hinzufügen';

  @override
  String get manualAdd => 'Manuell hinzufügen';

  @override
  String get titleHint => 'Titel';

  @override
  String get authorHint => 'Autor';

  @override
  String get totalPages => 'Seiten insgesamt';

  @override
  String get activeSessionDialogTitle => 'Laufende Session';

  @override
  String get activeSessionDialogMessage =>
      'Für dieses Buch läuft bereits eine Lesesession.';

  @override
  String pageAtNumber(int page) {
    return 'Seite $page';
  }

  @override
  String get whatDoYouWant => 'Was möchtest du tun?';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get sessionCompleted => 'SESSION BEENDET';

  @override
  String get sessionCompletedTitle => 'Session beendet!';

  @override
  String get myReadingDefault => 'Meine Lektüre';

  @override
  String get durationStatLabel => 'Dauer';

  @override
  String get pagesReadStatLabel => 'gelesene Seiten';

  @override
  String get streakStatLabel => 'Serie';

  @override
  String streakDaysShort(int days) {
    return '$days T.';
  }

  @override
  String get readingPace => 'Lesetempo';

  @override
  String get avgTimePerPage => 'Ø Zeit pro Seite';

  @override
  String get estimatedBookEnd => 'Voraussichtliches Buchende';

  @override
  String get vsYourAverage => 'vs. dein Durchschnitt';

  @override
  String fasterPercent(int percent) {
    return '+$percent % schneller';
  }

  @override
  String slowerPercent(int percent) {
    return '$percent % langsamer';
  }

  @override
  String get withinAverage => 'In deinem Durchschnitt';

  @override
  String get sessionInsights => 'Session-Insights';

  @override
  String get viewFullReport => '✨ Gesamtbilanz ansehen';

  @override
  String get paceAndTrends => 'Tempo, Trends, voraussichtliches Ende und mehr';

  @override
  String get tryPremium => 'Testen';

  @override
  String get shareSession => 'Session teilen';

  @override
  String get hideSession => 'Diese Session ausblenden';

  @override
  String get sessionHiddenFromRankings =>
      'Session aus den Ranglisten ausgeblendet';

  @override
  String get errorHidingSession => 'Fehler beim Ausblenden';

  @override
  String get skip => 'Überspringen';

  @override
  String nPages(int count) {
    return '$count Seiten';
  }

  @override
  String get bookCompletedHeader => 'BUCH BEENDET';

  @override
  String get bookCompletedTitle => 'Buch beendet!';

  @override
  String get congratsFinished => 'Glückwunsch, du hast';

  @override
  String get completed => 'Beendet';

  @override
  String get ofReading => 'Lesezeit';

  @override
  String get sessions => 'Sessions';

  @override
  String readingDaysCount(int count) {
    return '$count Lesetage';
  }

  @override
  String get bookReport => 'Buchbilanz';

  @override
  String get avgPace => 'Ø Tempo';

  @override
  String get preferredSlot => 'Bevorzugte Tageszeit';

  @override
  String get bestSession => 'Beste Session';

  @override
  String get readingRegularity => 'Lese-Regelmäßigkeit';

  @override
  String get morningSlot => 'Morgen (6–12 Uhr)';

  @override
  String get afternoonSlot => 'Nachmittag (12–18 Uhr)';

  @override
  String get eveningSlot => 'Abend (18–22 Uhr)';

  @override
  String get nightSlot => 'Nacht (22–6 Uhr)';

  @override
  String get unknownSlot => 'Unbekannt';

  @override
  String pagesInDuration(int pages, String duration) {
    return '$pages Seiten in $duration';
  }

  @override
  String daysPerWeek(String count) {
    return '$count T./Wo.';
  }

  @override
  String get unlockedBadges => 'Freigeschaltete Badges';

  @override
  String get share => 'Teilen';

  @override
  String get backToHome => 'Zurück zur Startseite';

  @override
  String get paceAndSlots => 'Tempo, Tageszeiten, Regelmäßigkeit und mehr';

  @override
  String get clubSubtitle => 'Community';

  @override
  String get readingClubs => 'Leseclubs';

  @override
  String get readingClub => 'Leseclub';

  @override
  String get myClubs => 'Meine Clubs';

  @override
  String get myGroups => 'Meine Gruppen';

  @override
  String get discover => 'Entdecken';

  @override
  String get discoverReadersTitle => 'Leser entdecken';

  @override
  String get discoverReadersSubtitle => 'Finde Profile, die zu dir passen';

  @override
  String get createClub => 'Club erstellen';

  @override
  String get noGroups => 'Keine Gruppen';

  @override
  String get createOrJoinGroup =>
      'Erstelle eine Lesegruppe oder tritt einer bei';

  @override
  String get noPublicGroups => 'Keine öffentlichen Gruppen';

  @override
  String get beFirstToCreate =>
      'Sei der Erste, der eine öffentliche Gruppe erstellt!';

  @override
  String get privateTag => 'Privat';

  @override
  String get adminTag => 'Admin';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mitglieder',
      one: 'Mitglied',
    );
    return '$count $_temp0';
  }

  @override
  String byCreator(String name) {
    return 'von $name';
  }

  @override
  String get limitReached => 'Limit erreicht';

  @override
  String groupLimitMessage(int max) {
    return 'Du hast das Limit von $max Leseclubs erreicht. Wechsle zu Premium, um beliebig vielen beizutreten!';
  }

  @override
  String get becomePremium => 'Premium werden';

  @override
  String get leaveGroupTitle => 'Gruppe verlassen?';

  @override
  String get leaveGroupMessage =>
      'Möchtest du diese Gruppe wirklich verlassen?';

  @override
  String get leftGroup => 'Du hast die Gruppe verlassen';

  @override
  String get groupNotFound => 'Gruppe nicht gefunden';

  @override
  String get members => 'Mitglieder';

  @override
  String get activities => 'Aktivitäten';

  @override
  String get activeChallenges => 'Aktive Challenges';

  @override
  String get createChallenge => 'Challenge erstellen';

  @override
  String get noChallengeActive => 'Keine aktive Challenge';

  @override
  String get groupActivities => 'Gruppenaktivitäten';

  @override
  String get noActivity => 'Keine Aktivität';

  @override
  String get activitiesWillAppear =>
      'Die Aktivitäten der Mitglieder erscheinen hier';

  @override
  String readPagesOf(int pages, String title) {
    return 'hat $pages Seiten von „$title“ gelesen';
  }

  @override
  String finishedBook(String title) {
    return 'hat „$title“ beendet 🎉';
  }

  @override
  String get joinedGroup => 'ist der Gruppe beigetreten';

  @override
  String recommendsBook(String title) {
    return 'empfiehlt „$title“';
  }

  @override
  String get unknownActivity => 'unbekannte Aktivität';

  @override
  String get justNow => 'Gerade eben';

  @override
  String get createGroupTitle => 'Gruppe erstellen';

  @override
  String get addPhoto => 'Foto hinzufügen';

  @override
  String get groupNameRequired => 'Gruppenname *';

  @override
  String get groupNameHint => 'z. B. Sci-Fi-Leseclub';

  @override
  String get nameRequired => 'Der Name ist erforderlich';

  @override
  String get descriptionOptional => 'Beschreibung (optional)';

  @override
  String get describeGroup => 'Beschreibe deine Lesegruppe...';

  @override
  String get privateGroup => 'Private Gruppe';

  @override
  String get inviteOnly => 'Nur auf Einladung zugänglich';

  @override
  String get visibleToAll => 'Für alle Nutzer sichtbar';

  @override
  String get creatorAdminInfo =>
      'Als Ersteller wirst du automatisch Administrator der Gruppe und kannst weitere Mitglieder einladen.';

  @override
  String get createGroup => 'Gruppe erstellen';

  @override
  String get groupCreated => 'Gruppe erfolgreich erstellt!';

  @override
  String get allFriendsInGroup =>
      'Alle deine Freunde sind bereits Mitglied der Gruppe';

  @override
  String get inviteFriend => 'Freund einladen';

  @override
  String invitationSent(String name) {
    return '✅ Einladung an $name gesendet';
  }

  @override
  String roleUpdated(String name) {
    return 'Rolle von $name aktualisiert';
  }

  @override
  String get removeFromGroupTitle => 'Aus der Gruppe entfernen?';

  @override
  String removeFromGroupMessage(String name) {
    return 'Möchtest du $name aus der Gruppe entfernen?';
  }

  @override
  String get removeButton => 'Entfernen';

  @override
  String memberRemoved(String name) {
    return '$name wurde aus der Gruppe entfernt';
  }

  @override
  String get demoteToMember => 'Zum Mitglied herabstufen';

  @override
  String get promoteAdmin => 'Zum Admin befördern';

  @override
  String get removeFromGroup => 'Aus der Gruppe entfernen';

  @override
  String membersCount(int count) {
    return 'Mitglieder ($count)';
  }

  @override
  String get noMembers => 'Keine Mitglieder';

  @override
  String get youTag => 'Du';

  @override
  String get administrator => 'Administrator';

  @override
  String get memberRole => 'Mitglied';

  @override
  String get photoUpdated => 'Foto aktualisiert';

  @override
  String get changesSaved => 'Änderungen gespeichert';

  @override
  String get deleteGroupTitle => 'Gruppe löschen?';

  @override
  String get deleteGroupMessage =>
      'Diese Aktion ist unwiderruflich. Alle Mitglieder werden entfernt und die Gruppendaten gehen verloren.';

  @override
  String get deleteButton => 'Löschen';

  @override
  String get confirmDeleteGroupTitle => 'Löschen bestätigen';

  @override
  String confirmDeleteGroupMessage(String name) {
    return 'Möchtest du „$name“ wirklich endgültig löschen?';
  }

  @override
  String get groupDeleted => 'Gruppe gelöscht';

  @override
  String get currentReading => 'Aktuelle Lektüre';

  @override
  String get noCurrentReading => 'Kein Buch in Arbeit';

  @override
  String get setCurrentReading => 'Lektüre der Gruppe festlegen';

  @override
  String get inviteMembers => 'Mitglieder einladen';

  @override
  String get changeImage => 'Bild ändern';

  @override
  String get groupSettings => 'Gruppeneinstellungen';

  @override
  String get groupPhoto => 'Gruppenfoto';

  @override
  String get information => 'Informationen';

  @override
  String get description => 'Beschreibung';

  @override
  String get visibility => 'Sichtbarkeit';

  @override
  String get publicGroup => 'Öffentliche Gruppe';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get manageMembers => 'Mitglieder verwalten';

  @override
  String get manageMembersSubtitle => 'Ansehen, einladen und Rollen verwalten';

  @override
  String get deleteChallengeTitle => 'Challenge löschen?';

  @override
  String get deleteChallengeMessage => 'Diese Aktion ist unwiderruflich.';

  @override
  String get challengeDeleted => 'Challenge gelöscht';

  @override
  String get expired => 'Abgelaufen';

  @override
  String daysRemaining(int days) {
    return 'noch $days T.';
  }

  @override
  String hoursRemaining(int hours) {
    return 'noch $hours Std.';
  }

  @override
  String minutesRemaining(int minutes) {
    return 'noch $minutes Min.';
  }

  @override
  String get readABook => 'Ein Buch lesen';

  @override
  String pagesToRead(int count) {
    return '$count Seiten zu lesen';
  }

  @override
  String dailyChallenge(int minutes, int days) {
    return '$minutes Min./Tag an $days Tagen';
  }

  @override
  String get challengeDetail => 'Challenge-Details';

  @override
  String get leaveChallenge => 'Challenge verlassen';

  @override
  String get joinChallenge => 'Challenge beitreten';

  @override
  String get leftChallenge => 'Du hast die Challenge verlassen';

  @override
  String get joinedChallenge => 'Du nimmst an der Challenge teil!';

  @override
  String participantsCount(int count) {
    return 'Teilnehmer ($count)';
  }

  @override
  String get noParticipants => 'Keine Teilnehmer';

  @override
  String get challengeCompleted => 'Abgeschlossen!';

  @override
  String get challengeInProgress => 'Läuft...';

  @override
  String progressPages(int progress, int target) {
    return '$progress / $target Seiten';
  }

  @override
  String progressDays(int progress, int target) {
    return '$progress / $target Tage';
  }

  @override
  String get myProgress => 'Mein Fortschritt';

  @override
  String get completedTag => 'Abgeschlossen';

  @override
  String get newChallenge => 'Neue Challenge';

  @override
  String get challengeType => 'Challenge-Typ';

  @override
  String get challengeTitleRequired => 'Challenge-Titel *';

  @override
  String get challengeTitleHint => 'z. B. Lesemarathon';

  @override
  String get titleRequired => 'Der Titel ist erforderlich';

  @override
  String get startDate => 'Startdatum';

  @override
  String get startsOn => 'Beginnt am';

  @override
  String get startsToday => 'Heute';

  @override
  String get upcoming => 'Demnächst';

  @override
  String daysUntilStart(int days) {
    return 'In $days T.';
  }

  @override
  String get challengeStartNotifTitle => 'Die Challenge startet heute!';

  @override
  String get deadline => 'Frist';

  @override
  String get createChallengeBtn => 'Challenge erstellen';

  @override
  String get challengeCreated => 'Challenge erstellt!';

  @override
  String get pagesType => 'Seiten';

  @override
  String get bookType => 'Buch';

  @override
  String get dailyType => 'Täglich';

  @override
  String get bookToRead => 'Zu lesendes Buch';

  @override
  String get goalLabel => 'Ziel';

  @override
  String get pagesCountRequired => 'Seitenanzahl *';

  @override
  String get pagesCountHint => 'z. B. 200';

  @override
  String get pagesUnit => 'Seiten';

  @override
  String get required => 'Erforderlich';

  @override
  String get invalidNumber => 'Ungültige Zahl';

  @override
  String get dailyGoal => 'Tagesziel';

  @override
  String get dailyMinutesRequired => 'Leseminuten pro Tag *';

  @override
  String get dailyMinutesHint => 'z. B. 30';

  @override
  String get minPerDay => 'Min./Tag';

  @override
  String get daysCountRequired => 'Anzahl Tage *';

  @override
  String get daysCountHint => 'z. B. 7';

  @override
  String get daysUnit => 'Tage';

  @override
  String get oneWeek => '1 Wo.';

  @override
  String get twoWeeks => '2 Wo.';

  @override
  String get oneMonth => '1 Monat';

  @override
  String get expiresOn => 'Läuft ab am';

  @override
  String get chooseBook => 'Buch auswählen';

  @override
  String get searchBookHint => 'Buch suchen...';

  @override
  String get noResult => 'Keine Ergebnisse';

  @override
  String get selectBookPrompt => 'Bitte wähle ein Buch aus';

  @override
  String readBookTitle(String title) {
    return '„$title“ lesen';
  }

  @override
  String get privateProfileLabel => 'Privates Profil';

  @override
  String privateProfileMessage(String name) {
    return 'Dieses Profil ist privat. Füge $name als Freund hinzu, um die Statistiken zu sehen.';
  }

  @override
  String get books => 'Bücher';

  @override
  String get viewFullProfile => 'Vollständiges Profil ansehen';

  @override
  String get followLabel => 'Diesen Freund hinzufügen';

  @override
  String get pagesLabel => 'Seiten';

  @override
  String get readingLabel => 'Lesen';

  @override
  String get flowLabel => 'Flow';

  @override
  String get recentActivity => 'Letzte Aktivität';

  @override
  String get noRecentActivity => 'Keine aktuelle Aktivität';

  @override
  String get theirBadges => 'Seine Badges';

  @override
  String get theirBooks => 'Seine Lektüren';

  @override
  String get finishedBooksSection => 'Beendet';

  @override
  String get noBooksYet => 'Noch keine Bücher';

  @override
  String get removeFriend => 'Freund entfernen';

  @override
  String get cancelRequest => 'Anfrage zurückziehen';

  @override
  String get addFriend => 'Als Freund hinzufügen';

  @override
  String get removeFriendTitle => 'Diesen Freund entfernen?';

  @override
  String removeFriendMessage(String name) {
    return 'Möchtest du $name aus deinen Freunden entfernen?';
  }

  @override
  String get requestSent => 'Anfrage gesendet';

  @override
  String get requestCancelled => 'Anfrage zurückgezogen';

  @override
  String get friendRemoved => 'Freund entfernt';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String daysAgo(int days) {
    return 'Vor $days Tagen';
  }

  @override
  String get myFriends => 'Meine Freunde';

  @override
  String get findFriends => 'Freunde finden';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get noFriendFound => 'Kein Freund gefunden';

  @override
  String get addFriendsToSeeActivityMessage =>
      'Füge Freunde hinzu, um ihre Aktivität zu sehen!';

  @override
  String get friendRemovedSnack => 'Freund entfernt';

  @override
  String cannotRemoveFriend(String error) {
    return 'Dieser Freund kann nicht entfernt werden: $error';
  }

  @override
  String get searchLabel => 'Suchen';

  @override
  String get friends => 'Freunde';

  @override
  String get groups => 'Gruppen';

  @override
  String get searchByName => 'Nach Namen suchen';

  @override
  String get groupName => 'Gruppenname';

  @override
  String get inviteToRead => 'Lade deine Freunde zum Lesen ein';

  @override
  String get shareWhatYouRead => 'Teile, was du gerade liest';

  @override
  String get typeMin2Chars => 'Gib mindestens 2 Zeichen ein, um zu suchen';

  @override
  String get invitationSentShort => 'Einladung gesendet';

  @override
  String get cannotAddFriend => 'Dieser Freund kann nicht hinzugefügt werden';

  @override
  String get cannotCancelRequest =>
      'Die Anfrage kann nicht zurückgezogen werden';

  @override
  String relationAlreadyExists(String status) {
    return 'Beziehung bereits $status';
  }

  @override
  String get invalidUser => 'Ungültiger Nutzer';

  @override
  String get connectToAddFriend =>
      'Melde dich an, um einen Freund hinzuzufügen';

  @override
  String get errorDuringSearch => 'Fehler bei der Suche';

  @override
  String get firstSessionBravo => 'Bravo zu deiner ersten\nLesesession!';

  @override
  String get friendsReadToo =>
      'Deine Freunde lesen auch.\nFüge sie hinzu, um ihre Aktivität zu sehen!';

  @override
  String get findMyFriends => 'Meine Freunde finden';

  @override
  String get searchingContacts => 'Deine Freunde werden gesucht...';

  @override
  String get noContactOnLexDay => 'Noch kein Kontakt nutzt LexDay';

  @override
  String friendsFoundOnLexDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Freunde',
      one: 'Freund',
    );
    return '$count $_temp0 auf LexDay gefunden';
  }

  @override
  String get inviteFriendsToJoin => 'Lade deine Freunde zu LexDay ein!';

  @override
  String get sent => 'Gesendet';

  @override
  String get contactsAccessDenied => 'Zugriff auf Kontakte verweigert';

  @override
  String get cannotAccessContacts =>
      'Auf Kontakte kann nicht zugegriffen werden';

  @override
  String get authorizeContactsSettings =>
      'Um deine Freunde zu finden, erlaube den Zugriff auf deine Kontakte in den Einstellungen.';

  @override
  String get errorOccurredRetryLater =>
      'Ein Fehler ist aufgetreten. Versuche es später erneut.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get findContactsFriends => 'Freunde finden';

  @override
  String get searchingYourContacts => 'Deine Kontakte werden durchsucht...';

  @override
  String get noContactFound => 'Kein Kontakt gefunden';

  @override
  String get contactsNotOnLexDay =>
      'Deine Kontakte scheinen LexDay noch nicht zu nutzen.';

  @override
  String get alreadyOnLexDay => 'Schon auf LexDay';

  @override
  String get inviteToLexDay => 'Zu LexDay einladen';

  @override
  String get invited => 'Eingeladen';

  @override
  String get invite => 'Einladen';

  @override
  String get authorizeContacts =>
      'Um deine Freunde zu finden, erlaube den Zugriff auf deine Kontakte.';

  @override
  String get cannotAccessContactsRetry =>
      'Auf deine Kontakte kann nicht zugegriffen werden. Versuche es später erneut.';

  @override
  String get badgeUnlockedByFriend => 'hat ein Badge freigeschaltet';

  @override
  String get timeAgoRecently => 'Kürzlich';

  @override
  String get onboardingAddBookTitle => 'Welches Buch liest du gerade?';

  @override
  String get onboardingAddBookSubtitle =>
      'Scanne das Cover oder suche nach dem Titel, um loszulegen';

  @override
  String get onboardingSearchHint => 'Titel oder Autor...';

  @override
  String get onboardingBooksAddedHeader => 'Hinzugefügte Bücher';

  @override
  String onboardingBooksAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bücher',
      one: 'Buch',
    );
    return '$count $_temp0 hinzugefügt';
  }

  @override
  String get feedFindFriendsTitle => 'Lies mit deinen Freunden!';

  @override
  String get feedFindFriendsSubtitle =>
      'Füge Freunde hinzu, um ihre Lektüren zu entdecken\nund deine Sessions mit ihnen zu teilen';

  @override
  String get feedEmptyTitle => 'Dein Feed ist leer';

  @override
  String get feedEmptySubtitle => 'Lade Freunde ein, um ihn zu füllen!';

  @override
  String get feedOrSearchFriends => 'Oder suche Freunde auf LexDay';

  @override
  String get feedShareLink => 'Link teilen';

  @override
  String get feedPeopleYouMayKnow => 'Vielleicht kennst du';

  @override
  String get feedRequestPending => 'Ausstehend';

  @override
  String get feedReadersToDiscover => 'Leser zum Entdecken';

  @override
  String get feedTrendingBooksTitle => 'Top-Bücher des Moments';

  @override
  String get feedListsCuratedBy => 'Kuratierte Auswahl von LexDay';

  @override
  String get feedSeeAllArrow => 'Alle ansehen →';

  @override
  String get feedSeeAllListsArrow => 'Alle Listen\nansehen →';

  @override
  String get feedDiscoverCommunity => 'Entdecke die Community';

  @override
  String get feedActiveReadersTitle => 'Lesen gerade';

  @override
  String get feedLiveBadge => 'LIVE';

  @override
  String feedSinceMinutes(int minutes) {
    return 'Seit $minutes Min.';
  }

  @override
  String feedSinceHours(int hours) {
    return 'Seit $hours Std.';
  }

  @override
  String feedPageOfTotal(int current, int total) {
    return 'Seite $current / $total';
  }

  @override
  String get feedBookFinishedShout => 'BUCH BEENDET';

  @override
  String get statsPeriodAllTime => 'Gesamt';

  @override
  String get statsHeroWeekEyebrow => 'DEINE WOCHE';

  @override
  String get statsHeroMonthEyebrow => 'DEIN MONAT';

  @override
  String get statsHeroYearEyebrow => 'DEIN LESEJAHR';

  @override
  String get statsHeroAllTimeEyebrow => 'DEINE BIBLIOTHEK';

  @override
  String get statsHeroWeekSubtitle => 'Seiten diese Woche';

  @override
  String get statsHeroMonthSubtitle => 'Seiten diesen Monat';

  @override
  String get statsHeroYearSubtitle => 'Seiten seit Januar';

  @override
  String get statsHeroAllTimeSubtitle => 'Seiten seit deiner ersten Session';

  @override
  String get statsHeadlineDefault => 'Deine Lektüren, Monat für Monat';

  @override
  String statsHeadlinePeakMonth(String month) {
    return '$month bleibt dein intensivster Monat';
  }

  @override
  String get statsHeadlineLibrary => 'Woraus deine Bibliothek besteht';

  @override
  String statsHeadlineTopGenre(String genre) {
    return '$genre bleibt dein Kompass';
  }

  @override
  String get statsNoDataYet => 'Noch keine Daten';

  @override
  String get statsGenreOne => 'GENRE';

  @override
  String get statsGenreMany => 'GENRES';

  @override
  String get statsYourBadges => 'Deine Badges';

  @override
  String get statsNoBadgeUnlocked => 'Kein Badge freigeschaltet';

  @override
  String get statsPersonalRecords => 'Persönliche Rekorde';

  @override
  String get statsRecordLongestSession => 'Längste Session';

  @override
  String get statsRecordBestFlow => 'Bester Flow';

  @override
  String get statsRecordPagesRead => 'Gelesene Seiten';

  @override
  String get statsRecordBooksFinished => 'Beendete Bücher';

  @override
  String get statsRecordSessions => 'Sessions';

  @override
  String get statsRecordReadingHours => 'Lesestunden';

  @override
  String statsDaysShort(int days) {
    return '$days T.';
  }

  @override
  String get statsSlotMorning => 'Morgens';

  @override
  String get statsSlotNoon => 'Mittags';

  @override
  String get statsSlotEvening => 'Abends';

  @override
  String get statsSlotNight => 'Nachts';

  @override
  String get purchasePending =>
      'Kauf abgebrochen oder noch nicht bestätigt. Falls dir der Betrag abgebucht wurde, wird dein Premium-Zugang aktiviert, sobald der Store ihn bestätigt – du kannst auch auf „Käufe wiederherstellen“ tippen.';

  @override
  String get purchaseFailed =>
      'Der Kauf konnte nicht abgeschlossen werden. Prüfe deine Verbindung und dein Zahlungsmittel und versuche es erneut.';

  @override
  String get errorOccurred => 'Ein Fehler ist aufgetreten';

  @override
  String get shareInviteToLexDay =>
      'Lies mit mir auf LexDay, damit wir unsere Lektüren gemeinsam verfolgen! Lade die App herunter: https://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String get friendRequests => 'Freundschaftsanfragen';

  @override
  String get cannotGetRequests => 'Anfragen konnten nicht abgerufen werden';

  @override
  String get friendAdded => 'Freund hinzugefügt';

  @override
  String get requestDeclined => 'Anfrage abgelehnt';

  @override
  String get actionImpossible => 'Aktion nicht möglich';

  @override
  String get noRequest => 'Keine Anfrage';

  @override
  String get museGreeting =>
      'Hallo, ich bin Muse, deine Leseberaterin. Worauf hast du Lust?';

  @override
  String get museRecommendNovel => 'Empfiehl mir einen Roman';

  @override
  String get museSimilarBook => 'Ein Buch, das meinem letzten ähnelt';

  @override
  String get museClassic => 'Ein Klassiker zum Entdecken';

  @override
  String get museGiftChip => '🎁 Ein Buch zum Verschenken';

  @override
  String get museFollowLessKnown => 'Weniger bekannte Tipps';

  @override
  String get museFollowShorter => 'Kürzer, unter 250 Seiten';

  @override
  String get museAlreadyRead => 'Schon gelesen';

  @override
  String get museNotForMe => 'Nichts für mich';

  @override
  String get museFeedbackNoted =>
      'Notiert, ich schlage es dir nicht noch einmal vor.';

  @override
  String get museFollowSameAuthor =>
      'Ein weiteres Buch derselben Autorin bzw. desselben Autors';

  @override
  String museStarterAfterReading(String title) {
    return 'Ich lese „$title“ – was soll ich danach lesen?';
  }

  @override
  String museStarterLikeFinished(String title) {
    return 'Etwas im Geiste von „$title“';
  }

  @override
  String get recoLimitedHint =>
      'Deine kostenlosen KI-Empfehlungen für diesen Monat sind aufgebraucht: Hier sind die zuletzt erstellten.';

  @override
  String get museGiftPrefill => 'Welches Buch könnte ich verschenken an ';

  @override
  String get museAssistantLabel => 'Literarische Assistentin';

  @override
  String get museHeroSubtitle => 'Ein Buch, eine Frage, eine Lust…';

  @override
  String get museComposerHint => 'Wonach suchst du heute?';

  @override
  String get museComposerSubhint => 'Titel, Autor, Frage…';

  @override
  String get museModeChat => 'Chatten';

  @override
  String get museModeSearch => 'Buch suchen';

  @override
  String get museChipFavorite => 'Aktueller Favorit';

  @override
  String get museFavoritePrompt => 'Was ist dein aktueller Favorit?';

  @override
  String get museSectionRecent => 'Zuletzt';

  @override
  String get museSectionConversations => 'Unterhaltungen';

  @override
  String get museSeeAll => 'Alle ansehen';

  @override
  String get museContinueConversation => 'Unterhaltung fortsetzen';

  @override
  String museSearchPrefix(String query) {
    return 'Ich suche ein Buch: $query';
  }

  @override
  String freeMessagesUsed(int max) {
    return 'Du hast deine $max kostenlosen Nachrichten für diesen Monat verbraucht';
  }

  @override
  String get subscribeForUnlimited =>
      'Abonniere, um unbegrenzt mit Muse zu chatten!';

  @override
  String get discoverSubscription => 'Abo entdecken';

  @override
  String get askRecommendation => 'Frag nach einer Empfehlung...';

  @override
  String cannotLoadBook(String error) {
    return 'Das Buch kann nicht geladen werden: $error';
  }

  @override
  String get inBookstore => 'In der Buchhandlung';

  @override
  String get findNearMe => 'In meiner Nähe finden';

  @override
  String get enableLocationSettings =>
      'Aktiviere die Standortbestimmung in den Einstellungen';

  @override
  String get locationAccessRequired => 'Standortzugriff erforderlich';

  @override
  String get addToList => 'Zu einer Liste hinzufügen';

  @override
  String get addToThisList => 'Zur Liste hinzufügen';

  @override
  String get addToMyLibrary => 'Zu meiner Bibliothek hinzufügen';

  @override
  String get seeAllAuthorBooks => 'Alle Bücher ansehen';

  @override
  String get noPersonalList => 'Keine persönliche Liste.';

  @override
  String get createNewList => 'Neue Liste erstellen';

  @override
  String addedToList(String title) {
    return 'Zu „$title“ hinzugefügt';
  }

  @override
  String get deleteConversation => 'Unterhaltung löschen';

  @override
  String get deleteConversationConfirm =>
      'Möchtest du diese Unterhaltung wirklich löschen?';

  @override
  String get unlimitedChatbot =>
      'Unbegrenzte Chatbot-Nutzung – abonniere jetzt';

  @override
  String messagesUsedCount(int used, int max) {
    return '$used/$max Nachrichten diesen Monat verbraucht';
  }

  @override
  String get noConversation => 'Keine Unterhaltung';

  @override
  String get startConversationMuse =>
      'Starte eine Unterhaltung mit Muse, um persönliche Buchempfehlungen zu erhalten.';

  @override
  String get newConversation => 'Neue Unterhaltung';

  @override
  String get readingLists => 'Leselisten';

  @override
  String nBooks(int count) {
    return '$count Bücher';
  }

  @override
  String nReaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Leser',
      one: 'Leser',
    );
    return '$count $_temp0';
  }

  @override
  String nRead(int read, int total) {
    return '$read/$total gelesen';
  }

  @override
  String get deleteListTitle => 'Diese Liste löschen?';

  @override
  String deleteListMessage(String title) {
    return 'Die Liste „$title“ wird endgültig gelöscht.';
  }

  @override
  String get editButton => 'Bearbeiten';

  @override
  String get addBookToList => 'Buch hinzufügen';

  @override
  String get noBooksInList => 'Kein Buch in dieser Liste';

  @override
  String get addBooksFromLibrary =>
      'Füge Bücher aus deiner Bibliothek hinzu oder suche nach einem Titel.';

  @override
  String get removeBookTitle => 'Dieses Buch entfernen?';

  @override
  String removeBookMessage(String title) {
    return '„$title“ aus dieser Liste entfernen?';
  }

  @override
  String get removeFromLibraryTitle => 'Aus meiner Bibliothek löschen?';

  @override
  String removeFromLibraryMessage(String title) {
    return '„$title“ endgültig aus deiner Bibliothek löschen?';
  }

  @override
  String get removeFromLibraryAction => 'Löschen';

  @override
  String get bookRemovedFromLibrary => 'Buch aus deiner Bibliothek gelöscht';

  @override
  String get myListsSection => 'Meine Listen';

  @override
  String get savedLists => 'Gespeicherte Listen';

  @override
  String get noList => 'Keine Liste';

  @override
  String get createListCta =>
      'Erstelle deine eigene Leseliste oder entdecke unsere kuratierten Auswahlen.';

  @override
  String get createList => 'Liste erstellen';

  @override
  String listLimitMessage(int max) {
    return 'Du hast das Limit von $max Leselisten erreicht. Wechsle zu Premium, um beliebig viele zu erstellen!';
  }

  @override
  String get ok => 'OK';

  @override
  String get goPremium => 'Premium holen';

  @override
  String get editList => 'Liste bearbeiten';

  @override
  String get newList => 'Neue Liste';

  @override
  String get listName => 'Listenname';

  @override
  String get listNameHint => 'z. B. Bücher für diesen Sommer';

  @override
  String get iconLabel => 'Symbol';

  @override
  String get colorLabel => 'Farbe';

  @override
  String get createListBtn => 'Liste erstellen';

  @override
  String get defaultListName => 'Meine Liste';

  @override
  String get publicList => 'Öffentliche Liste';

  @override
  String get privateList => 'Private Liste';

  @override
  String get publicListDescription =>
      'Für deine Freunde in deinem Profil sichtbar';

  @override
  String get privateListDescription => 'Nur für dich sichtbar';

  @override
  String get listShareMakePublicTitle => 'Liste öffentlich machen?';

  @override
  String listShareMakePublicMessage(String title) {
    return 'Um „$title“ zu teilen, muss die Liste öffentlich sein. Jeder mit dem Link kann sie ansehen.';
  }

  @override
  String get makePublicButton => 'Öffentlich machen';

  @override
  String get listShareLinkOption => 'Link teilen';

  @override
  String get listShareLinkSubtitle => 'Webseite, auch ohne App abrufbar';

  @override
  String get listShareImageOption => 'Als Bild teilen';

  @override
  String get listShareImageSubtitle => 'Eine Karte für Instagram oder TikTok';

  @override
  String listShareText(String title, String url) {
    return '📚 Meine Liste „$title“ auf LexDay:\n$url';
  }

  @override
  String listByOwner(String name) {
    return 'Liste von $name';
  }

  @override
  String get addBooksTitle => 'Bücher hinzufügen';

  @override
  String get myLibraryTab => 'Meine Bibliothek';

  @override
  String get searchTab => 'Suchen';

  @override
  String get emptyLibrary => 'Leere Bibliothek';

  @override
  String get useSearchTab =>
      'Nutze den Tab „Suchen“, um Bücher zu finden und hinzuzufügen.';

  @override
  String get filterLibrary => 'Meine Bibliothek filtern...';

  @override
  String get searchTitleAuthor => 'Titel oder Autor suchen...';

  @override
  String get tryMoreSpecific => 'Versuche es mit einem genaueren Titel';

  @override
  String get searchByTitleAuthor => 'Suche ein Buch nach Titel oder Autor';

  @override
  String get themePickerTitle => 'Farbdesign';

  @override
  String get themePickerSubtitle =>
      'Passe die Farben der App an. Sage ist das Standarddesign, die anderen sind mit Premium verfügbar.';

  @override
  String get themePickerSettingsLabel => 'Farbdesign';

  @override
  String get noReadingSession => 'Keine Lesesession';

  @override
  String get startSessionPrompt => 'Starte eine Session, um loszulegen!';

  @override
  String get unknownBook => 'Unbekanntes Buch';

  @override
  String get inProgressTag => 'Läuft';

  @override
  String nPagesRead(int count) {
    return '$count Seiten';
  }

  @override
  String get thisWeek => 'Diese Woche';

  @override
  String get thisMonth => 'Diesen Monat';

  @override
  String get sessionTag => 'SESSION';

  @override
  String get makeVisible => 'Sichtbar machen';

  @override
  String get hideSessionBtn => 'Session ausblenden';

  @override
  String get sessionHiddenInfo => 'Session in Ranglisten und Feed ausgeblendet';

  @override
  String get bookProgression => 'Buchfortschritt';

  @override
  String get durationLabel => 'Dauer';

  @override
  String get pagesReadLabel => 'gelesene Seiten';

  @override
  String get paceLabel => 'Tempo';

  @override
  String get sessionProgression => 'Sessionfortschritt';

  @override
  String plusPages(int count) {
    return '+$count Seiten';
  }

  @override
  String get startLabel => 'Beginn';

  @override
  String get endLabel => 'Ende';

  @override
  String get timeline => 'Zeitverlauf';

  @override
  String get sessionStart => 'Sessionbeginn';

  @override
  String ofReadingDuration(String duration) {
    return '$duration Lesezeit';
  }

  @override
  String get sessionEnd => 'Sessionende';

  @override
  String get unlockInsights => '✨ Schalte deine Insights frei';

  @override
  String get deleteSessionTitle => 'Session löschen';

  @override
  String get deleteSessionMessage =>
      'Möchtest du diese Lesesession wirklich löschen? Diese Aktion ist unwiderruflich.';

  @override
  String get sessionVisible => 'Session in den Ranglisten sichtbar';

  @override
  String get errorModifying => 'Fehler bei der Änderung';

  @override
  String get sessionTooLongBanner =>
      'Diese Session dauert länger als 6 Std.: Sie zählt nicht für deinen Flow und deine Badges, bleibt aber bei diesem Buch gespeichert. Beende deine Sessions das nächste Mal früher.';

  @override
  String get sessionTooFastBanner =>
      'Das Tempo dieser Session scheint zu schnell, um in deinen Statistiken zu zählen. Sie bleibt bei diesem Buch gespeichert.';

  @override
  String get surpriseSessionBanner => 'Perfekte Session – kleiner Tagesbonus';

  @override
  String get errorDeleting => 'Fehler beim Löschen';

  @override
  String get endSessionError =>
      'Die Session kann gerade nicht beendet werden. Versuche es gleich noch einmal.';

  @override
  String get loadingError => 'Ladefehler';

  @override
  String get pagesReadByMonth => 'Gelesene Seiten pro Monat';

  @override
  String get genreDistribution => 'Genre-Verteilung';

  @override
  String get whenDoYouRead => 'Wann liest du?';

  @override
  String get favoriteSchedules => 'Deine Lieblingszeiten der Woche';

  @override
  String get yourGoals => 'Deine Ziele';

  @override
  String get noGoalDefined => 'Kein Ziel festgelegt';

  @override
  String get defineGoals => 'Ziele festlegen';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get readingReminders => 'Leseerinnerungen';

  @override
  String get remindersDescription =>
      'Bleib motiviert mit täglichen Erinnerungen, um deinen Lese-Flow aufrechtzuerhalten.';

  @override
  String get enableNotifications => 'Benachrichtigungen aktivieren';

  @override
  String get receiveDailyReminders => 'Tägliche Erinnerungen erhalten';

  @override
  String get reminderDays => 'Erinnerungstage';

  @override
  String get whichDays => 'An welchen Tagen möchtest du benachrichtigt werden?';

  @override
  String get reminderTime => 'Erinnerungszeit';

  @override
  String get whenReminder => 'Wann möchtest du die Erinnerung erhalten?';

  @override
  String get aboutNotifications => 'Über Benachrichtigungen';

  @override
  String get notificationInfo =>
      'An den gewählten Tagen erhältst du eine Benachrichtigung, die dich ans Lesen erinnert und deinen Flow erhält.';

  @override
  String get notificationCenter => 'Benachrichtigungscenter';

  @override
  String get notificationCenterDescription =>
      'Verwalte deine Benachrichtigungseinstellungen.';

  @override
  String get friendRequestNotifications => 'Freundschaftsanfragen';

  @override
  String get friendRequestNotificationsDesc =>
      'Bei neuen Freundschaftsanfragen benachrichtigt werden';

  @override
  String get emailSection => 'E-Mails';

  @override
  String get emailSectionDescription =>
      'Wähle, welche Benachrichtigungen du per E-Mail erhalten möchtest.';

  @override
  String get friendRequestEmail => 'Freundschaftsanfragen per E-Mail';

  @override
  String get friendRequestEmailDesc =>
      'E-Mail erhalten, wenn dir jemand eine Freundschaftsanfrage schickt';

  @override
  String get commentEmail => 'Kommentare per E-Mail';

  @override
  String get commentEmailDesc =>
      'E-Mail erhalten, wenn jemand eine deiner Lektüren kommentiert';

  @override
  String get pushSection => 'Push-Benachrichtigungen';

  @override
  String get pushSectionDescription => 'Benachrichtigungen auf deinem Gerät.';

  @override
  String get settingsSaved => 'Einstellungen gespeichert';

  @override
  String get myGoals => 'Meine Ziele';

  @override
  String get goalsDescription =>
      'Passe deine Ziele an, um motiviert zu bleiben und deinen Fortschritt zu verfolgen.';

  @override
  String get goalsSaved => 'Ziele gespeichert!';

  @override
  String get freeGoal => 'Freies Ziel';

  @override
  String get selectedGoals => '💡 Ausgewählte Ziele';

  @override
  String get goalPrefix => 'Ziel:';

  @override
  String get saveMyGoals => 'Meine Ziele speichern';

  @override
  String get goalsModifiable => 'Du kannst deine Ziele jederzeit ändern';

  @override
  String get upgradeToLabel => 'Upgrade auf';

  @override
  String get lexdayPremium => 'LexDay Premium';

  @override
  String get unlockPotential => 'Schöpfe das volle Potenzial deines Lesens aus';

  @override
  String get whatPremiumUnlocks => 'Was Premium freischaltet';

  @override
  String get seeLess => 'Weniger anzeigen';

  @override
  String moreFeatures(int count) {
    return '+$count Funktionen';
  }

  @override
  String get choosePlan => 'Plan wählen';

  @override
  String get cannotLoadOffers => 'Angebote konnten nicht geladen werden';

  @override
  String get startFreeTrial => 'Gratis-Testphase starten';

  @override
  String get subscribe => 'Abonnieren';

  @override
  String get freeTrialInfo =>
      '7 Tage kostenlos testen. Keine sofortige Zahlung.\nJederzeit kündbar.';

  @override
  String get monthlyBillingInfo => 'Monatliche Abrechnung. Jederzeit kündbar.';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get termsOfUse => 'Nutzungsbedingungen';

  @override
  String get welcomePremium => 'Willkommen bei LexDay Premium!';

  @override
  String get subscriptionRestored => 'Abo wiederhergestellt!';

  @override
  String get noSubscriptionFound => 'Kein Abo gefunden';

  @override
  String get featureHeader => 'FUNKTION';

  @override
  String get freeHeader => 'KOSTENLOS';

  @override
  String get premiumHeader => 'PREMIUM';

  @override
  String get alreadyFree => 'BEREITS KOSTENLOS ENTHALTEN';

  @override
  String get annual => 'Jährlich';

  @override
  String get monthly => 'Monatlich';

  @override
  String get yourReadingFlow => 'Dein Lese-Flow';

  @override
  String consecutiveDaysActive(int days) {
    return '$days Tage in Folge, aktiv';
  }

  @override
  String get daysLabel => 'Tage';

  @override
  String get currentFlow => 'Aktueller Flow';

  @override
  String get totalDays => 'Tage insgesamt';

  @override
  String get recordDays => 'Tage Rekord';

  @override
  String get flowFreeze => 'Flow-Freeze';

  @override
  String get autoFreezeActive => 'Auto-Freeze aktiv';

  @override
  String get protect => 'Schützen';

  @override
  String get unlimited => 'Unbegrenzt';

  @override
  String freezesAvailable(int count) {
    return '$count/2 verfügbar';
  }

  @override
  String get exhausted => 'Aufgebraucht';

  @override
  String get premiumAutoFreezes =>
      'Wechsle zu Premium für unbegrenzte Auto-Freezes und manuelles Freeze.';

  @override
  String get useFreezeTitle => 'Freeze verwenden?';

  @override
  String get useFreezeMessage =>
      'Damit wird dein Flow für gestern durch ein manuelles Freeze geschützt.';

  @override
  String get flowHistory => 'Flow-Verlauf';

  @override
  String get flowHistoryDescription =>
      'Navigiere monatsweise durch deinen gesamten Leseverlauf';

  @override
  String get unlockWithPremium => 'Mit Premium freischalten';

  @override
  String beatPercentile(int percentile) {
    return 'Du hast $percentile % der regelmäßigen Leser geschlagen.';
  }

  @override
  String get bravoExcl => 'Bravo! ';

  @override
  String get keepReadingTomorrow =>
      'Lies morgen weiter, um deinen Flow zu halten!';

  @override
  String get iAcceptThe => 'Ich akzeptiere die ';

  @override
  String get termsOfUseLink => 'Allgemeinen Nutzungsbedingungen';

  @override
  String get ofLexDay => ' von LexDay';

  @override
  String readingNow(String label) {
    return 'Liest gerade · $label';
  }

  @override
  String get amazon => 'Amazon';

  @override
  String get libraryTitle => 'Bibliothek';

  @override
  String get librarySubtitle => 'deine Sammlung';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterReading => 'Läuft';

  @override
  String get filterRead => 'Gelesen';

  @override
  String get filterMyLists => 'Meine Listen';

  @override
  String get seeAll => 'Alle ansehen';

  @override
  String get currentlyReading => 'Läuft';

  @override
  String get readBooks => 'Gelesen';

  @override
  String get noCurrentlyReading => 'Kein Buch in Arbeit';

  @override
  String get noReadBooks => 'Kein gelesenes Buch';

  @override
  String get allReadingBooks => 'Bücher in Arbeit';

  @override
  String get allFinishedBooks => 'Gelesene Bücher';

  @override
  String get newSessionSubtitle => 'NEUE SESSION';

  @override
  String get startSessionTitle => 'Starten';

  @override
  String get startFromBeginning => 'Von vorn beginnen';

  @override
  String addBookManuallyCta(String query) {
    return '„$query“ manuell hinzufügen';
  }

  @override
  String get titleAuthorRequired => 'Titel und Autor erforderlich';

  @override
  String get cameraPermissionDenied => 'Kamerazugriff verweigert';

  @override
  String get cameraPermissionHint =>
      'Erlaube die Kamera in den Einstellungen zum Scannen oder suche das Buch über den Titel.';

  @override
  String get searchByTitleButton => 'Nach Titel suchen';

  @override
  String get scanBookCta => 'Buch scannen';

  @override
  String get endActiveSessionCta => 'Laufende Session beenden';

  @override
  String get referralSection => 'Empfehlung';

  @override
  String get referralInvite => 'Freund einladen · 14 Tage gratis';

  @override
  String get whatPageAreYouAt => 'AUF WELCHER SEITE BIST DU?';

  @override
  String get scanPageBtn => 'Seite scannen';

  @override
  String get galleryPageBtn => 'Galerie';

  @override
  String get launchSessionBtn => 'Session starten';

  @override
  String continueFromPage(int page) {
    return 'Ab Seite $page fortfahren';
  }

  @override
  String lastSessionPage(int page) {
    return 'Letzte Session – Seite $page';
  }

  @override
  String pagesProgress(int current, int total) {
    return '$current / $total Seiten';
  }

  @override
  String get noPreviousSession => 'Erste Session';

  @override
  String sharedByUser(String name) {
    return 'Geteilt von $name';
  }

  @override
  String get sessionAnnotations => 'Notizen der Session';

  @override
  String get annotateButton => 'Notieren';

  @override
  String get comments => 'Kommentare';

  @override
  String get writeComment => 'Kommentar schreiben...';

  @override
  String get commentBeingValidated => 'Kommentar wird geprüft...';

  @override
  String get commentPending => 'Ausstehend';

  @override
  String get noCommentsYet => 'Noch keine Kommentare';

  @override
  String get beFirstToComment => 'Sei der Erste, der kommentiert!';

  @override
  String get replyAction => 'Antworten';

  @override
  String replyingTo(String name) {
    return 'Antwort an $name';
  }

  @override
  String get send => 'Senden';

  @override
  String get reactionPremiumOnly => 'Reaktion nur für Premium-Mitglieder';

  @override
  String get nearbyBookstores => 'Buchhandlungen in der Nähe';

  @override
  String get noBookstoresFound => 'Keine Buchhandlung in der Nähe gefunden';

  @override
  String get bookstoresLoadError =>
      'Buchhandlungen konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get openNow => 'Geöffnet';

  @override
  String get closed => 'Geschlossen';

  @override
  String get navigate => 'Route';

  @override
  String get searchingBookstores => 'Buchhandlungen werden gesucht...';

  @override
  String get loadMoreBookstores => 'Mehr Buchhandlungen anzeigen';

  @override
  String get offlineBanner =>
      'Offline – Sessions werden automatisch synchronisiert';

  @override
  String get updateAvailableBanner =>
      'Eine neue Version von LexDay ist verfügbar';

  @override
  String get updateAvailableAction => 'Aktualisieren';

  @override
  String get sessionSavedOffline =>
      'Session offline gespeichert. Sie wird bei der nächsten Verbindung synchronisiert.';

  @override
  String offlineSyncSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sessions synchronisiert',
      one: '1 Session synchronisiert',
    );
    return '$_temp0';
  }

  @override
  String get markAllRead => 'Alle lesen';

  @override
  String get newNotifications => 'Neu';

  @override
  String get recentNotifications => 'Kürzlich';

  @override
  String get noNotifications => 'Keine Benachrichtigungen';

  @override
  String get noNotificationsDesc =>
      'Du wirst über Likes, Kommentare und Freundschaftsanfragen benachrichtigt';

  @override
  String get notifTypeFriends => 'Freunde';

  @override
  String get notifTypeLike => 'Like';

  @override
  String get notifTypeComment => 'Kommentar';

  @override
  String get notifTypeClub => 'Club';

  @override
  String get accept => 'Annehmen';

  @override
  String get ignore => 'Ignorieren';

  @override
  String sentYouFriendRequest(String name) {
    return '$name hat dir eine Freundschaftsanfrage gesendet';
  }

  @override
  String sentGroupJoinRequest(String name, String groupName) {
    return '$name möchte $groupName beitreten';
  }

  @override
  String likedYourReading(String name, String bookTitle) {
    return '$name gefällt deine Lektüre von $bookTitle';
  }

  @override
  String commentedYourReading(String name, String bookTitle) {
    return '$name hat deine Lektüre von $bookTitle kommentiert';
  }

  @override
  String repliedYourComment(String name, String bookTitle) {
    return '$name hat auf deinen Kommentar zu $bookTitle geantwortet';
  }

  @override
  String get prizeSelections => 'LexDay-Auswahlen';

  @override
  String get prizeSelectionsSubtitle => 'Offizielle Literaturpreise';

  @override
  String get officialLexDay => 'Offiziell von LexDay';

  @override
  String get bookSummary => 'Buchzusammenfassung';

  @override
  String get noDescriptionAvailable =>
      'Für dieses Buch ist keine Zusammenfassung verfügbar.';

  @override
  String get buyOnAmazon => 'Bei Amazon kaufen';

  @override
  String get amazonAffiliateDisclosure =>
      'Als Amazon-Partner verdiene ich an qualifizierten Verkäufen.';

  @override
  String get requestToJoin => 'Beitritt anfragen';

  @override
  String get joinRequestSent => 'Anfrage gesendet!';

  @override
  String get joinRequestPending => 'Anfrage ausstehend…';

  @override
  String get joinRequestCancelled => 'Anfrage zurückgezogen';

  @override
  String joinRequestAccepted(String name) {
    return '$name wurde in den Club aufgenommen';
  }

  @override
  String joinRequestRejected(String name) {
    return 'Beitrittsanfrage von $name abgelehnt';
  }

  @override
  String pendingJoinRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausstehende Anfragen',
      one: '1 ausstehende Anfrage',
    );
    return '$_temp0';
  }

  @override
  String get reject => 'Ablehnen';

  @override
  String get readingForLabel => 'ICH LESE FÜR';

  @override
  String get readingForJustMe => 'Mich';

  @override
  String get readingForDaughter => 'Meine Tochter';

  @override
  String get readingForSon => 'Meinen Sohn';

  @override
  String get readingForFriend => 'Einen Freund / eine Freundin';

  @override
  String get readingForGrandmother => 'Meine Großmutter';

  @override
  String get readingForGrandfather => 'Meinen Großvater';

  @override
  String get readingForPartner => 'Meinen Partner / meine Partnerin';

  @override
  String get readingForFather => 'Meinen Vater';

  @override
  String get readingForMother => 'Meine Mutter';

  @override
  String get readingForOther => 'Andere';

  @override
  String get readingForAddPrompt => 'Für jemanden gelesen?';

  @override
  String readingForDisplay(String person) {
    return 'Gelesen für $person';
  }

  @override
  String readWithDisplay(String person) {
    return 'Gelesen mit $person';
  }

  @override
  String get readingForStatsTitle => 'Gemeinsame Lektüren';

  @override
  String get readingForStatsSubtitle => 'Zeit, die du für deine Liebsten liest';

  @override
  String readingForNoStats(String person) {
    return 'Du hast noch keine Lesesession für $person';
  }

  @override
  String readingForSessions(int count) {
    return '$count Sessions';
  }

  @override
  String readingForMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String readingForPages(int pages) {
    return '$pages Seiten';
  }

  @override
  String get refreshCovers => 'Cover aktualisieren';

  @override
  String get refreshingCovers => 'Wird aktualisiert…';

  @override
  String coversRefreshed(int count) {
    return '$count Cover aktualisiert';
  }

  @override
  String get coversUpToDate => 'Alle Cover sind bereits aktuell';

  @override
  String get friendsLabel => 'Freunde';

  @override
  String get kindleLoginTitle => 'Kindle-Anmeldung';

  @override
  String get kindleTrustBanner =>
      'Direkte Verbindung zu Amazon. Deine Zugangsdaten laufen nie über LexDay.';

  @override
  String kindleBooksFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bücher gefunden',
      one: 'Buch gefunden',
    );
    return '$_temp0';
  }

  @override
  String get kindleStepLibrary => 'Bücher';

  @override
  String get kindleStepInsights => 'Statistiken';

  @override
  String get kindleStepImport => 'Import';

  @override
  String get kindlePhaseLoginTitle => 'Melde dich bei Amazon an';

  @override
  String get kindlePhaseLoginSubtitle =>
      'Deine Zugangsdaten bleiben bei Amazon,\nwir haben nie Zugriff darauf.';

  @override
  String get kindlePhaseConnectingTitle => 'Verbindung erfolgreich!';

  @override
  String get kindlePhaseConnectingSubtitle =>
      'Weiterleitung zu deiner Bibliothek…';

  @override
  String get kindlePhaseLibraryTitle => 'Deine Bücher werden abgerufen…';

  @override
  String get kindlePhaseLibrarySubtitle =>
      'Wir durchsuchen deine Kindle-Bibliothek.';

  @override
  String get kindlePhaseInsightsTitle =>
      'Deine Gewohnheiten werden analysiert…';

  @override
  String get kindlePhaseInsightsSubtitle =>
      'Wir rufen deine Lesestatistiken ab.';

  @override
  String get kindlePhaseImportingTitle => 'Import läuft…';

  @override
  String get kindlePhaseImportingSubtitle =>
      'Deine Bücher kommen in deine LexDay-Bibliothek.';

  @override
  String get kindlePhaseDoneTitle => 'Alles bereit!';

  @override
  String get kindlePhaseDoneSubtitle =>
      'Deine Kindle-Bibliothek ist synchronisiert.';

  @override
  String get kindleOnboardingTitle => 'Verbinde deinen Kindle';

  @override
  String get kindleOnboardingSubtitle =>
      'Importiere deine Kindle-Bibliothek automatisch.\nDeine Zugangsdaten bleiben bei Amazon,\nwir haben nie Zugriff darauf.';

  @override
  String get kindleOnboardingButton => 'Meinen Kindle verbinden';

  @override
  String get kindleOnboardingSkip => 'Diesen Schritt überspringen';

  @override
  String get kindlePhaseErrorTitle =>
      'Die Synchronisierung hat zu lange gedauert';

  @override
  String get kindlePhaseErrorSubtitle =>
      'Amazon hat nicht rechtzeitig geantwortet.\nDu kannst es erneut versuchen, das dauert meist nur wenige Sekunden.';

  @override
  String get kindleRetryButton => 'Erneut versuchen';

  @override
  String get kindleReviewTitle => 'Wähle deine Bücher';

  @override
  String get kindleReviewSubtitle =>
      'Entferne den Haken bei Büchern, die nicht in deiner LexDay-Bibliothek erscheinen sollen.';

  @override
  String get kindleReviewSelectAll => 'Alle auswählen';

  @override
  String get kindleReviewDeselectAll => 'Alle abwählen';

  @override
  String kindleReviewSelectedCount(int selected, int total) {
    return '$selected/$total ausgewählt';
  }

  @override
  String kindleReviewImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher importieren',
      one: '1 Buch importieren',
      zero: 'Keine Bücher zum Importieren',
    );
    return '$_temp0';
  }

  @override
  String get kindleReviewStatusReading => 'Läuft';

  @override
  String get kindleReviewStatusFinished => 'Beendet';

  @override
  String get kindleReviewStatusToRead => 'Zu lesen';

  @override
  String get premiumFeature => 'Premium-Funktion';

  @override
  String get unlockFeatureWith => 'Mit Premium freischalten';

  @override
  String get premiumUpsellCta => 'Premium entdecken';

  @override
  String get billingIssueTitle => 'Zahlungsproblem';

  @override
  String get billingIssueSubtitle =>
      'Prüfe dein Zahlungsmittel, um fortzufahren';

  @override
  String savingsPercent(int percent) {
    return 'Spare $percent %';
  }

  @override
  String get trialBadge => '7 Tage gratis';

  @override
  String get perMonth => '/Monat';

  @override
  String thenPerYear(String price) {
    return 'dann $price/Jahr';
  }

  @override
  String get noCommitment => 'Ohne Bindung';

  @override
  String get recommended => '✦ Empfohlen';

  @override
  String get freeIncludedSessions => 'Unbegrenzte Sessions';

  @override
  String get freeIncludedLibrary => 'Unbegrenzte Bibliothek';

  @override
  String get freeIncludedStats => 'Vollständige Statistiken & Lese-Tracking';

  @override
  String get freeIncludedFeed => 'Social Feed';

  @override
  String get freeIncludedGoals => 'Grundlegende Ziele & Badges';

  @override
  String get freeIncludedWrapped => 'Monatlicher & jährlicher Wrapped';

  @override
  String get freeIncludedWidget => 'iOS-Widget';

  @override
  String get fabTooltip => 'Lesesession starten';

  @override
  String get shareMySession => 'Meine Session teilen';

  @override
  String get saveImage => 'Bild speichern';

  @override
  String get imageSaved => 'Bild gespeichert';

  @override
  String get staleSessionModalTitle => 'Laufende Session';

  @override
  String get staleSessionModalBody =>
      'Du hast eine aktive Lesesession. Bist du fertig mit Lesen?';

  @override
  String get staleSessionFinishButton => 'Beenden';

  @override
  String get staleSessionContinueButton => 'Fortsetzen';

  @override
  String get staleSessionNotifTitle => 'Lesesession läuft';

  @override
  String get staleSessionNotifBody =>
      'Du hast eine Lesesession offen gelassen. Bist du fertig?';

  @override
  String wrappedBannerTitle(String month) {
    return 'Dein Wrapped für $month ist da!';
  }

  @override
  String get wrappedBannerSubtitle => 'Tauche ein in deinen Monat in Zahlen';

  @override
  String get wrappedBannerDismiss => 'Schließen';

  @override
  String get groupLibrary => 'Bibliothek';

  @override
  String get groupLibrarySubtitle => 'Leselisten des Clubs';

  @override
  String get groupLibraryEmpty => 'Noch keine Liste';

  @override
  String get groupLibraryEmptyHint =>
      'Erstelle eine erste Liste, um deine Lektüren mit dem Club zu teilen.';

  @override
  String get groupLibraryViewAll => 'Alle ansehen';

  @override
  String get groupLibraryNewList => 'Neue Liste';

  @override
  String get groupLibraryListTitle => 'Listenname';

  @override
  String get groupLibraryListTitlePlaceholder => 'z. B. Sommerlektüre';

  @override
  String get groupLibraryListDescription => 'Beschreibung (optional)';

  @override
  String get groupLibraryListDescriptionPlaceholder => 'Wofür ist diese Liste?';

  @override
  String get groupLibraryCreateList => 'Liste erstellen';

  @override
  String get groupLibraryDeleteList => 'Liste löschen';

  @override
  String groupLibraryDeleteListConfirm(String title) {
    return '„$title“ löschen? Die enthaltenen Bücher werden aus der Liste entfernt.';
  }

  @override
  String groupLibraryBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher',
      one: '1 Buch',
      zero: 'Keine Bücher',
    );
    return '$_temp0';
  }

  @override
  String get groupLibraryAddBook => 'Buch hinzufügen';

  @override
  String get groupLibraryAddBookFromLibrary => 'Aus meiner Bibliothek';

  @override
  String get groupLibraryAddBookFromSearch => 'Buch suchen';

  @override
  String get groupLibraryRemoveBook => 'Aus der Liste entfernen';

  @override
  String get groupLibraryListEmpty => 'Kein Buch in dieser Liste';

  @override
  String get groupLibraryListEmptyHint =>
      'Tippe auf „+“, um ein Buch hinzuzufügen.';

  @override
  String groupLibraryAddedBy(String name) {
    return 'Hinzugefügt von $name';
  }

  @override
  String groupLibraryCreatedBy(String name) {
    return 'Erstellt von $name';
  }

  @override
  String get reportSheetTitle => 'Melden';

  @override
  String get reportSheetSubtitle =>
      'Sag uns, was nicht stimmt. Meldungen sind vertraulich und werden von unserem Team geprüft.';

  @override
  String get reportDetailsLabel => 'Weitere Details (optional)';

  @override
  String get reportDetailsHint =>
      'Gib Kontext an, damit wir schneller moderieren können…';

  @override
  String get reportSubmitButton => 'Meldung senden';

  @override
  String get reportSubmittedMessage =>
      'Meldung gesendet. Danke, dass du die Community schützt.';

  @override
  String get reportAlreadySubmittedMessage =>
      'Du hast diesen Inhalt bereits gemeldet.';

  @override
  String get reportNotAuthenticatedMessage =>
      'Du musst angemeldet sein, um zu melden.';

  @override
  String get reportErrorMessage =>
      'Die Meldung konnte nicht gesendet werden. Versuche es erneut.';

  @override
  String get reportReasonSpam => 'Spam oder Irreführung';

  @override
  String get reportReasonHarassment => 'Belästigung oder Mobbing';

  @override
  String get reportReasonHateSpeech => 'Hassrede';

  @override
  String get reportReasonSexualContent => 'Sexuelle oder explizite Inhalte';

  @override
  String get reportReasonViolence => 'Gewalt oder gefährliches Verhalten';

  @override
  String get reportReasonSelfHarm => 'Selbstverletzung oder Suizid';

  @override
  String get reportReasonMisinformation => 'Falschinformation';

  @override
  String get reportReasonImpersonation => 'Identitätsmissbrauch';

  @override
  String get reportReasonIllegal => 'Illegale Aktivität';

  @override
  String get reportReasonOther => 'Anderer Grund';

  @override
  String get reportUserAction => 'Diesen Nutzer melden';

  @override
  String get reportCommentAction => 'Kommentar melden';

  @override
  String get reportActivityAction => 'Diesen Beitrag melden';

  @override
  String get blockUserAction => 'Nutzer blockieren';

  @override
  String get unblockUserAction => 'Blockierung aufheben';

  @override
  String blockUserConfirmTitle(String name) {
    return '$name blockieren?';
  }

  @override
  String get blockUserConfirmMessage =>
      'Diese Person kann dich nicht mehr finden oder mit dir interagieren, und du siehst ihre Inhalte nicht mehr. Wenn ihr befreundet wart, wird die Freundschaft beendet.';

  @override
  String get blockUserConfirmCta => 'Blockieren';

  @override
  String get userBlockedMessage => 'Nutzer blockiert.';

  @override
  String get userUnblockedMessage => 'Blockierung aufgehoben.';

  @override
  String get blockUserErrorMessage =>
      'Der Nutzer konnte nicht blockiert werden. Versuche es erneut.';

  @override
  String get blockedUsersTitle => 'Blockierte Nutzer';

  @override
  String get blockedUsersEmpty => 'Du hast niemanden blockiert.';

  @override
  String get manualSearchTitle => 'Buch suchen';

  @override
  String get manualSearchHint => 'Titel, Autor oder ISBN';

  @override
  String get manualSearchClear => 'Löschen';

  @override
  String get manualSearchRetry => 'Erneut versuchen';

  @override
  String get manualSearchEmptyTitle =>
      'Finde dein Buch mit ein paar Buchstaben';

  @override
  String get manualSearchEmptyHint =>
      'Gib einen Titel, einen Autor oder eine ISBN ein. Vorschläge erscheinen beim Tippen.';

  @override
  String get manualSearchTipTitle => 'Z. B. „Harry Potter Stein der Weisen“';

  @override
  String get manualSearchTipAuthor =>
      'Z. B. „Harari Eine kurze Geschichte der Menschheit“';

  @override
  String get manualSearchTipIsbn =>
      'Du kannst auch eine ISBN einfügen (10 oder 13 Ziffern)';

  @override
  String get manualSearchTrendingTitle => 'Aktuelle Trends';

  @override
  String get manualSearchNoResults => 'Kein Buch gefunden';

  @override
  String get manualSearchNoResultsHint =>
      'Versuche eine andere Schreibweise, ergänze den Autorennamen oder entferne Wörter.';

  @override
  String get totalPagesUnknownLabel => 'Gesamtseitenzahl';

  @override
  String get totalPagesUnknownHint =>
      'Für dieses Buch haben wir sie nicht – gib sie ein, um deinen Fortschritt zu verfolgen.';

  @override
  String get totalPagesPlaceholder => 'z. B. 320';

  @override
  String get totalPagesSaveBtn => 'Speichern';

  @override
  String get totalPagesSaved => 'Seitenzahl gespeichert ✓';

  @override
  String get totalPagesSaveError =>
      'Speichern nicht möglich. Versuche es erneut.';

  @override
  String get totalPagesInvalid => 'Gib eine gültige Zahl ein (> 0).';

  @override
  String get statsPageTitle => 'Statistiken';

  @override
  String get statsPageHeading => 'Lesestatistiken';

  @override
  String get statsPageComingSoon => 'Funktion folgt bald';

  @override
  String get allBadgesPageTitle => 'Meine Badges';

  @override
  String get badgesFilterAll => 'Alle';

  @override
  String get badgeUnlockWhy => 'Warum du ihn bekommen hast';

  @override
  String get peopleYouMayKnowPageTitle => 'Entdecken';

  @override
  String get addBookPageTitle => 'Buch hinzufügen';

  @override
  String get addBookSearchHeading => 'Google-Books-Suche';

  @override
  String get addBookSearchHint => 'Titel, Autor oder ISBN';

  @override
  String get addBookSaveBtn => 'Speichern';

  @override
  String get startReadingPageTitle => 'Lesesession starten';

  @override
  String get startReadingSelectedBook => 'Ausgewähltes Buch';

  @override
  String get feedSectionListsForYou => 'Listen für dich';

  @override
  String get feedSectionTrending => 'Trends';

  @override
  String get feedSectionPublicClubs => 'Öffentliche Clubs zum Entdecken';

  @override
  String get feedGuestCtaTitle => 'Werde Teil von LexDay';

  @override
  String get feedGuestCtaSubtitle =>
      'Verfolge deine Lektüren, deine Freunde, deine Ziele.';

  @override
  String get legalNoticeTitle => 'Impressum';

  @override
  String get onboardingHabitQuestion => 'Wie liest du\nam häufigsten?';

  @override
  String get onboardingHabitEreaderLabel => 'E-Reader';

  @override
  String get onboardingHabitEreaderSubtitle => 'Kindle, Kobo...';

  @override
  String get onboardingHabitPaperLabel => 'Papier';

  @override
  String get onboardingHabitPaperSubtitle => 'Gedruckte Bücher';

  @override
  String get onboardingHabitMixLabel => 'Ein Mix';

  @override
  String get onboardingHabitMixSubtitle => 'Beides!';

  @override
  String get autoFreezeUsedTitle => 'Dein Flow wurde geschützt!';

  @override
  String autoFreezeUsedBody(int days) {
    return 'Ein automatisches Freeze hat deine $days-Tage-Serie gerettet. Lies heute ein paar Seiten, damit sie weitergeht.';
  }

  @override
  String get autoFreezeUsedCta => 'Meine Serie fortsetzen';

  @override
  String get feedGoalsCardTitle => 'Meine Ziele';

  @override
  String get feedGoalsCta => 'Setze dir ein Leseziel';

  @override
  String get rateBookSheetTitle => 'Dieses Buch bewerten';

  @override
  String rateBookSheetTitleWithBook(String title) {
    return 'Du hast „$title“ beendet!';
  }

  @override
  String get rateBookSheetSubtitle => 'Wie hat es dir gefallen?';

  @override
  String get bookRatingSaved => 'Bewertung gespeichert!';

  @override
  String get bookRatingError => 'Bewertung konnte nicht gespeichert werden';

  @override
  String get yourRating => 'Meine Bewertung';

  @override
  String get rateThisBook => 'Dieses Buch bewerten';

  @override
  String get rateBookRefine => 'Verfeinere deine Meinung';

  @override
  String get criteriaWriting => 'Schreibstil';

  @override
  String get criteriaStory => 'Handlung';

  @override
  String get criteriaPace => 'Tempo';

  @override
  String get criteriaDifficulty => 'Schwierigkeit';

  @override
  String get criteriaLevelWeak => 'Naja';

  @override
  String get criteriaLevelGood => 'Gut';

  @override
  String get criteriaLevelExcellent => 'Ausgezeichnet';

  @override
  String get paceSlow => 'Langsam';

  @override
  String get paceBalanced => 'Ausgewogen';

  @override
  String get paceFast => 'Atemlos';

  @override
  String get difficultyEasy => 'Leicht';

  @override
  String get difficultyMedium => 'Mittel';

  @override
  String get difficultyHard => 'Anspruchsvoll';

  @override
  String get emotionTagsLabel => 'Dieses Buch war…';

  @override
  String get emotionMoving => 'Erschütternd';

  @override
  String get emotionFunny => 'Lustig';

  @override
  String get emotionInstructive => 'Lehrreich';

  @override
  String get emotionComforting => 'Tröstlich';

  @override
  String get emotionDisturbing => 'Verstörend';

  @override
  String get emotionGripping => 'Fesselnd';

  @override
  String get emotionInspiring => 'Inspirierend';

  @override
  String get emotionDark => 'Düster';

  @override
  String get emotionPoetic => 'Poetisch';

  @override
  String get emotionMindBlowing => 'Umwerfend';

  @override
  String get reviewHint => 'Deine Meinung in wenigen Worten…';

  @override
  String get wouldRecommendLabel => 'Ich empfehle es';

  @override
  String get wouldRereadLabel => 'Ich würde es noch einmal lesen';

  @override
  String get shareWithFriends => 'Mit meinen Freunden teilen';

  @override
  String get feedRatedBook => 'hat ein Buch bewertet';

  @override
  String get feedRecommendedBadge => 'Empfohlen';

  @override
  String get filterAbandoned => 'Abgebrochen';

  @override
  String get abandonedBooks => 'Abgebrochene Bücher';

  @override
  String get noAbandonedBooks => 'Keine abgebrochenen Bücher';

  @override
  String get abandonBookAction => 'Dieses Buch abbrechen';

  @override
  String get abandonBookConfirmTitle => 'Dieses Buch abbrechen?';

  @override
  String get abandonBookConfirmBody =>
      'Du kannst es später aus deiner Bibliothek wieder aufnehmen.';

  @override
  String get abandonBookConfirmYes => 'Ja, ich höre auf';

  @override
  String get abandonSheetTitle => 'Du brichst dieses Buch ab';

  @override
  String get abandonSheetSubtitle =>
      'Trotzdem eine Bewertung? Das ist optional.';

  @override
  String get watchCatchupTitle => 'Lesen mit deiner Watch';

  @override
  String watchCatchupBody(int minutes) {
    return '$minutes Min. von deiner Apple Watch aufgezeichnet. Ergänze die Seiten, um deinen Fortschritt zu aktualisieren.';
  }

  @override
  String get watchCatchupStartPage => 'Startseite';

  @override
  String get watchCatchupEndPage => 'Endseite';

  @override
  String get watchCatchupScan => 'Seite scannen';

  @override
  String get watchCatchupSave => 'Speichern';

  @override
  String get watchCatchupSkip => 'Ignorieren';

  @override
  String get watchCatchupEnterPages => 'Gib die Start- und Endseite an.';

  @override
  String get watchCatchupOcrFailed =>
      'Seitenzahl nicht erkannt, versuche es erneut oder gib sie manuell ein.';

  @override
  String get watchCatchupError =>
      'Speichern nicht möglich. Versuche es erneut.';

  @override
  String get addPastSessionButton => 'Vergangene Lektüre hinzufügen';

  @override
  String get addPastSessionTitle => 'Vergangene Lektüre';

  @override
  String get addPastSessionDuration => 'Wie lange hast du gelesen?';

  @override
  String get addPastSessionCustomDuration => 'Dauer (Minuten)';

  @override
  String get addPastSessionToday => 'Heute';

  @override
  String get addPastSessionSave => 'Lektüre speichern';

  @override
  String get addPastSessionSaved => 'Lektüre gespeichert!';

  @override
  String get addPastSessionEnterDuration => 'Gib die Dauer deiner Lektüre an.';

  @override
  String get addPastSessionBackdatedInfo =>
      'Diese Lektüre zählt für deine Statistiken, aber nicht für deinen Flow.';

  @override
  String get addPastSessionTooShortWarning =>
      'Weniger als 2 Min. oder keine Seite: Diese Lektüre zählt nicht für deinen Flow.';

  @override
  String get addPastSessionActiveSessionError =>
      'Beende zuerst deine laufende Session zu diesem Buch.';

  @override
  String scanIsbnDetected(String code) {
    return 'ISBN erkannt: $code';
  }

  @override
  String get scanNoBookForIsbn =>
      'Kein Buch zu dieser ISBN gefunden. Versuche den Cover-Scan.';

  @override
  String scanSearchError(String error) {
    return 'Suchfehler: $error';
  }

  @override
  String get scanNoTextDetected => 'Kein Text auf dem Cover erkannt.';

  @override
  String get scanNoBookFound =>
      'Kein Buch gefunden. Versuche die manuelle Suche.';

  @override
  String get scanIsbnTitle => 'ISBN scannen';

  @override
  String get scanCoverTitle => 'Cover scannen';

  @override
  String get manualSearchTooltip => 'Manuelle Suche';

  @override
  String get coverLabel => 'Cover';

  @override
  String get scanPaused => 'Scanner pausiert';

  @override
  String get scanPointCamera => 'Richte die Kamera auf den ISBN-Barcode';

  @override
  String get scanBarcodeHint =>
      '(auf der Rückseite des Buchs, beginnt mit 978 oder 979)';

  @override
  String get scanNoBarcodeHint => 'Kein Barcode? Nutze den Tab „Cover“';

  @override
  String get scanAnalyzingCover => 'Cover wird analysiert...';

  @override
  String get scanScannedCover => 'Gescanntes Cover:';

  @override
  String get scanDetectedText => 'Erkannter Text';

  @override
  String get scanPhotographCover => 'Fotografiere das Cover';

  @override
  String get scanCoverExplain => 'Wir erkennen den Titel und finden das Buch';

  @override
  String get scanStepDetection => 'Erkennung';

  @override
  String get scanStepSearch => 'Suche';

  @override
  String get scanIsbnAutoDetect =>
      'Ist die ISBN sichtbar, wird sie automatisch erkannt';

  @override
  String get scanResults => 'Ergebnisse:';

  @override
  String bookAddedShort(String title) {
    return '$title hinzugefügt';
  }

  @override
  String get emptyLibraryUseSearch =>
      'Nutze den Tab „Suchen“, um Bücher zu finden und hinzuzufügen.';

  @override
  String get searchBookByTitleAuthorHint =>
      'Suche ein Buch nach Titel oder Autor';

  @override
  String get chooseCoverTitle => 'Cover wählen';

  @override
  String get noCoversAvailable => 'Keine Cover verfügbar';

  @override
  String get coversComingSoon => 'Die Bibliothek wird bald erweitert.';

  @override
  String get bookHiddenFromOthers => 'Buch für andere Nutzer ausgeblendet';

  @override
  String get bookVisibleToOthers => 'Buch für andere Nutzer sichtbar';

  @override
  String get errorUpdating => 'Fehler beim Aktualisieren';

  @override
  String get markBookFinishedQuestion => 'Dieses Buch als beendet markieren?';

  @override
  String get bookMarkedFinished => 'Buch als beendet markiert!';

  @override
  String get bookHiddenTooltip => 'Buch für andere ausgeblendet';

  @override
  String get hideBookTooltip => 'Dieses Buch ausblenden';

  @override
  String get kindleBook => 'Kindle-Buch';

  @override
  String get scannedBook => 'Gescanntes Buch';

  @override
  String get addGenre => 'Genre hinzufügen';

  @override
  String sessionStartedAtPage(int page) {
    return 'Begonnen auf Seite $page';
  }

  @override
  String sinceDuration(String duration) {
    return 'Seit $duration';
  }

  @override
  String get endThisReading => 'Diese Lektüre beenden';

  @override
  String get progressPhotoHint =>
      'Verfolge deinen Fortschritt, indem du ein Foto machst oder die Seitenzahl eingibst.';

  @override
  String get markAsFinished => 'Als beendet markieren';

  @override
  String currentlyAtPage(String page) {
    return 'Aktuell auf Seite $page';
  }

  @override
  String remainingAiSummaries(int count, int max) {
    return '$count/$max Zusammenfassungen übrig';
  }

  @override
  String get noAnnotationsForBook =>
      'Keine Notizen zu diesem Buch.\nNotiere während deiner Sessions!';

  @override
  String aiSheetExplain(int count) {
    return 'Die KI analysiert deine $count Notizen und erstellt eine persönliche Lesenotiz: Kernthemen, prägnante Zitate, Fortschritt und Zusammenfassung.';
  }

  @override
  String get generateMySheet => 'Meine Notiz erstellen';

  @override
  String get regenerate => 'Neu erstellen';

  @override
  String get sheetTakeaways => 'Wichtige Erkenntnisse';

  @override
  String get sheetOpenQuestions => 'Offene Fragen';

  @override
  String get sheetSentToNotion => 'Notiz an Notion gesendet!';

  @override
  String get aiSummaryLabel => 'KI-Zusammenfassung';

  @override
  String get summarizing => 'Zusammenfassung läuft...';

  @override
  String get summarizeAction => 'Zusammenfassen';

  @override
  String usedMonthlySummaries(int count) {
    return 'Du hast deine $count Zusammenfassungen dieses Monats verbraucht';
  }

  @override
  String get premiumSummariesUpsell =>
      'Wechsle zu Premium, um alle deine Passagen unbegrenzt zusammenzufassen';

  @override
  String get retryNextMonth => 'Nächsten Monat erneut versuchen';

  @override
  String addedToListNamed(String title) {
    return 'Zu „$title“ hinzugefügt';
  }

  @override
  String get barcodeLabel => 'Barcode';

  @override
  String get scanStepPhoto => 'Foto';

  @override
  String get chooseGenre => 'Genre wählen';

  @override
  String get profileCurrentSection => 'Aktuell';

  @override
  String profileCurrentSince(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'seit $count Tagen',
      one: 'seit 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String profilePageProgress(int current, int total) {
    return 'S. $current / $total';
  }

  @override
  String get profileFavoritesSection => 'Seine Lieblingsbücher';

  @override
  String get profileCommonSection => 'Ihr habt beide gelesen';

  @override
  String get profileCommonSubtitle =>
      'Bücher, die in euren beiden Bibliotheken stehen';

  @override
  String get profileYouLabel => 'Du';

  @override
  String get profileLibrarySection => 'Seine Bibliothek';

  @override
  String get profileToReadChip => 'Wunschliste';

  @override
  String get profileSeeFullLibrary => 'Ganze Bibliothek ansehen';

  @override
  String memberSinceDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mitglied seit $count Tagen',
      one: 'Mitglied seit 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String memberSinceWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mitglied seit $count Wochen',
      one: 'Mitglied seit 1 Woche',
    );
    return '$_temp0';
  }

  @override
  String memberSinceMonths(int count) {
    return 'Mitglied seit $count Monaten';
  }

  @override
  String memberSinceYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mitglied seit $count Jahren',
      one: 'Mitglied seit 1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String get profileTheirRating => 'Seine Bewertung';

  @override
  String sessionPageRange(int start, int end) {
    return 'S. $start → $end';
  }

  @override
  String get chooseNameTitle => 'Wie möchtest du erscheinen?';

  @override
  String get chooseNameSubtitle =>
      'Das ist der Name, den deine Freunde und andere Leser auf LexDay sehen.';

  @override
  String get nameRejected =>
      'Dieser Name konnte nicht akzeptiert werden. Versuche einen anderen.';

  @override
  String get feedbackTooltip => 'Feedback geben';

  @override
  String get feedbackSheetTitle => 'Feedback geben';

  @override
  String get feedbackSheetSubtitle =>
      'Ein Bug, eine Idee, etwas, das dich stört? Sag es uns – jedes Feedback hilft uns, LexDay zu verbessern.';

  @override
  String get feedbackMessageLabel => 'Deine Nachricht';

  @override
  String get feedbackMessageHint => 'Schreibe hier dein Feedback…';

  @override
  String get feedbackSubmitButton => 'Senden';

  @override
  String get feedbackSentMessage => 'Danke für dein Feedback!';

  @override
  String get feedbackErrorMessage =>
      'Dein Feedback konnte nicht gesendet werden. Versuche es erneut.';

  @override
  String get fabLogPastRead => 'Gelesen';

  @override
  String get highlightTitle => 'Passage markieren';

  @override
  String get highlightAnalyzing => 'Foto wird gelesen…';

  @override
  String get highlightHint => 'Fahre mit dem Finger über die Passage';

  @override
  String get highlightNoText =>
      'Kein Text erkannt. Versuche ein schärferes Foto oder lass die KI die Seite erneut lesen.';

  @override
  String get highlightSelectAll => 'Alle auswählen';

  @override
  String get highlightClear => 'Löschen';

  @override
  String get highlightUse => 'Verwenden';

  @override
  String get highlightOneWord => '1 Wort markiert';

  @override
  String highlightWordCount(int count) {
    return '$count Wörter markiert';
  }

  @override
  String get highlightEnhanceAi => 'Mit KI korrigieren';

  @override
  String get highlightExtractAi => 'Mit KI lesen';

  @override
  String get highlightEnhancing => 'Wird überarbeitet…';

  @override
  String get highlightAiDone => 'Passage von der KI überarbeitet';

  @override
  String get highlightAiLabel => 'Von der KI überarbeiteter Text';

  @override
  String get highlightModeMove => 'Zoomen / verschieben';

  @override
  String get highlightModeSelect => 'Markieren';

  @override
  String get highlightImageError => 'Dieses Foto kann nicht geöffnet werden.';

  @override
  String get highlightRetakePhoto => 'Foto erneut aufnehmen';

  @override
  String get takePhotoAction => 'Foto aufnehmen';

  @override
  String get editHighlight => 'Markierung bearbeiten';

  @override
  String pageDetectedSuggestion(int page) {
    return 'Seite $page erkannt';
  }

  @override
  String get capturePassageFab => 'Eine Passage festhalten';

  @override
  String get capturePassageTitle => 'Diese Passage festhalten';

  @override
  String get capturePassageSave => 'Speichern';

  @override
  String get capturePassageSaved => 'Passage gespeichert';

  @override
  String get capturePassageNoBook => 'Buch wählen';

  @override
  String get capturePassageNeedBook => 'Wähle ein Buch für diese Passage.';

  @override
  String get capturePassagePageLabel => 'Seite';

  @override
  String get capturePassageChooseBook => 'Welches Buch?';

  @override
  String get capturePassageScanCover => 'Cover eines neuen Buchs scannen';

  @override
  String get capturePassageCameraError =>
      'Die Kamera kann nicht geöffnet werden.';

  @override
  String get myPassages => 'Meine Passagen';

  @override
  String get myPassagesSearchHint => 'In meinen Passagen suchen…';

  @override
  String get myPassagesNoResult => 'Keine Passage passt zu dieser Suche.';

  @override
  String get myPassagesEmptyTitle => 'Noch nichts festgehalten';

  @override
  String get myPassagesEmptyBody =>
      'Fotografiere eine Seite und markiere die Passage mit dem Finger: Sie wartet hier auf dich.';

  @override
  String myPassagesPage(int page) {
    return 'S. $page';
  }

  @override
  String get myPassagesCopy => 'Text kopieren';

  @override
  String get myPassagesCopied => 'Passage kopiert';

  @override
  String get myPassagesDeleteTitle => 'Diese Passage löschen?';

  @override
  String get myPassagesDeleteBody => 'Text und Foto werden endgültig gelöscht.';

  @override
  String get myPassagesDeleteConfirm => 'Löschen';

  @override
  String get myPassagesSourceKindle => 'Kindle';

  @override
  String get myPassagesNoteLabel => 'Meine Notiz';

  @override
  String get myPassagesUnknownBook => 'Unbekanntes Buch';

  @override
  String myPassagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Passagen',
      one: 'Passage',
    );
    return '$count $_temp0';
  }

  @override
  String get startPageOptionalLabel => 'STARTSEITE · OPTIONAL';

  @override
  String willResumeAtPage(int page) {
    return 'Du machst auf Seite $page weiter';
  }

  @override
  String get willStartAtBeginning => 'Du beginnst von vorn';

  @override
  String abandonSessionElapsed(String duration) {
    return 'Du liest seit $duration.';
  }

  @override
  String get abandonDeletesTime =>
      'Beim Abbrechen wird diese Lesezeit endgültig gelöscht.';

  @override
  String get abandonKeepReading => 'Weiterlesen';

  @override
  String get abandonEndInstead => 'Session beenden';

  @override
  String get abandonDiscard => 'Trotzdem löschen';

  @override
  String get focusModeSettingsEntry => 'Ablenkungsfreier Modus';

  @override
  String get focusModeTitle => 'Ablenkungsfreier Modus';

  @override
  String get focusModeIntroTitle => 'Schalte Benachrichtigungen beim Lesen aus';

  @override
  String get focusModeIntroBody =>
      'Mit zwei Automationen in der Apple-App „Kurzbefehle“ wechselt dein iPhone in „Nicht stören“, sobald du LexDay öffnest, und kehrt zurück, wenn du die App verlässt. Einmalige Einrichtung in 2 Minuten.';

  @override
  String get focusModeAutomation1Title => 'Beim Öffnen von LexDay';

  @override
  String get focusModeAutomation1Subtitle =>
      '„Nicht stören“ automatisch aktivieren';

  @override
  String get focusModeAutomation2Title => 'Beim Schließen von LexDay';

  @override
  String get focusModeAutomation2Subtitle => '„Nicht stören“ deaktivieren';

  @override
  String get focusModeStepOpenShortcuts =>
      'Öffne die Kurzbefehle-App (auf deinem iPhone vorinstalliert)';

  @override
  String get focusModeStepAutomationTab =>
      'Tab „Automation“, dann „Neue Automation“';

  @override
  String get focusModeStepChooseApp => 'Wähle „App“ und dann LexDay';

  @override
  String get focusModeStepIsOpened =>
      'Aktiviere „Wird geöffnet“ und „Sofort ausführen“';

  @override
  String get focusModeStepIsClosed =>
      'Aktiviere „Wird geschlossen“ und „Sofort ausführen“';

  @override
  String get focusModeStepActionOn =>
      'Füge die Aktion „Fokus festlegen“ hinzu → Nicht stören → Aktivieren';

  @override
  String get focusModeStepActionOff =>
      'Füge die Aktion „Fokus festlegen“ hinzu → Nicht stören → Deaktivieren';

  @override
  String get focusModeOpenShortcuts => 'Kurzbefehle öffnen';

  @override
  String get focusModeNote =>
      'Reine iOS-Einstellung: LexDay greift auf nichts zu, und du kannst die Automation jederzeit in Kurzbefehle löschen.';

  @override
  String get focusModeShortcutsUnavailable =>
      'Kurzbefehle kann nicht geöffnet werden. Installiere die App erneut aus dem App Store.';

  @override
  String get focusSuggestionTitle => 'Ungestört lesen?';

  @override
  String get focusSuggestionBody =>
      'Dein iPhone kann bei jeder Session automatisch in „Nicht stören“ wechseln. Einmalige Einrichtung in 2 Minuten.';

  @override
  String get focusSuggestionCta => 'Anleitung ansehen';

  @override
  String get onboardingFirstSessionReady => 'Bereit zum Lesen?';

  @override
  String get onboardingFirstSessionHint =>
      '5 Minuten reichen zum Start. Du kannst jederzeit aufhören.';

  @override
  String get onboardingFirstSessionCta => 'Jetzt 5 Minuten lesen';

  @override
  String get onboardingFirstSessionLater => 'Nicht jetzt';

  @override
  String get onboardingNoBookTitle => 'Alles bereit!';

  @override
  String get onboardingNoBookBody =>
      'Füge ein Buch hinzu, wann du möchtest, um deine erste Lesesession zu starten.';

  @override
  String get onboardingNoBookCta => 'Los geht’s';

  @override
  String get onboardingReminderTitle => 'Sollen wir dich morgen erinnern?';

  @override
  String onboardingReminderBody(String title) {
    return 'Eine einzige Erinnerung, um „$title“ wieder aufzunehmen – und sonst nichts, solange du nicht gelesen hast.';
  }

  @override
  String get onboardingReminderYes => 'Ja, erinnere mich';

  @override
  String get onboardingReminderNo => 'Nein danke';

  @override
  String get onboardingReminderPick => 'Oder wähle, wann du liest:';

  @override
  String get onboardingReminderTonight => 'Heute Abend · 21 Uhr';

  @override
  String get onboardingReminderTomorrowMorning => 'Morgen früh · 8 Uhr';

  @override
  String get onboardingReminderTomorrowEvening => 'Morgen Abend · 21 Uhr';

  @override
  String get onboardingReminderNone => 'Ohne Erinnerung';

  @override
  String get onboardingBookInHandQuestion => 'Hast du dein Buch zur Hand?';

  @override
  String get onboardingBookInHandHint =>
      '5 Minuten reichen zum Start. Sonst erinnern wir dich zum richtigen Zeitpunkt.';

  @override
  String get onboardingBookInHandYes => 'Ja, 5 Minuten lesen';

  @override
  String onboardingBookInHandNo(String slot) {
    return 'Nein, erinnere mich ($slot)';
  }

  @override
  String onboardingRemindMeAt(String slot) {
    return 'Erinnere mich: $slot';
  }

  @override
  String get firstSessionRetryTitle => 'Buch gerade nicht zur Hand?';

  @override
  String get firstSessionRetryBody =>
      'Kein Problem. Wähle, wann du liest, wir erinnern dich.';

  @override
  String get firstSessionRetryNotifBody =>
      '5 Minuten lesen? Dein Buch wartet auf dich.';

  @override
  String get onboardingReminderNotifTitle => 'Zeit zum Lesen 📖';

  @override
  String onboardingReminderNotifBody(String title) {
    return '5 Minuten mit „$title“? Dein Buch wartet auf dich.';
  }

  @override
  String get firstSessionGoalTitle => 'Setz dir ein kleines Ziel';

  @override
  String get firstSessionGoalBody =>
      'Wähle eines, um im Rhythmus zu bleiben. Du kannst es jederzeit ändern.';

  @override
  String get firstSessionGoalPresetMinutes => '10 Min. pro Tag';

  @override
  String get firstSessionGoalPresetDays => '3 Tage pro Woche';

  @override
  String get firstSessionGoalPresetBook => '1 Buch pro Monat';

  @override
  String get firstSessionGoalLater => 'Später';

  @override
  String get firstSessionGoalSaved => 'Ziel gespeichert ✓';

  @override
  String get goalReminderTitle => 'Sollen wir dich an dein Ziel erinnern?';

  @override
  String goalReminderBody(String goal) {
    return 'Eine Erinnerung pro Tag, um „$goal“ zu schaffen, solange du nicht gelesen hast. Du kannst sie jederzeit in den Einstellungen ausschalten.';
  }

  @override
  String get friendChallengeTitle => 'Lies mit einem Freund';

  @override
  String get friendChallengeBody =>
      'Eine Challenge zu zweit lässt sich leichter durchhalten: 10 Minuten pro Tag, 7 Tage lang. Wir schreiben die Nachricht für dich.';

  @override
  String get friendChallengeCta => 'Challenge senden';

  @override
  String friendChallengeShareText(String link) {
    return '📚 Challenge: Wollen wir 7 Tage lang jeden Tag 10 Minuten lesen?\n\nIch nutze LexDay, um meine Lektüre zu verfolgen – komm dazu und wir motivieren uns gegenseitig!\n$link';
  }

  @override
  String referralSmsText(String link) {
    return 'Komm zu LexDay, damit wir unsere Lektüren gemeinsam verfolgen! Wir bekommen beide 14 Tage Premium: $link';
  }

  @override
  String referralProgressTitle(int target) {
    return 'Nächste Stufe: $target Freunde';
  }

  @override
  String get referralReward3 => '+1 Monat Premium geschenkt';

  @override
  String get referralReward5 => '+3 Monate Premium geschenkt';

  @override
  String get referralProgressHint =>
      'Ein Freund zählt, sobald er seine erste Lesesession beendet hat.';

  @override
  String get referralProgressDone =>
      'Alle Stufen erreicht. Danke, dass du LexDay wachsen lässt 🎉';

  @override
  String get referralPageHeadline =>
      'Lade einen Freund ein, und ihr bekommt beide 14 Tage Premium';

  @override
  String get referralPageSubtitle =>
      'Teile deinen Code. Sobald dein Freund zu lesen beginnt, erhaltet ihr jeweils 14 Tage Premium.';

  @override
  String get referralPageYourCode => 'Dein Code';

  @override
  String get referralPageCopy => 'Kopieren';

  @override
  String get referralPageCopied => 'Code kopiert!';

  @override
  String get referralPageShareButton => 'Meinen Link teilen';

  @override
  String get referralPageShareSubject => 'Komm zu LexDay';

  @override
  String get referralPageInvited => 'Eingeladene Freunde';

  @override
  String get referralPageRewards => 'Belohnungen';

  @override
  String get referralPageHaveCode => 'Hast du einen Code?';

  @override
  String get referralPagePasteTooltip => 'Code einfügen';

  @override
  String get referralPageValidate => 'Bestätigen';

  @override
  String get referralPageNoClipboardCode =>
      'Kein gültiger Code in der Zwischenablage';

  @override
  String get referralPageApplied =>
      'Code angewendet! Fang an zu lesen, um eure 14 Tage Premium freizuschalten.';

  @override
  String get referralPageInvalidCode => 'Diesen Code gibt es nicht.';

  @override
  String get referralPageSelfReferral =>
      'Du kannst deinen eigenen Code nicht verwenden.';

  @override
  String get referralPageAlreadyReferred =>
      'Du hast bereits einen Empfehlungscode verwendet.';

  @override
  String get referralPageNotEligible =>
      'Empfehlungen sind neuen Konten vorbehalten.';

  @override
  String get referralPageError =>
      'Ein Fehler ist aufgetreten. Versuche es erneut.';

  @override
  String get referralPromptBookTitle =>
      'Wie wäre es, das nächste zu zweit zu lesen?';

  @override
  String get referralPromptBookBody =>
      'Schreib einem Freund, der gern liest: Ihr bekommt beide 14 Tage Premium, sobald er zu lesen beginnt.';

  @override
  String referralPromptStreakTitle(int days) {
    return '$days Lesetage in Folge 🔥';
  }

  @override
  String get referralPromptStreakBody =>
      'Zu zweit hält man leichter durch. Lade einen Freund ein: Ihr bekommt beide 14 Tage Premium, sobald er zu lesen beginnt.';

  @override
  String referralBookShareText(String title, String link) {
    return '📚 Ich habe gerade „$title“ beendet! Lesen wir das nächste zusammen? Ich verfolge meine Lektüre mit LexDay: Komm dazu, wir bekommen beide 14 Tage Premium, wenn du zu lesen beginnst.\n$link';
  }

  @override
  String referralStreakShareText(int days, String link) {
    return '🔥 $days Lesetage in Folge! Hältst du mit? Ich bleibe mit LexDay dran: Komm dazu, wir bekommen beide 14 Tage Premium, wenn du zu lesen beginnst.\n$link';
  }

  @override
  String get referralPromptChallengeTitle => 'Challenge geschafft 🎉';

  @override
  String get referralPromptChallengeBody =>
      'Bereit für die nächste? Lade einen Freund ein, mitzumachen: Ihr bekommt beide 14 Tage Premium, sobald er zu lesen beginnt.';

  @override
  String referralChallengeShareText(String link) {
    return '🎯 Ich habe gerade meine Lese-Challenge auf LexDay geschafft! Machst du bei der nächsten mit? Wir bekommen beide 14 Tage Premium, wenn du zu lesen beginnst.\n$link';
  }

  @override
  String referralShareCodeLine(String code) {
    return 'Mein Einladungscode: $code';
  }

  @override
  String get referralPromptCta => 'Freund einladen';

  @override
  String referralPromptShareText(String link) {
    return '📚 Ich verfolge meine Lektüre mit LexDay. Komm dazu: Wir bekommen beide 14 Tage Premium, wenn du zu lesen beginnst!\n$link';
  }

  @override
  String get referralInviteTooltip => 'Freund einladen';

  @override
  String get ffTitleAdvancedReactions => 'Erweiterte Reaktionen';

  @override
  String get ffTitleFlowManualFreeze => 'Manuelles Freeze';

  @override
  String get ffTitleAdvancedStats => 'Erweiterte Statistiken';

  @override
  String get ffTitleCustomThemes => 'Eigene Designs';

  @override
  String get ffTitlePremiumBadges => 'Premium-Badges';

  @override
  String get ffTitleFlowHistory => 'Flow-Verlauf';

  @override
  String get ffTitleKindleAutoSync => 'Automatische Kindle-Synchronisierung';

  @override
  String get ffTitleCustomLists => 'Leselisten';

  @override
  String get ffTitleAiChat => 'Muse – Leseberaterin';

  @override
  String get ffTitleAiSummary => 'KI-Zusammenfassungen';

  @override
  String get ffTitleReadingSheet => 'KI-Lesenotiz';

  @override
  String get ffDescAdvancedReactions =>
      'Reagiere mit einzigartigen Emojis auf die Aktivitäten deiner Freunde';

  @override
  String get ffDescFlowManualFreeze =>
      'Schütze deinen Flow manuell, wenn du nicht lesen kannst';

  @override
  String get ffDescAdvancedStats =>
      'Greife auf detaillierte Statistiken zu deiner Lektüre zu';

  @override
  String get ffDescCustomThemes => 'Passe das Aussehen deiner App an';

  @override
  String get ffDescPremiumBadges =>
      'Schalte über 65 exklusive, animierte und geheime Badges frei';

  @override
  String get ffDescFlowHistory =>
      'Navigiere monatsweise durch deinen gesamten Leseverlauf';

  @override
  String get ffDescKindleAutoSync =>
      'Synchronisiert deine Kindle-Bibliothek automatisch bei jedem Öffnen';

  @override
  String get ffDescCustomLists => 'Erstelle deine eigenen Leselisten';

  @override
  String get ffDescAiChat => 'Chatte mit Muse für persönliche Buchempfehlungen';

  @override
  String get ffDescAiSummary =>
      'Fasse deine markierten Passagen mit einem Tipp per KI zusammen';

  @override
  String get ffDescReadingSheet =>
      'Eine Lesenotiz für jedes beendete Buch, aus 3 Fragen oder deinen Passagen';

  @override
  String get ffFreeBasic => 'Basis';

  @override
  String get ffFreeLocked => 'Gesperrt';

  @override
  String get ffFreeAiChat => '3 Nachr./Monat';

  @override
  String get ffFreeAiSummary => '3/Monat';

  @override
  String get ffFreeCustomLists => 'max. 5';

  @override
  String get ffFreeCustomThemes => 'Hell / Dunkel';

  @override
  String get ffFreeManual => 'Manuell';

  @override
  String get ffFreeSimpleCounter => 'Einfacher Zähler';

  @override
  String get ffFreeLikes => 'Likes';

  @override
  String get ffFreeUnavailable => 'Nicht verfügbar';

  @override
  String get ffPremAdvancedStats => 'Ringe, Heatmap, Diagramme';

  @override
  String get ffPremPremiumBadges => 'Animiert, geheim, nach Genre';

  @override
  String get ffPremUnlimited => 'Unbegrenzt';

  @override
  String get ffPremUnlimitedPlural => 'Unbegrenzt';

  @override
  String get ffPremCustomThemes => 'Zusätzliche Designs';

  @override
  String get ffPremAutomatic => 'Automatisch';

  @override
  String get ffPremFreezeHistory => 'Freeze + Verlauf';

  @override
  String get ffPremAdvancedReactions => 'Eigene Emojis';

  @override
  String get ffPremReadingSheet => 'Unbegrenzt';

  @override
  String get ffTitleShelfScan => 'Regal-Scan';

  @override
  String get ffDescShelfScan =>
      'Fotografiere deine Regale, um deine Bibliothek zu füllen';

  @override
  String get ffFreeShelfScan => '2/Monat';

  @override
  String get ffPremShelfScan => '60/Monat';

  @override
  String get kindlePremiumOffer =>
      'Dein Kindle ist verbunden. Mit Premium synchronisiert er sich bei jedem Öffnen der App von selbst.';

  @override
  String get shelfScanLastFree =>
      'Das war dein letzter kostenloser Scan in diesem Monat. Mit Premium kannst du bis zu 60 Regale pro Monat scannen.';

  @override
  String priceSlashYear(String price) {
    return '$price/Jahr';
  }

  @override
  String priceSlashMonth(String price) {
    return '$price/Monat';
  }

  @override
  String get listSuggestionSummer => 'Für diesen Sommer';

  @override
  String get listSuggestionFavorites => 'Lieblingsbücher';

  @override
  String get listSuggestionClassics => 'Meine Klassiker';

  @override
  String get listSuggestionGifts => 'Geschenkideen';

  @override
  String get customizeList => 'Anpassen';

  @override
  String get createListAddBooks => 'Erstellen und Bücher hinzufügen';

  @override
  String addSelectionCount(int count) {
    return 'Hinzufügen ($count)';
  }

  @override
  String get firstSessionBannerTitle => 'Starte deine erste Session';

  @override
  String firstSessionBannerSubtitle(String title) {
    return 'Öffne „$title“: 5 Minuten reichen, du kannst jederzeit aufhören.';
  }

  @override
  String get firstSessionBannerCta => 'Jetzt lesen';

  @override
  String get shelfScanCta => 'Mein Regal scannen';

  @override
  String get shelfScanTitle => 'Mein Regal scannen';

  @override
  String get shelfScanIntroTitle => 'Erstelle deine Bibliothek mit einem Foto';

  @override
  String get shelfScanIntroBody =>
      'Fotografiere ein Regal: Wir erkennen die Bücher, du bestätigst, und sie landen unter „Gelesen“ in deiner Bibliothek.';

  @override
  String get shelfScanTip1 => 'Ein Regal nach dem anderen';

  @override
  String get shelfScanTip2 => 'Frontal und gut beleuchtet';

  @override
  String get shelfScanTip3 => 'Die Buchrücken müssen lesbar sein';

  @override
  String get shelfScanTakePhoto => 'Foto aufnehmen';

  @override
  String get shelfScanFromGallery => 'Aus der Galerie wählen';

  @override
  String get shelfScanAnalyzing => 'Buchrücken werden gelesen…';

  @override
  String shelfScanResolving(int done, int total) {
    return 'Bücher werden gesucht ($done/$total)';
  }

  @override
  String get shelfScanNothingFound =>
      'Auf diesem Foto wurde kein Buch erkannt. Geh näher heran, vermeide Reflexionen und versuche es erneut.';

  @override
  String shelfScanFoundSummary(int found, int selected) {
    return '$found Bücher erkannt · $selected ausgewählt';
  }

  @override
  String get shelfScanReviewHint => 'Tippe auf ein Cover, um es zu entfernen.';

  @override
  String get shelfScanAlreadyInLibrary => 'Bereits in deiner Bibliothek';

  @override
  String get shelfScanNotFound => 'Nicht gefunden – suche es';

  @override
  String get shelfScanUncertain => 'Unsichere Erkennung';

  @override
  String get shelfScanWrongBook => 'Nicht das richtige Buch?';

  @override
  String shelfScanAddCount(int count) {
    return '$count Bücher hinzufügen';
  }

  @override
  String shelfScanAdding(int done, int total) {
    return 'Wird hinzugefügt ($done/$total)';
  }

  @override
  String shelfScanAddedTitle(int count) {
    return '$count Bücher hinzugefügt';
  }

  @override
  String shelfScanAddedFailed(int count) {
    return '$count konnten nicht hinzugefügt werden.';
  }

  @override
  String get shelfScanStartTonight => 'Mit welchem fängst du heute Abend an?';

  @override
  String get shelfScanDone => 'Fertig';

  @override
  String get shelfScanAnother => 'Weiteres Regal scannen';

  @override
  String get shelfScanLimitReached =>
      'Du hast dein Limit an Regal-Scans für diesen Monat erreicht.';

  @override
  String get shelfScanSeePremium => 'Premium ansehen';

  @override
  String get shelfScanError =>
      'Der Scan ist fehlgeschlagen. Versuche es gleich noch einmal.';

  @override
  String get quickCommentGreatRead => 'Schöne Lektüre! 📚';

  @override
  String get quickCommentOnMyList => 'Steht auf meiner Liste 🔖';

  @override
  String get quickCommentDidYouLikeIt => 'Hat es dir gefallen?';

  @override
  String get quickCommentBravo => 'Bravo 👏';

  @override
  String get buddyReadTitle => 'Gemeinsam lesen';

  @override
  String get buddyReadInviteCta => 'Gemeinsam lesen';

  @override
  String get buddyReadInvited => 'Einladung gesendet';

  @override
  String buddyReadInviteSent(String name) {
    return 'Einladung an $name gesendet';
  }

  @override
  String get buddyReadInviteError =>
      'Die Einladung konnte nicht gesendet werden.';

  @override
  String get buddyReadActionError =>
      'Ein Fehler ist aufgetreten. Versuche es gleich noch einmal.';

  @override
  String buddyReadInvitedYou(String name, String title) {
    return '$name lädt dich ein, „$title“ gemeinsam zu lesen';
  }

  @override
  String get buddyReadAccept => 'Annehmen';

  @override
  String get buddyReadDecline => 'Ablehnen';

  @override
  String buddyReadWaiting(String name, String title) {
    return 'Warten auf $name, um „$title“ gemeinsam zu lesen';
  }

  @override
  String get buddyReadCancelInvite => 'Einladung zurückziehen';

  @override
  String get buddyReadStop => 'Gemeinsames Lesen beenden';

  @override
  String get buddyReadYou => 'Du';

  @override
  String get buddyReadNotStarted => 'Noch nicht begonnen';

  @override
  String buddyReadPageProgress(int current, int total) {
    return 'S. $current / $total';
  }

  @override
  String buddyReadPageOnly(int current) {
    return 'S. $current';
  }

  @override
  String buddyReadMinutesWeek(int minutes) {
    return '$minutes Min. diese Woche';
  }

  @override
  String get challengeDuoTitle => 'Duo-Challenge';

  @override
  String challengeDuoRules(int minutes, int days) {
    return '$minutes Min. pro Tag an $days Tagen';
  }

  @override
  String challengeDuoCta(String name) {
    return '$name herausfordern';
  }

  @override
  String challengeDuoInviteSent(String name) {
    return 'Challenge an $name gesendet';
  }

  @override
  String get challengeDuoInviteError =>
      'Die Challenge konnte nicht gesendet werden.';

  @override
  String get challengeDuoActionError =>
      'Ein Fehler ist aufgetreten. Versuche es gleich noch einmal.';

  @override
  String challengeDuoInvitedYou(String name, int minutes, int days) {
    return '$name fordert dich heraus: $minutes Min. Lesen pro Tag an $days Tagen';
  }

  @override
  String get challengeDuoAccept => 'Challenge annehmen';

  @override
  String get challengeDuoDecline => 'Ablehnen';

  @override
  String challengeDuoWaiting(String name) {
    return 'Warten auf $name';
  }

  @override
  String get challengeDuoCancelInvite => 'Challenge zurückziehen';

  @override
  String get challengeDuoStop => 'Challenge aufgeben';

  @override
  String get challengeDuoYou => 'Du';

  @override
  String challengeDuoDayOf(int current, int total) {
    return 'Tag $current von $total';
  }

  @override
  String challengeDuoDaysProgress(int done, int total) {
    return '$done / $total Tage';
  }

  @override
  String challengeDuoTodayLeft(int minutes) {
    return 'Noch $minutes Min. heute';
  }

  @override
  String get challengeDuoTodayDone => 'Tagesziel erreicht ✓';

  @override
  String get challengeDuoFinished => 'Challenge beendet';

  @override
  String get challengeDuoSuccess => 'Challenge geschafft 🎉';

  @override
  String get challengeDuoProfilePending =>
      'Challenge gesendet · wartet auf Antwort';

  @override
  String challengeDuoProfileActive(int done, int total) {
    return 'Challenge läuft · $done / $total Tage';
  }

  @override
  String get importPastReadsTitle => 'Hast du schon Bücher woanders gelesen?';

  @override
  String get importPastReadsBody =>
      'Importiere deinen Goodreads- oder StoryGraph-Export: Deine Bücher kommen in deine Bibliothek und deine Statistiken, ohne im Feed deiner Freunde zu erscheinen.';

  @override
  String get importPastReadsCta => 'Meine Lektüren importieren';

  @override
  String get importPastReadsSettingsLabel =>
      'Aus Goodreads / StoryGraph importieren';

  @override
  String get dataSection => 'Meine Daten';

  @override
  String get bookSeriesTitle => 'Buchreihen';

  @override
  String get bookSeriesEmptyTitle => 'Noch keine Buchreihen';

  @override
  String get bookSeriesEmptyBody =>
      'Fasse die Bände einer Reihe zusammen, um deinen Fortschritt zu verfolgen und zu wissen, welcher Band als Nächstes kommt. Öffne ein Buch in deiner Bibliothek und wähle „Zu einer Reihe hinzufügen“.';

  @override
  String bookSeriesProgress(int read, int total) {
    return '$read/$total gelesen';
  }

  @override
  String bookSeriesVolume(String n) {
    return 'Band $n';
  }

  @override
  String get bookSeriesNextVolume => 'Nächster Band';

  @override
  String bookSeriesStartVolume(String n) {
    return 'Band $n beginnen';
  }

  @override
  String bookSeriesMissingVolume(String n) {
    return 'Band $n · nicht in deiner Bibliothek';
  }

  @override
  String bookSeriesNextMissing(String n) {
    return 'Band $n ist nicht in deiner Bibliothek';
  }

  @override
  String get bookSeriesSuggestTitle => 'Zu einer Reihe hinzufügen?';

  @override
  String bookSeriesSuggestBody(String name, String n) {
    return '„$name“: sieht nach Band $n aus.';
  }

  @override
  String bookSeriesSuggestBodyNoName(String n) {
    return 'Sieht nach Band $n einer Reihe aus.';
  }

  @override
  String get bookSeriesAddCta => 'Zu einer Reihe hinzufügen';

  @override
  String bookSeriesInSeries(String name, String n) {
    return '$name · Band $n';
  }

  @override
  String get bookSeriesEdit => 'Reihe bearbeiten';

  @override
  String get bookSeriesSheetTitle => 'In eine Reihe einordnen';

  @override
  String get bookSeriesNameLabel => 'Name der Reihe';

  @override
  String get bookSeriesAuthorLabel => 'Autor';

  @override
  String get bookSeriesVolumeLabel => 'Bandnummer';

  @override
  String get bookSeriesTotalLabel => 'Anzahl Bände (optional)';

  @override
  String get bookSeriesYourSeries => 'Deine Reihen';

  @override
  String get bookSeriesNew => 'Neue Reihe';

  @override
  String get bookSeriesSave => 'Speichern';

  @override
  String get bookSeriesRemoveBook => 'Aus der Reihe entfernen';

  @override
  String get bookSeriesDelete => 'Reihe löschen';

  @override
  String get bookSeriesDeleteConfirm =>
      'Deine Bücher bleiben in deiner Bibliothek; nur die Gruppierung wird gelöscht.';

  @override
  String get bookSeriesCompleted => 'Reihe abgeschlossen';

  @override
  String get bookSeriesReminderTitle => 'Weiterlesen?';

  @override
  String bookSeriesReminderBody(String n, String name) {
    return 'Bereit für Band $n von $name?';
  }

  @override
  String get bookSeriesInvalidVolume => 'Ungültige Bandnummer';

  @override
  String get bookSeriesNameRequired => 'Gib der Reihe einen Namen';

  @override
  String get readingCalendarTitle => 'Lesekalender';

  @override
  String get readingCalendarEntrySubtitle => 'Dein Monat in Covern';

  @override
  String get readingCalendarToday => 'Heute';

  @override
  String readingCalendarDaysRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage gelesen',
      one: '1 Tag gelesen',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarBooksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher',
      one: '1 Buch',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seiten',
      one: '1 Seite',
    );
    return '$_temp0';
  }

  @override
  String get readingCalendarShelfTitle => 'Das Regal des Monats';

  @override
  String get readingCalendarEmptyMonth => 'Diesen Monat nichts gelesen';

  @override
  String get readingCalendarLoadError => 'Kalender konnte nicht geladen werden';

  @override
  String get soloMode => '🧘 Solo-Modus';

  @override
  String get soloModeOn => 'Du liest für dich: nichts wird veröffentlicht';

  @override
  String get soloModeOff =>
      'Deine Lektüre kann im Feed deiner Freunde erscheinen';

  @override
  String get soloModeInfo =>
      'Dein Profil bleibt privat, du erscheinst weder in der Suche noch in Vorschlägen, und deine Lektüre wird nicht mehr im Feed veröffentlicht. Deine Serie und deine Statistiken bleiben unverändert. Deine aktuellen Freunde behalten Zugriff auf deine Statistiken.';

  @override
  String get soloModeEnabledSnack => 'Solo-Modus aktiviert.';

  @override
  String get soloModeDisabledSnack =>
      'Solo-Modus deaktiviert. Dein Profil bleibt privat – du kannst das in den Einstellungen ändern.';

  @override
  String get badgeCatReadingTime => 'Lesezeit';

  @override
  String get badgeCatHabit => 'Lesegewohnheit';

  @override
  String get badgeCatGoals => 'Ziele';

  @override
  String get badgeCatSocial => 'Sozial';

  @override
  String get badgeCatGenres => 'Entdeckung & Genres';

  @override
  String get badgeCatEngagement => 'Engagement';

  @override
  String get badgeCatAnimated => 'Animierte Badges';

  @override
  String get badgeCatSecret => 'Geheime Badges';

  @override
  String get badgeCatStyle => 'Stil & Persönlichkeit';

  @override
  String get badgeCatMonthly => 'Monatliche Challenges';

  @override
  String get badgeCatYearly => 'Jahr & Rückblick';

  @override
  String get badgeCatAnniversary => 'Jubiläum';

  @override
  String get badgeCatAnnualBooks => 'Jahresbücher';

  @override
  String get badgeCatOccasion => 'Besondere Anlässe';

  @override
  String get badgesHelpTitle => 'Wie funktioniert das?';

  @override
  String get badgesHelpRead =>
      'Lies Bücher und schließe Sitzungen ab, um Badges freizuschalten';

  @override
  String get badgesHelpLocked => 'Gesperrte Badges zeigen deinen Fortschritt';

  @override
  String get badgesHelpPremium => 'Premium-Badges sind Abonnenten vorbehalten';

  @override
  String get badgesHelpSecret => 'Geheime Badges haben versteckte Bedingungen';

  @override
  String badgesUnlockedCount(int count) {
    return '$count Badges freigeschaltet';
  }

  @override
  String badgesOutOfTotal(int total) {
    return ' von $total';
  }

  @override
  String get badgesPremiumTeaserTitle => 'Schalte exklusive Badges frei';

  @override
  String get badgesPremiumTeaserSubtitle =>
      'Premium-Badges + geheime Challenges';

  @override
  String get seePremium => 'Premium ansehen';

  @override
  String get badgesFilterUnlocked => 'Freigeschaltet';

  @override
  String get badgesEmptyUnlocked =>
      'Noch keine Badges freigeschaltet.\nLies weiter, um welche freizuschalten!';

  @override
  String get badgesEmptyAllUnlocked =>
      'Alle Badges sind freigeschaltet.\nGlückwunsch!';

  @override
  String get badgesEmptyNone => 'Keine Badges verfügbar.';

  @override
  String get badgeSecretHint =>
      'Versteckte Bedingung ... Lies weiter, um sie zu entdecken!';

  @override
  String get badgeUnlockedLabel => 'Freigeschaltet';

  @override
  String badgeUnlockedOn(String date) {
    return 'Am $date';
  }

  @override
  String get badgeUpgradeToUnlock => 'Mit Premium freischalten';

  @override
  String pagesPerSessionValue(String count) {
    return '$count Seiten/Sitzung';
  }

  @override
  String secPerPageValue(int count) {
    return '$count Sek./Seite';
  }

  @override
  String minPerPageValue(String count) {
    return '$count Min./Seite';
  }

  @override
  String timeAgoWeeks(int weeks) {
    return 'vor $weeks Wo.';
  }

  @override
  String get activityBookFinished => 'hat ein Buch beendet';

  @override
  String get activityPreviousBookAdded =>
      'hat ein bereits gelesenes Buch hinzugefügt';

  @override
  String get activityReadOnePage => 'hat 1 Seite gelesen';

  @override
  String activityReadPages(int count) {
    return 'hat $count Seiten gelesen';
  }

  @override
  String get activitySessionFinished => 'hat eine Lesesitzung beendet';

  @override
  String get shareDefaultBook => 'ein Buch';

  @override
  String shareByAuthor(String author) {
    return ' von $author';
  }

  @override
  String shareFinishedText(String title, String author, String url) {
    return 'Ich habe gerade \"$title\"$author beendet! 📚✨\n\n#Lesen #LexDay\n$url';
  }

  @override
  String shareReadPagesPrefix(int count) {
    return '$count Seiten von ';
  }

  @override
  String shareReadText(String pages, String title, String author, String url) {
    return 'Ich habe gerade $pages\"$title\"$author gelesen 📖\n\n#Lesen #LexDay\n$url';
  }

  @override
  String get friendDefaultName => 'Ein Freund';

  @override
  String get previousReadTitle => 'Frühere Lektüre';

  @override
  String get previousReadAddedToLibrary => '· zur Bibliothek hinzugefügt';

  @override
  String get sessionDetailsTitle => 'Sitzungsdetails';

  @override
  String get shareAchievement => 'Diesen Erfolg teilen';

  @override
  String dateAtTime(String date, String time) {
    return '$date um $time';
  }

  @override
  String get moreRewardsOne =>
      '+1 weitere Belohnung freigeschaltet — du findest sie in deinem Profil';

  @override
  String moreRewardsMany(int count) {
    return '+$count weitere Belohnungen freigeschaltet — du findest sie in deinem Profil';
  }

  @override
  String get thisBookFallback => 'dieses Buch';

  @override
  String museFinishedPrompt(String title, String author) {
    return 'Ich habe gerade \"$title\"$author beendet. Was würdest du mir als Nächstes zu lesen empfehlen?';
  }

  @override
  String startedAtPageDuration(String page, String duration) {
    return 'Gestartet auf Seite $page · $duration';
  }

  @override
  String get iFinishedTheBook => 'Ich habe das Buch beendet';

  @override
  String get congratsExclaim => 'Glückwunsch!';

  @override
  String consecutiveDaysOne(int days) {
    return '$days Tag in Folge!';
  }

  @override
  String consecutiveDaysMany(int days) {
    return '$days Tage in Folge!';
  }

  @override
  String get statsKpiStreak => 'SERIE';

  @override
  String get statsKpiFinished => 'BEENDET';

  @override
  String get statsKpiReading => 'LESEN';

  @override
  String get statsKpiPace => 'TEMPO';

  @override
  String get statsUnitDay => 'T';

  @override
  String get statsUnitBook => 'Buch';

  @override
  String get statsUnitBooks => 'Bücher';

  @override
  String get statsUnitPagesPerSession => 'S./Sitzung';

  @override
  String get statsAuthorsHeadlineOne => 'Ein Autor begleitet dich';

  @override
  String get statsAuthorsHeadlineTwo => 'Zwei Autoren begleiten dich';

  @override
  String get statsAuthorsHeadlineThree => 'Drei Autoren begleiten dich';

  @override
  String get statsEyebrowPagesPerMonth => 'SEITEN PRO MONAT';

  @override
  String get statsEyebrowCurrentRhythm => 'TEMPO — AKTUELLES BUCH';

  @override
  String get statsEyebrowGenres => 'GENREVERTEILUNG';

  @override
  String get statsEyebrowWhen => 'WANN LIEST DU?';

  @override
  String get statsHeadlineWeeklySlots => 'Deine liebsten Lesezeiten der Woche';

  @override
  String get statsEyebrowAuthors => 'DEINE AUTOREN';

  @override
  String statsBooksReadOne(int count) {
    return '$count Buch gelesen';
  }

  @override
  String statsBooksReadMany(int count) {
    return '$count Bücher gelesen';
  }

  @override
  String get detailsTitle => 'Details';

  @override
  String get goalsQtyTitle => 'Mengenziel';

  @override
  String get goalsQtySubtitle =>
      'Wie viele Bücher möchtest du dieses Jahr lesen?';

  @override
  String get goalsRegTitle => 'Regelmäßigkeitsziele';

  @override
  String get goalsRegSubtitle =>
      'Beständigkeit ist der Schlüssel. Wähle, was dich motiviert.';

  @override
  String get goalsQualTitle => 'Qualitätsziele';

  @override
  String get goalsQualSubtitle => 'Gib deinem Lesen eine Absicht.';

  @override
  String get goalsPreset6 => '6 Bücher pro Jahr';

  @override
  String get goalsPresetSoft => 'Entspannt / Einsteiger';

  @override
  String goalsBooksPerYear(int count) {
    return '$count Bücher/Jahr';
  }

  @override
  String get goalsPresetMonthly1 => '1 Buch pro Monat';

  @override
  String get goalsPresetMonthly2 => '2 Bücher pro Monat';

  @override
  String get goalsPresetWeekly => '1 Buch pro Woche';

  @override
  String goalsTimeMinPerDay(int minutes) {
    return '~$minutes Min./Tag';
  }

  @override
  String get goalsTimeHourPerDay => '~1 Std./Tag';

  @override
  String get goalsDaysPerWeekHeader => 'Lesetage pro Woche';

  @override
  String goalsDaysCount(int count) {
    return '$count Tage';
  }

  @override
  String get goalsFlowHeader => 'Einen Flow halten von';

  @override
  String get goalsMinutesHeader => 'Leseminuten pro Tag';

  @override
  String goalsMinutesCount(int count) {
    return '$count Min.';
  }

  @override
  String goalsSummaryDaysPerWeek(int count) {
    return '$count Tage pro Woche lesen';
  }

  @override
  String goalsSummaryFlow(int count) {
    return 'Flow von $count Tagen';
  }

  @override
  String goalsSummaryMinutes(int count) {
    return '$count Min./Tag';
  }

  @override
  String get goalNonfiction => 'Sachbücher';

  @override
  String get goalFiction => 'Romane';

  @override
  String get goalFinishStarted => 'Angefangene Bücher beenden';

  @override
  String get goalDifferentGenres => 'Verschiedene Genres entdecken';

  @override
  String get readingSessionTitle => 'Lesesitzung';

  @override
  String get readingInProgressEllipsis => 'Lesen läuft...';

  @override
  String get startAReading => 'Lesen beginnen';

  @override
  String get myReadingSheet => 'Mein Leseblatt';

  @override
  String aiAnalyzingAnnotations(int count) {
    return 'Die KI analysiert deine $count Notizen...';
  }

  @override
  String get sheetMainThemes => 'Hauptthemen';

  @override
  String get sheetThoughtProgression => 'Gedankenentwicklung';

  @override
  String get sheetPersonalSynthesis => 'Persönliche Zusammenfassung';

  @override
  String get deleteAnnotationQuestion => 'Diese Notiz löschen?';

  @override
  String fasterThanAverage(int percent) {
    return '+$percent% schneller';
  }

  @override
  String slowerThanAverage(int percent) {
    return '$percent% langsamer';
  }

  @override
  String pageAbbrev(int page) {
    return 'S.$page';
  }

  @override
  String sessionShareText(
    int pages,
    String title,
    String author,
    String duration,
    String url,
  ) {
    return 'Ich habe gerade $pages Seiten von \"$title\"$author in $duration gelesen! 📚\n\n#LexDay #Lesen\n$url';
  }

  @override
  String get groupCommentFallback => 'hat einen Kommentar hinterlassen';

  @override
  String get flowAutoProtectPremium =>
      'Dein Flow wird automatisch geschützt, oder nutze den manuellen Freeze.';

  @override
  String get flowAutoProtectFree =>
      'Dein Flow wird automatisch geschützt, wenn du heute nicht liest.';

  @override
  String get flowLimitReachedPremium =>
      'Limit aufeinanderfolgender Tage erreicht. Lies heute, um deinen Flow zu schützen!';

  @override
  String get flowLimitReachedFree =>
      'Auto-Freezes diesen Monat aufgebraucht. Lies heute, um deinen Flow zu schützen!';

  @override
  String flowFreezeInfoPremium(int max) {
    return 'Dein Flow wird automatisch geschützt, wenn du nicht liest. Max. $max aufeinanderfolgende Tage ohne Lesen.';
  }

  @override
  String flowFreezeInfoFree(int max) {
    return '2 Auto-Freezes/Monat. Max. $max aufeinanderfolgende(r) Tag(e) ohne Lesen.';
  }

  @override
  String get notifChannelMonthly => 'Monatsrückblick';

  @override
  String get notifChannelMonthlyDesc =>
      'Monatliche Benachrichtigung für deinen Leserückblick';

  @override
  String get notifChannelChallenge => 'Challenge-Start';

  @override
  String get notifChannelChallengeDesc =>
      'Benachrichtigung, wenn eine Club-Challenge beginnt';

  @override
  String get notifChannelStale => 'Laufende Sitzung';

  @override
  String get notifChannelStaleDesc =>
      'Erinnerung, wenn eine Lesesitzung im Hintergrund vergessen wurde';

  @override
  String get notifChannelReading => 'Leseerinnerungen';

  @override
  String get notifChannelReadingDesc => 'Tägliche Erinnerungen zum Lesen';

  @override
  String monthlyReadyTitle(String month) {
    return 'Dein Rückblick für $month ist bereit!';
  }

  @override
  String get monthlyReadyBody =>
      'Entdecke deine Lesestatistiken vom letzten Monat';

  @override
  String get readingReminderTitle => '📚 Zeit zum Lesen!';

  @override
  String get readingReminderBody =>
      'Nimm dir ein paar Minuten, um in deinem Buch weiterzukommen';

  @override
  String get goalLabelBooksPerYear => 'Bücher pro Jahr';

  @override
  String get goalLabelDaysPerWeek => 'Lesetage / Woche';

  @override
  String get goalLabelStreakTarget => 'Flow-Ziel';

  @override
  String get goalLabelMinutesPerDay => 'Leseminuten / Tag';

  @override
  String get goalLabelDifferentGenres => 'Verschiedene Genres';

  @override
  String goalUnitBooks(int count) {
    return '$count Bücher';
  }

  @override
  String goalUnitDaysPerWeek(int count) {
    return '$count Tage/Wo.';
  }

  @override
  String goalUnitNovels(int count) {
    return '$count Romane';
  }

  @override
  String goalUnitGenres(int count) {
    return '$count Genres';
  }

  @override
  String get goalUnitAll => 'Alle';

  @override
  String suggReasonFriendReads(String name) {
    return '$name liest dieses Buch';
  }

  @override
  String suggReasonFriendsReading(int count) {
    return '$count deiner Freunde lesen dieses Buch';
  }

  @override
  String get suggReasonPopularFriends => 'Beliebt bei deinen Freunden';

  @override
  String get suggReasonSameAuthor => 'Vom selben Autor wie dein letztes Buch';

  @override
  String suggReasonLiked(String title) {
    return 'Empfohlen, weil dir \"$title\" gefallen hat';
  }

  @override
  String suggReasonUsersAdded(int count) {
    return '$count Leser haben dieses Buch hinzugefügt';
  }

  @override
  String suggReasonGenre(String genre) {
    return 'Weil du das Genre $genre magst';
  }

  @override
  String get suggReasonAI => 'Von der KI empfohlen';

  @override
  String wrpFinalSummary(int books, int hours, int sessions) {
    return 'Ein außergewöhnliches Jahr.\n$books Bücher. $hours Stunden. $sessions Sitzungen.';
  }

  @override
  String get wrpLabelFlow => 'Flow';

  @override
  String wrpShareMyWrapped(int year) {
    return 'Mein Wrapped $year teilen';
  }

  @override
  String wrpShareText(int year, String time, int books, int flow, int rank) {
    return 'Mein Wrapped $year auf LexDay:\n$time Lesezeit\n$books Bücher beendet\n$flow Tage Flow!\nTop $rank% der Leser';
  }

  @override
  String get wrpCopied => 'In die Zwischenablage kopiert!';

  @override
  String wrpBravo(String name) {
    return 'Bravo, $name';
  }

  @override
  String get wrpReaderProfile => 'Dein Leserprofil';

  @override
  String wrpNightPeak(int percent, String hour) {
    return '$percent% deiner Sitzungen nach 21 Uhr\nDeine Spitzenzeit: $hour';
  }

  @override
  String get wrpActiveDays => 'Aktive Tage';

  @override
  String get wrpOutOf365 => 'von 365';

  @override
  String get wrpBestFlow => 'Bester Flow';

  @override
  String get wrpSessionRecord => 'Sitzungsrekord';

  @override
  String get wrpSessionsLabel => 'Sitzungen';

  @override
  String wrpAvgMinutes(int minutes) {
    return '$minutes Min. im Schnitt';
  }

  @override
  String get wrpAmongCommunity => 'In der LexDay-Community';

  @override
  String get wrpMostDevoted => 'der eifrigsten Leser';

  @override
  String get wrpMetricReadingTime => 'Lesezeit';

  @override
  String get wrpMetricBooksFinished => 'Bücher beendet';

  @override
  String get wrpMetricLongestFlow => 'Längster Flow';

  @override
  String get wrpMetricNightSessions => 'Nachtsitzungen';

  @override
  String wrpHumanizedHours(int hours) {
    return 'Das sind $hours Stunden reines Lesen';
  }

  @override
  String wrpHumanizedDays(int days, int hours) {
    return 'Das sind $days Tage und $hours Stunden reines Lesen';
  }

  @override
  String get annivNewBadge => 'Du hast ein neues Badge!';

  @override
  String get annivTapToDiscover => 'Tippe, um es zu entdecken';

  @override
  String get annivDiscover => 'Entdecken ✨';

  @override
  String get annivBookRead => 'Buch gelesen';

  @override
  String get annivBooksRead => 'Bücher gelesen';

  @override
  String get annivHoursReading => 'Std. Lesezeit';

  @override
  String get annivConsecutiveDay => 'Tag in Folge';

  @override
  String get annivConsecutiveDaysMax => 'max. Tage in Folge';

  @override
  String get annivComment => 'Kommentar';

  @override
  String get annivComments => 'Kommentare';

  @override
  String annivYearsOneShare(String icon, String url) {
    return '1 Jahr auf LexDay! $icon #LexDay\n$url';
  }

  @override
  String annivYearsManyShare(int years, String icon, String url) {
    return '$years Jahre auf LexDay! $icon #LexDay\n$url';
  }

  @override
  String wrpShareMonthly(String month) {
    return 'Mein Wrapped für $month teilen';
  }

  @override
  String wrpMonthWas(String month) {
    return '$month war\n';
  }

  @override
  String get wrpGreatMonth => 'ein toller Monat';

  @override
  String get wrpQuietMonth => 'ein ruhiger Monat';

  @override
  String get notifYourReading => 'deine Lektüre';

  @override
  String get notifYourClub => 'deinen Club';

  @override
  String notifLiked(String name, String title) {
    return '$name gefällt deine Lektüre von $title';
  }

  @override
  String notifCommented(String name, String title) {
    return '$name hat deine Lektüre von $title kommentiert';
  }

  @override
  String notifReplied(String name, String title) {
    return '$name hat auf deinen Kommentar zu $title geantwortet';
  }

  @override
  String notifFriendRequest(String name) {
    return '$name hat dir eine Freundschaftsanfrage gesendet';
  }

  @override
  String notifGroupJoin(String name, String group) {
    return '$name möchte $group beitreten';
  }

  @override
  String wrpPeriodSameMonth(int start, int end, String month) {
    return 'Vom $start. bis $end. $month';
  }

  @override
  String wrpPeriodTwoMonths(
    int startDay,
    String startMonth,
    int endDay,
    String endMonth,
  ) {
    return 'Vom $startDay. $startMonth bis $endDay. $endMonth';
  }

  @override
  String wrpMilestoneFlow(int days) {
    return 'Flow von $days aufeinanderfolgenden Tagen';
  }

  @override
  String wrpMilestoneMarathon(String duration) {
    return 'Marathon-Sitzung von $duration';
  }

  @override
  String wrpMilestoneBestMonth(int count) {
    return 'Produktivster Monat — $count Bücher';
  }

  @override
  String get unstableConnectionRetry =>
      'Instabile Verbindung, versuche es gleich noch einmal.';

  @override
  String loadingErrorWithMessage(String message) {
    return 'Fehler beim Laden: $message';
  }

  @override
  String get pymkEmptyTitle => 'Noch keine Vorschläge';

  @override
  String get pymkEmptyBody =>
      'Lies ein paar Bücher, tritt einem Club bei oder füge Freunde hinzu, damit wir dir passende Leser vorschlagen können.';

  @override
  String get pymkMutualFriendsOne => '1 gemeinsamer Freund';

  @override
  String pymkMutualFriendsMany(int count) {
    return '$count gemeinsame Freunde';
  }

  @override
  String get pymkCommonBooksOne => '1 gemeinsames Buch';

  @override
  String pymkCommonBooksMany(int count) {
    return '$count gemeinsame Bücher';
  }

  @override
  String get pymkSameClub => 'Mitglied im selben Club';

  @override
  String pymkCommonClubs(int count) {
    return '$count gemeinsame Clubs';
  }

  @override
  String get pymkSameGenre => 'Gleiches Lieblingsgenre';

  @override
  String pymkCommonGenres(int count) {
    return '$count gemeinsame Genres';
  }

  @override
  String get splashTagline => 'EINE SEITE. JEDEN TAG.';

  @override
  String get motivatedReader => 'Motivierter Leser';

  @override
  String motivatedSince(String duration) {
    return 'Motivierter Leser seit $duration';
  }

  @override
  String get durDaysOne => '1 Tag';

  @override
  String durDaysMany(int count) {
    return '$count Tagen';
  }

  @override
  String get durWeeksOne => '1 Woche';

  @override
  String durWeeksMany(int count) {
    return '$count Wochen';
  }

  @override
  String durMonths(int count) {
    return '$count Monaten';
  }

  @override
  String get durYearsOne => '1 Jahr';

  @override
  String durYearsMany(int count) {
    return '$count Jahren';
  }

  @override
  String durAnd(String a, String b) {
    return '$a und $b';
  }

  @override
  String get flowStatusUnlimited => 'Unbegrenzter Auto-Freeze';

  @override
  String flowStatusLimitDays(int max) {
    return 'Limit von $max aufeinanderfolgenden Tagen erreicht';
  }

  @override
  String flowStatusRemaining(int count) {
    return 'Noch $count Auto-Freeze(s) diesen Monat';
  }

  @override
  String flowStatusExhausted(int days) {
    return 'Auto-Freezes aufgebraucht (Erneuerung in $days T.)';
  }

  @override
  String get flowStatusLimitReached =>
      'Limit aufeinanderfolgender Tage erreicht';

  @override
  String get suggTypeSameAuthor => 'Vom selben Autor';

  @override
  String get suggTypeSimilarGenre => 'Ähnliches Genre';

  @override
  String get suggTypeRecommended => 'Empfohlen';

  @override
  String get suggTypeTrending => 'Im Trend';

  @override
  String get oneDay => '1 Tag';

  @override
  String sharePagesMinutes(int pages, String minutes) {
    return '$pages Seiten · $minutes Min.';
  }

  @override
  String get communityCatFlow => 'Lese-Flow';

  @override
  String get badgeShareFollow => 'Verfolge meine Lektüre auf lexday.app';

  @override
  String get badgeUnlockedBanner => 'BADGE FREIGESCHALTET';

  @override
  String badgeRemainingOne(String unit) {
    return 'Nur noch 1 $unit';
  }

  @override
  String badgeRemainingMany(int count, String unit) {
    return 'Nur noch $count $unit';
  }

  @override
  String badgeNearHoursMinutes(int hours, String minutes) {
    return 'Noch ${hours}h$minutes';
  }

  @override
  String badgeNearHours(int hours) {
    return 'Noch ${hours}h';
  }

  @override
  String badgeNearMinutes(int minutes) {
    return 'Noch $minutes Min.';
  }

  @override
  String badgeShareText(String name, String url) {
    return 'Ich habe gerade das Badge \"$name\" freigeschaltet 🏆 #LexDay\n$url';
  }

  @override
  String get shareOn => 'Teilen auf';

  @override
  String get flowCannotFreezeFuture =>
      'Ein zukünftiges Datum kann nicht eingefroren werden';

  @override
  String genericErrorOccurred(String message) {
    return 'Ein Fehler ist aufgetreten: $message';
  }

  @override
  String get reminderChannelFirstSession =>
      'Erinnerung an die erste Lesesitzung';

  @override
  String get reminderChannelFirstSessionDesc =>
      'Eine einzige Erinnerung, um deine erste Lesesitzung zu starten';

  @override
  String get reminderChannelNextVolume => 'Nächster Band';

  @override
  String get reminderChannelNextVolumeDesc =>
      'Erinnerung, mit dem nächsten Band einer Reihe weiterzumachen';

  @override
  String pageRange(int start, int end) {
    return 'S. $start → $end';
  }

  @override
  String get saveError => 'Fehler beim Speichern';

  @override
  String get anniv1Name => 'Erste Kerze 🌱';

  @override
  String get anniv2Name => 'Treuer Leser 📖';

  @override
  String get anniv3Name => 'Weiser der Seiten 🦉';

  @override
  String get anniv4Name => 'Literarischer Stern ✨';

  @override
  String get anniv5Name => 'Lebende Legende 👑';

  @override
  String get anniv1Desc =>
      'Du hast den Samen gepflanzt. Ein Jahr geteilter Lektüre, inspirierender Sitzungen und Entdeckungen.';

  @override
  String get anniv2Desc =>
      'Schon zwei Jahre! Deine Leidenschaft fürs Lesen lässt nicht nach. Du bist eine der Säulen der Community.';

  @override
  String get anniv3Desc =>
      'Drei Jahre literarische Weisheit. Dein Weg inspiriert neue Leser, die sich dem Abenteuer anschließen.';

  @override
  String get anniv4Desc =>
      'Vier Jahre mit Sternen in den Augen. Deine Beständigkeit ist bemerkenswert, du strahlst in der LexDay-Galaxie.';

  @override
  String get anniv5Desc =>
      'Fünf Jahre. Du bist eine Legende. Bücher haben dich verändert und du hast diese Community verändert.';

  @override
  String get anniversaryYearSingular => 'JAHR';

  @override
  String get anniversaryYearPlural => 'JAHRE';

  @override
  String get themeSageName => 'Salbei';

  @override
  String get themeInkName => 'Tinte';

  @override
  String get themeTerraName => 'Terra';

  @override
  String get themeLavenderName => 'Lavendel';

  @override
  String get themeForestName => 'Wald';

  @override
  String get themeDawnName => 'Morgenrot';

  @override
  String get themeSageDesc => 'Gemütliches Lesen, LexDay-Standard';

  @override
  String get themeInkDesc => 'Klassische Bibliothek';

  @override
  String get themeTerraDesc => 'Lesen im Café, herbstlich';

  @override
  String get themeLavenderDesc => 'Sanft, romanhaft';

  @override
  String get themeForestDesc => 'Natur, kontemplativ';

  @override
  String get themeDawnDesc => 'Lebendig, modern';

  @override
  String rsTitleByAuthor(String title, String author) {
    return '$title von $author';
  }

  @override
  String rsShareHeader(String book) {
    return '📖 Mein Leseprotokoll zu $book';
  }

  @override
  String rsAnnotationsAnalyzed(int count) {
    return '$count Anmerkungen von der KI analysiert';
  }

  @override
  String rsThemesLine(String themes) {
    return 'Themen: $themes';
  }

  @override
  String rsSheetHeading(String book) {
    return 'LESEPROTOKOLL — $book';
  }

  @override
  String get rsTakeaways => 'KERNIDEEN';

  @override
  String get rsMainThemes => 'HAUPTTHEMEN';

  @override
  String get rsQuotes => 'BEMERKENSWERTE ZITATE';

  @override
  String get rsQuestions => 'OFFENE FRAGEN';

  @override
  String get rsProgression => 'GEDANKENENTWICKLUNG';

  @override
  String get rsSynthesis => 'PERSÖNLICHES FAZIT';

  @override
  String rsGeneratedBy(String url) {
    return 'Erstellt von LexDay — $url';
  }

  @override
  String get rsCopied => 'Protokoll in die Zwischenablage kopiert';

  @override
  String get recapCardTitle => 'Halte fest, was bleibt';

  @override
  String get recapCardBody =>
      'Beantworte 3 Fragen, schriftlich oder per Sprache. Muse macht daraus deine Lesenotiz und erinnert dich später an das Wichtigste.';

  @override
  String get recapFirstFree => 'Erste Lesenotiz gratis';

  @override
  String get recapStart => 'Lesenotiz erstellen';

  @override
  String get recapView => 'Lesenotiz ansehen';

  @override
  String get recapQuestion1 =>
      'Was würdest du einem Freund über dieses Buch erzählen?';

  @override
  String get recapQuestion2 =>
      'Welcher Moment oder Gedanke ist dir am stärksten geblieben?';

  @override
  String get recapQuestion3 => 'Was möchtest du nicht vergessen?';

  @override
  String get recapAnswerHint => 'Ein paar Sätze genügen';

  @override
  String get recapDictate => 'Per Sprache antworten';

  @override
  String get recapStopDictation => 'Stoppen';

  @override
  String get recapNext => 'Weiter';

  @override
  String get recapSkip => 'Überspringen';

  @override
  String get recapBack => 'Zurück';

  @override
  String get recapGenerating => 'Muse schreibt deine Lesenotiz…';

  @override
  String get recapTooShort => 'Erzähl etwas mehr: Ein, zwei Sätze genügen.';

  @override
  String get recapError =>
      'Die Lesenotiz konnte nicht erstellt werden. Deine Antworten sind gespeichert, versuch es erneut.';

  @override
  String get recapVoiceError =>
      'Das Diktat hat nicht funktioniert. Versuch es erneut oder schreib deine Antwort.';

  @override
  String get recapEditAnswers => 'Antworten bearbeiten';

  @override
  String get recapReminderToggle => 'An das Wichtigste erinnern';

  @override
  String get recapReminderDetail => 'In einer Woche und in einem Monat';

  @override
  String get recapReminderDenied =>
      'Erlaube LexDay-Mitteilungen in den Einstellungen deines Telefons.';

  @override
  String recapReminderTitle(String title) {
    return 'Erinnerst du dich an „$title“?';
  }

  @override
  String get reminderChannelBookRecap => 'Erinnerungen an Lesenotizen';

  @override
  String get reminderChannelBookRecapDesc =>
      'Das Wichtigste eines beendeten Buchs, nach einer Woche und einem Monat';

  @override
  String get sheetQuotes => 'Prägnante Zitate';

  @override
  String get ffFreeReadingSheet => '1 gratis';

  @override
  String get storyRecallCardTitle => 'Wo war ich?';

  @override
  String get storyRecallCardBody =>
      'Muse erinnert dich an Handlung und Figuren bis zu deiner Seite, ohne Spoiler.';

  @override
  String storyRecallFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rückblicke gratis',
      one: '1 Rückblick gratis',
    );
    return '$_temp0';
  }

  @override
  String get storyRecallStart => 'Gedächtnis auffrischen';

  @override
  String get storyRecallPageLabel => 'Auf welcher Seite bist du?';

  @override
  String get storyRecallTotalLabel => 'Seitenzahl des Buches';

  @override
  String get storyRecallPageInvalid => 'Prüfe die Seitenzahl.';

  @override
  String get storyRecallLoading =>
      'Muse geht die Handlung bis zu deiner Seite durch…';

  @override
  String get storyRecallLoadingDetail =>
      'Beim ersten Mal kann es pro Buch bis zu einer Minute dauern.';

  @override
  String get storyRecallLatest => 'Zuletzt';

  @override
  String get storyRecallEarlier => 'Davor';

  @override
  String get storyRecallCharacters => 'Wer war das noch mal?';

  @override
  String get storyRecallSearch => 'Figur suchen';

  @override
  String get storyRecallNoCharacter =>
      'Diesen Namen habe ich in dem, was du bisher gelesen hast, nicht gefunden.';

  @override
  String get storyRecallUnknownTitle => 'Ich kenne dieses Buch nicht gut genug';

  @override
  String get storyRecallUnknownBody =>
      'Bevor ich etwas erfinde oder dir verrate, wie es weitergeht, sage ich lieber nichts. Dieser Rückblick zählt nicht.';

  @override
  String get storyRecallEarlyTitle => 'Du bist noch ganz am Anfang';

  @override
  String get storyRecallEarlyBody =>
      'Komm nach ein paar Kapiteln wieder, dann kann ich dein Gedächtnis auffrischen. Dieser Rückblick zählt nicht.';

  @override
  String get storyRecallError =>
      'Der Rückblick konnte nicht erstellt werden. Versuche es gleich noch einmal.';

  @override
  String get storyRecallLimit =>
      'Du hast heute nach vielen neuen Büchern gefragt. Versuche es morgen wieder.';

  @override
  String get storyRecallDisclaimer =>
      'Muse stützt sich auf Zusammenfassungen aus dem Internet und kann sich irren. Sie hört kurz vor deiner Seite auf.';

  @override
  String get storyRecallChangePage => 'Seite ändern';

  @override
  String storyRecallUpToPage(int page) {
    return 'Bis Seite $page';
  }

  @override
  String get ffTitleStoryRecall => 'Wo war ich?';

  @override
  String get ffDescStoryRecall =>
      'Steig mit einem spoilerfreien Rückblick bis zu deiner Seite wieder ein';

  @override
  String get ffFreeStoryRecall => '2 gratis';

  @override
  String get ffPremStoryRecall => 'Unbegrenzt';

  @override
  String get ambienceTitle => 'Leseklang';

  @override
  String get ambienceNone => 'Kein Ton';

  @override
  String get ambienceRain => 'Regen';

  @override
  String get ambienceFireplace => 'Kaminfeuer';

  @override
  String get ambienceCafe => 'Café';

  @override
  String get ambienceStream => 'Bach';

  @override
  String get ambienceSummerNight => 'Sommernacht';

  @override
  String get ambiencePreviewHint => '20 Sekunden Hörprobe';

  @override
  String get ambienceUnlock => 'Freischalten';

  @override
  String get ambienceSleepTitle => 'Klingt sanft aus';

  @override
  String get ambienceSleepSession => 'Ende der Sitzung';

  @override
  String ambienceSleepMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get ambienceCredit =>
      'Regen: „rain ambience“ von alex36917 (freesound.org), CC BY 4.0, bearbeitet.';

  @override
  String get ffTitleAmbience => 'Leseklänge';

  @override
  String get ffDescAmbience =>
      'Lies mit Kaminfeuer, Café, Bach oder Sommernacht im Hintergrund';

  @override
  String get ffFreeAmbience => 'Regen';

  @override
  String get ffPremAmbience => '5 Klänge';

  @override
  String badgeUnlockedBy(String name) {
    return 'Freigeschaltet von $name';
  }

  @override
  String get badgeReactPrompt => 'Reagiere auf dieses Badge';

  @override
  String badgeReactedNotif(String name, String badge) {
    return '$name hat auf dein Badge „$badge“ reagiert';
  }

  @override
  String get badgeDescriptionError =>
      'Die Beschreibung konnte nicht geladen werden.';

  @override
  String get onboardingSearchByTitleOrAuthor =>
      'Oder nach Titel oder Autor suchen';

  @override
  String get onboardingNoResultHint =>
      'Prüfe die Schreibweise oder versuche es mit dem Buchtitel.';

  @override
  String get bookNotFoundAddManually => 'Nicht gefunden? Manuell hinzufügen';

  @override
  String get googleSignInInterrupted =>
      'Die Google-Anmeldung wurde nicht abgeschlossen. Versuche es erneut oder erstelle dein Konto mit deiner E-Mail.';

  @override
  String get googleSignInFailed =>
      'Anmeldung mit Google nicht möglich. Versuche es erneut oder nutze deine E-Mail.';

  @override
  String get googleSignInNetworkError =>
      'Keine Internetverbindung. Prüfe dein Netzwerk und versuche es erneut.';

  @override
  String get orSignUpWithEmail => 'oder mit deiner E-Mail';

  @override
  String get clubDiscussions => 'Diskussionen';

  @override
  String get clubDiscussBook => 'Diskutieren';

  @override
  String get clubNewDiscussion => 'Über ein Buch sprechen';

  @override
  String get clubDiscussionsEmpty =>
      'Starte die erste Diskussion: Wähle ein Buch und sag, was du davon hältst.';

  @override
  String get clubChooseCurrentBook => 'Buch auswählen';

  @override
  String get clubChangeCurrentBook => 'Ändern';

  @override
  String get clubRemoveCurrentBook => 'Entfernen';

  @override
  String clubMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten',
      one: '1 Nachricht',
      zero: 'Keine Nachrichten',
    );
    return '$_temp0';
  }

  @override
  String get clubMessageHint => 'Deine Meinung, eine Frage…';

  @override
  String get clubNoMessagesTitle =>
      'Noch hat niemand über dieses Buch gesprochen';

  @override
  String get clubNoMessagesHint =>
      'Eine Frage oder ein erster Eindruck genügt für den Anfang.';

  @override
  String get clubSpoilerMark => 'Enthält einen Spoiler';

  @override
  String clubSpoilerUpTo(int page) {
    return 'Spoiler bis Seite $page';
  }

  @override
  String clubSpoilerHidden(int page) {
    return 'Spoiler: betrifft Seite $page. Tippe, um trotzdem zu lesen.';
  }

  @override
  String get clubSpoilerMaskedShort => 'Verborgene Nachricht (Spoiler)';

  @override
  String get clubSpoilerPageTitle => 'Bis zu welcher Seite?';

  @override
  String get clubSpoilerPageHelp =>
      'Deine Nachricht bleibt für alle verborgen, die noch nicht so weit sind.';

  @override
  String get clubPageLabel => 'Seite';

  @override
  String get clubMessageNotPublished => 'Nicht veröffentlicht';

  @override
  String get clubMessageError =>
      'Nachricht konnte nicht gesendet werden. Versuche es erneut.';

  @override
  String get clubMessageDelete => 'Nachricht löschen';

  @override
  String get clubMessageReport => 'Nachricht melden';

  @override
  String get clubJoinToTalk => 'Tritt dem Club bei, um mitzudiskutieren.';

  @override
  String get clubPublicNotice =>
      'Öffentlicher Club: Alle können diese Diskussion lesen.';

  @override
  String get clubLoadOlder => 'Ältere Nachrichten anzeigen';

  @override
  String get clubDiscussionLoadError =>
      'Diskussion konnte nicht geladen werden.';

  @override
  String get clubRetry => 'Erneut versuchen';

  @override
  String clubInvitedYou(String club, String name) {
    return '$name lädt dich zu „$club“ ein';
  }

  @override
  String get clubInvitationDecline => 'Ablehnen';

  @override
  String clubTalkedAbout(String club, String name, String title) {
    return '$name spricht in $club über „$title“';
  }

  @override
  String clubRepliedToYou(String name, String title) {
    return '$name hat dir zu „$title“ geantwortet';
  }
}
