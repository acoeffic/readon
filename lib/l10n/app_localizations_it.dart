// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get navFeed => 'Feed';

  @override
  String get navLibrary => 'Libreria';

  @override
  String get navMuse => 'Muse';

  @override
  String get navClub => 'Club';

  @override
  String get navProfile => 'Il mio spazio';

  @override
  String get tutorialDashboardTitle => 'Il tuo riepilogo del giorno';

  @override
  String get tutorialDashboardDescription =>
      'La tua serie, i minuti di oggi e le pagine della settimana: un colpo d\'occhio per seguire i tuoi progressi.';

  @override
  String get tutorialFeedTitle => 'Il tuo feed';

  @override
  String get tutorialFeedDescription =>
      'Qui trovi l\'attività dei tuoi amici, le tendenze e le tue letture in corso.';

  @override
  String get tutorialMuseTitle => 'Muse, il tuo coach IA';

  @override
  String get tutorialMuseDescription =>
      'Chatta con Muse per consigli, riassunti o per parlare delle tue letture.';

  @override
  String get tutorialFabTitle => 'Inizia a leggere';

  @override
  String get tutorialFabDescription =>
      'Tocca qui per avviare una sessione su un libro: pensiamo noi a cronometrare.';

  @override
  String get tutorialProfileTitle => 'Il tuo spazio';

  @override
  String get tutorialProfileDescription =>
      'Le tue statistiche, i badge, gli obiettivi e le impostazioni si trovano qui.';

  @override
  String get tutorialNext => 'Avanti';

  @override
  String get tutorialDone => 'Fatto';

  @override
  String get tutorialSkip => 'Salta';

  @override
  String get kindleSyncedAutomatically =>
      'Kindle sincronizzato automaticamente';

  @override
  String get kindleSessionExpired =>
      'La tua connessione Kindle è scaduta, riconnettiti per continuare la sincronizzazione';

  @override
  String get kindleReconnect => 'Riconnetti';

  @override
  String get kindleStopSyncing => 'Non sincronizzare più';

  @override
  String get kindleSyncDisabled =>
      'Sincronizzazione Kindle disattivata. Puoi riattivarla nelle impostazioni.';

  @override
  String get sessionSourceKindle => 'Letto su Kindle · durata stimata';

  @override
  String kindleSessionsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count letture Kindle aggiunte',
      one: 'La tua lettura Kindle è stata aggiunta',
    );
    return '$_temp0';
  }

  @override
  String get enterEmailToReset =>
      'Inserisci la tua email per reimpostare la password';

  @override
  String get emailSentCheckInbox => 'Email inviata, controlla la tua casella.';

  @override
  String get errorSendingEmail => 'Errore durante l\'invio dell\'email';

  @override
  String tooManyAttemptsRetryIn(int seconds) {
    return 'Troppi tentativi. Riprova tra $seconds s';
  }

  @override
  String get emailAndPasswordRequired => 'Email e password obbligatorie';

  @override
  String get loginFailed => 'Accesso non riuscito';

  @override
  String get unknownError => 'Errore sconosciuto';

  @override
  String get errorSignInApple => 'Errore durante l\'accesso con Apple';

  @override
  String get errorSignInGoogle => 'Errore durante l\'accesso con Google';

  @override
  String get welcomeBack => 'Bentornato,';

  @override
  String get reader => 'lettore.';

  @override
  String get email => 'EMAIL';

  @override
  String get emailLower => 'Email';

  @override
  String get password => 'PASSWORD';

  @override
  String get forgotPassword => 'Password dimenticata?';

  @override
  String get continueReading => 'Continua a leggere';

  @override
  String get or => 'oppure';

  @override
  String get newToLexDay => 'Nuovo su LexDay? ';

  @override
  String get createAnAccount => 'Crea un account';

  @override
  String get continueWithoutAccount => 'Continua senza account';

  @override
  String get guestModeBannerTitle => 'Modalità ospite';

  @override
  String get guestModeBannerSubtitle =>
      'Crea un account per sfruttare tutte le funzionalità.';

  @override
  String get guestRequireAccountTitle => 'Crea un account gratuito';

  @override
  String get sessionExpiredReconnect =>
      'La tua sessione è scaduta, riconnettiti per continuare.';

  @override
  String get guestRequireAccountSubtitle =>
      'Questa azione richiede un account LexDay. Creane uno in pochi secondi per continuare.';

  @override
  String get guestSignUpCta => 'Crea un account';

  @override
  String get guestSignInCta => 'Ho già un account';

  @override
  String get guestCancelCta => 'Più tardi';

  @override
  String get emailAlreadyUsed => 'Email già in uso';

  @override
  String get emailAlreadyUsedMessage =>
      'Questo indirizzo email è già associato a un account esistente. Vuoi reimpostare la password?';

  @override
  String get back => 'Indietro';

  @override
  String get reset => 'Reimposta';

  @override
  String get resetEmailSent =>
      'Email di reimpostazione inviata. Controlla la tua casella di posta.';

  @override
  String get passwordMin8Chars =>
      'La password deve contenere almeno 8 caratteri';

  @override
  String get passwordRequirements =>
      'La password deve contenere maiuscole, minuscole e un numero';

  @override
  String get resetNewPasswordTitle => 'Nuova password';

  @override
  String get resetNewPasswordHeading => 'Scegli una nuova password';

  @override
  String get resetNewPasswordSubtitle =>
      'Inserisci qui sotto la tua nuova password.';

  @override
  String get newPasswordLabel => 'Nuova password';

  @override
  String get confirmPasswordLabel => 'Conferma la password';

  @override
  String get passwordsDoNotMatch => 'Le password non corrispondono';

  @override
  String get updatePasswordButton => 'Aggiorna la password';

  @override
  String get passwordUpdatedSuccess => 'Password aggiornata.';

  @override
  String get mustAcceptTerms => 'Devi accettare i termini di utilizzo';

  @override
  String get accountCreatedCheckEmail =>
      'Account creato, controlla le tue email.';

  @override
  String get createAccountTitle => 'Crea un account';

  @override
  String get joinLexDay => 'Unisciti a LexDay';

  @override
  String get enterInfoToStart => 'Inserisci i tuoi dati per iniziare a leggere';

  @override
  String get name => 'Nome';

  @override
  String get yourName => 'Il tuo nome';

  @override
  String get yourEmail => 'tua.email@mail.com';

  @override
  String get passwordLabel => 'Password';

  @override
  String get createAccount => 'Crea un account';

  @override
  String get alreadyHaveAccount => 'Hai già un account? Accedi';

  @override
  String get legalNotices => 'Note legali';

  @override
  String get emailSent => 'Email inviata';

  @override
  String get checkYourEmail => 'Controlla la tua casella di posta';

  @override
  String get confirmEmailSent =>
      'Ti abbiamo inviato un link per confermare il tuo indirizzo email.';

  @override
  String confirmEmailSentTo(String email) {
    return 'Abbiamo inviato un link a $email. Cliccaci per attivare il tuo account.';
  }

  @override
  String get iConfirmedMyEmail => 'Ho confermato la mia email';

  @override
  String get resendConfirmationEmail => 'Invia di nuovo l\'email di conferma';

  @override
  String resendConfirmationCooldown(int seconds) {
    return 'Riprova tra $seconds s';
  }

  @override
  String get resendConfirmationSent =>
      'Email di conferma inviata di nuovo. Controlla la tua casella.';

  @override
  String resendConfirmationError(String message) {
    return 'Impossibile inviare di nuovo l’email: $message';
  }

  @override
  String get emailNotConfirmedTitle => 'Email non confermata';

  @override
  String get emailNotConfirmedMessage =>
      'Il tuo account non è ancora attivo. Clicca sul link ricevuto via email o richiedine uno nuovo.';

  @override
  String get suggestionsForYou => 'Suggerimenti per te';

  @override
  String bookAddedToLibrary(String title) {
    return '$title aggiunto alla tua libreria';
  }

  @override
  String get errorAddingBook => 'Errore durante l\'aggiunta del libro';

  @override
  String get recentSessions => 'Sessioni recenti';

  @override
  String get recentBadges => 'Badge recenti';

  @override
  String get friendsActivity => 'Attività dei tuoi amici';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get friendsNotReadToday => 'I tuoi amici non hanno ancora letto oggi';

  @override
  String get noActivityYet => 'Ancora nessuna attività';

  @override
  String get addFriendsToSeeActivity =>
      'Aggiungi amici per vedere cosa leggono!';

  @override
  String get shareInviteText =>
      '📖 Unisciti a me su LexDay!\n\nCosa stai leggendo? 👀\nhttps://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String errorGeneric(String message) {
    return 'Errore: $message';
  }

  @override
  String get myLibrary => 'La mia libreria';

  @override
  String get refreshTooltip => 'Aggiorna';

  @override
  String get searchBook => 'Cerca un libro...';

  @override
  String get statusLabel => 'Stato';

  @override
  String get genreLabel => 'Genere';

  @override
  String get noBooksInLibrary => 'Nessun libro nella tua libreria';

  @override
  String get scanOrSyncBooks =>
      'Scansiona una copertina o sincronizza i tuoi libri Kindle';

  @override
  String authorFoundForBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'libri',
      one: 'libro',
    );
    return 'Autore trovato per $count $_temp0';
  }

  @override
  String get noAuthorFound => 'Nessun autore trovato';

  @override
  String get errorSearchingAuthors => 'Errore durante la ricerca degli autori';

  @override
  String get searchingInProgress => 'Ricerca in corso...';

  @override
  String get searchMissingAuthors => 'Cerca gli autori mancanti';

  @override
  String get settings => 'Impostazioni';

  @override
  String get profileSection => 'Profilo';

  @override
  String get editName => '✏️ Modifica il nome';

  @override
  String get uploadingPhoto => '📸 Caricamento in corso...';

  @override
  String get changeProfilePicture => '📸 Cambia la foto del profilo';

  @override
  String get subscriptionSection => 'Abbonamento';

  @override
  String get upgradeToPremium => 'Passa a Premium';

  @override
  String get freeTrial => 'Prova gratuita';

  @override
  String freeTrialUntil(String date) {
    return 'Prova gratuita (fino al $date)';
  }

  @override
  String get premiumActive => 'Premium attivo';

  @override
  String premiumActiveUntil(String date) {
    return 'Premium attivo (fino al $date)';
  }

  @override
  String get manageSubscriptionTitle => 'Gestisci il mio abbonamento';

  @override
  String manageSubscriptionButton(String store) {
    return 'Gestisci su $store';
  }

  @override
  String manageSubscriptionHint(String store) {
    return 'Per modificare o annullare il tuo abbonamento, apri la gestione degli abbonamenti di $store. L’annullamento ha effetto alla fine del periodo in corso.';
  }

  @override
  String get subPlanLabel => 'Piano';

  @override
  String get subPriceLabel => 'Prezzo';

  @override
  String get subStartDateLabel => 'Abbonato dal';

  @override
  String get subNextRenewalLabel => 'Prossimo rinnovo';

  @override
  String get subEndsOnLabel => 'Termina il';

  @override
  String get subAutoRenewLabel => 'Rinnovo automatico';

  @override
  String get enabled => 'Attivato';

  @override
  String get disabled => 'Disattivato';

  @override
  String get noActiveSubscription => 'Nessun abbonamento attivo';

  @override
  String get noActiveSubscriptionHint =>
      'Stai usando la versione gratuita di LexDay. Passa a Premium per sbloccare tutte le funzionalità.';

  @override
  String get purchasesRestored => 'Acquisti ripristinati con successo';

  @override
  String get noPurchasesToRestore => 'Nessun acquisto da ripristinare';

  @override
  String get privacySection => 'Privacy';

  @override
  String get privateProfile => '🔒 Profilo privato';

  @override
  String get statsHidden => 'Le tue statistiche sono nascoste';

  @override
  String get statsPublic => 'Le tue statistiche sono pubbliche';

  @override
  String get privateProfileInfoOn =>
      'Gli altri utenti vedranno solo il tuo nome e la tua foto del profilo.';

  @override
  String get privateProfileInfoOff =>
      'Gli altri utenti potranno vedere i tuoi badge, libri, flow e statistiche.';

  @override
  String get hideReadingHours => '⏱️ Nascondi le ore di lettura';

  @override
  String get readingHoursHidden => 'Le tue ore di lettura sono nascoste';

  @override
  String get readingHoursVisible => 'Le tue ore di lettura sono visibili';

  @override
  String get readingHoursInfo =>
      'Gli altri utenti non vedranno il tuo tempo di lettura totale.';

  @override
  String get profilePrivateEnabled =>
      'Profilo privato attivato. Solo i tuoi amici vedranno le tue statistiche.';

  @override
  String get profilePublicEnabled =>
      'Profilo pubblico attivato. Tutti possono vedere le tue statistiche.';

  @override
  String get readingHoursHiddenSnack => 'Ore di lettura nascoste.';

  @override
  String get readingHoursVisibleSnack => 'Ore di lettura visibili.';

  @override
  String get readingSection => 'Lettura';

  @override
  String get editReadingGoal => '🎯 Modifica l\'obiettivo di lettura';

  @override
  String get flowNotifications => '🔔 Notifiche del flow';

  @override
  String get kindleSection => 'Kindle';

  @override
  String get resyncKindle => '📚 Risincronizza Kindle';

  @override
  String get connectKindle => '📚 Collega Kindle';

  @override
  String lastSync(String date) {
    return '✅ Ultima sincronizzazione: $date';
  }

  @override
  String get autoSync => 'Sincronizzazione automatica';

  @override
  String get kindleAutoSyncDescription =>
      'Sincronizza i tuoi libri Kindle a ogni apertura';

  @override
  String get kindleSyncedSuccess => 'Kindle sincronizzato con successo!';

  @override
  String get kindleDisconnect => 'Scollega il mio Kindle';

  @override
  String get kindleDisconnectConfirmTitle => 'Scollegare l\'account Kindle?';

  @override
  String get kindleDisconnectConfirmMessage =>
      'I libri già importati resteranno nella tua libreria LexDay. I cookie di accesso, la cache locale e le tue statistiche Kindle verranno eliminati.';

  @override
  String get kindleDisconnectedSuccess => 'Account Kindle scollegato';

  @override
  String get notionSection => 'Notion';

  @override
  String connectedTo(String name) {
    return 'Connesso a $name';
  }

  @override
  String get notionSheetsDescription =>
      'Le tue schede di lettura possono essere inviate a Notion';

  @override
  String get reconnect => 'Riconnetti';

  @override
  String get disconnect => 'Scollega';

  @override
  String get connectNotion => '📝 Collega Notion';

  @override
  String get notionSyncDescription =>
      'Sincronizza le tue schede di lettura IA con un database Notion';

  @override
  String get disconnectNotionTitle => 'Scollegare Notion?';

  @override
  String get disconnectNotionMessage =>
      'Le schede già sincronizzate resteranno su Notion.';

  @override
  String get notionDisconnected => 'Notion scollegato';

  @override
  String get appearanceSection => 'Aspetto';

  @override
  String get lightTheme => '🌞 Tema chiaro';

  @override
  String get lightThemeActive => '🌞 Tema chiaro (attivo)';

  @override
  String get darkTheme => '🌙 Tema scuro';

  @override
  String get darkThemeActive => '🌙 Tema scuro (attivo)';

  @override
  String get systemTheme => '📱 Automatico';

  @override
  String get systemThemeActive => '📱 Automatico (attivo)';

  @override
  String get languageSection => 'Lingua';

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
  String get accountSection => 'Account';

  @override
  String get manageConnections => '🖥️ Gestisci connessioni e dispositivi';

  @override
  String get legalSection => 'Note legali';

  @override
  String get termsOfService => '📜 Termini di utilizzo';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get legalNoticesItem => '⚖️ Note legali';

  @override
  String get logoutTitle => 'Disconnettersi?';

  @override
  String get logoutMessage => 'Verrai disconnesso. Continuare?';

  @override
  String get cancel => 'Annulla';

  @override
  String get confirm => 'Conferma';

  @override
  String get logout => '❌ Disconnetti';

  @override
  String get dangerZone => 'Zona pericolosa';

  @override
  String get deleteAccountWarning =>
      'L\'eliminazione dell\'account è irreversibile.';

  @override
  String get deleteMyAccount => 'Elimina il mio account';

  @override
  String get deleteAccountTitle => 'Eliminare il tuo account?';

  @override
  String get deleteAccountMessage =>
      'Questa azione è irreversibile. Tutti i tuoi dati (libri, sessioni di lettura, badge, amici, gruppi) verranno eliminati definitivamente.';

  @override
  String get continueButton => 'Continua';

  @override
  String get confirmDeletion => 'Conferma l\'eliminazione';

  @override
  String get typeDeleteToConfirm => 'Per confermare, scrivi ELIMINA qui sotto:';

  @override
  String get deleteKeyword => 'ELIMINA';

  @override
  String get deleteForever => 'Elimina definitivamente';

  @override
  String errorDeletingAccount(String error) {
    return 'Errore durante l’eliminazione: $error';
  }

  @override
  String get editNameTitle => 'Modifica il nome';

  @override
  String get displayName => 'Nome visualizzato';

  @override
  String get save => 'Salva';

  @override
  String get nameMinLength => 'Il nome deve contenere almeno 2 caratteri';

  @override
  String get nameMaxLength => 'Il nome non deve superare i 50 caratteri';

  @override
  String get nameUpdated => 'Nome aggiornato!';

  @override
  String get takePhoto => 'Scatta una foto';

  @override
  String get chooseFromGallery => 'Scegli dalla galleria';

  @override
  String get imageTooLarge =>
      'Immagine troppo grande. Dimensione massima: 5 MB';

  @override
  String get unsupportedFormat => 'Formato non supportato. Usa JPG, PNG o WebP';

  @override
  String get notConnected => 'Non connesso';

  @override
  String get profilePictureUpdated => '✅ Foto del profilo aggiornata!';

  @override
  String timeAgoMinutes(int minutes) {
    return '$minutes min fa';
  }

  @override
  String timeAgoHours(int hours) {
    return '$hours h fa';
  }

  @override
  String timeAgoDays(int days) {
    return '$days g fa';
  }

  @override
  String get libraryEmpty => 'La tua libreria è vuota';

  @override
  String get sessionAbandoned => 'Sessione abbandonata';

  @override
  String get muse => '💡 Muse';

  @override
  String get newBook => 'Nuovo libro';

  @override
  String get myLibraryFab => 'La mia libreria';

  @override
  String get searchEllipsis => 'Cerca...';

  @override
  String get noBookFound => 'Nessun libro trovato';

  @override
  String get abandonSessionTitle => 'Abbandona la sessione';

  @override
  String get abandonSessionMessage =>
      'Vuoi davvero abbandonare questa sessione di lettura?';

  @override
  String get no => 'No';

  @override
  String get yes => 'Sì';

  @override
  String get leaveSessionTitle => 'Esci dalla sessione';

  @override
  String get leaveSessionMessage =>
      'La sessione resta attiva. Potrai terminarla più tardi.';

  @override
  String get stay => 'Resta';

  @override
  String get leave => 'Esci';

  @override
  String get sessionInProgress => 'SESSIONE IN CORSO';

  @override
  String get cancelSessionTitle => 'Annulla la sessione';

  @override
  String get cancelSessionMessage =>
      'Sei sicuro di voler annullare questa sessione di lettura?';

  @override
  String errorCapture(String error) {
    return 'Errore durante l’acquisizione: $error';
  }

  @override
  String get errorGoogleBooks => 'Errore nella ricerca su Google Libri';

  @override
  String get termsOfServiceTitle => 'Termini di utilizzo';

  @override
  String get privacyPolicyTitle => 'Informativa sulla privacy';

  @override
  String get legalNoticesTitle => 'Note legali';

  @override
  String get iAcceptTerms => 'Accetto i termini';

  @override
  String get sessionDuration => 'DURATA DELLA SESSIONE';

  @override
  String get startPage => 'Pagina di partenza';

  @override
  String get streakLabel => 'Serie';

  @override
  String streakDays(int days) {
    return '$days giorni';
  }

  @override
  String get endSessionSlide => 'Termina la sessione';

  @override
  String get abandonButton => 'Abbandona';

  @override
  String quickStartBanner(String title, int page) {
    return 'Stai leggendo $title, p. $page';
  }

  @override
  String get quickStartChange => 'Cambia';

  @override
  String get newAnnotation => 'Nuova annotazione';

  @override
  String get annotationText => 'Testo';

  @override
  String get annotationPhoto => 'Foto';

  @override
  String get annotationVoice => 'Vocale';

  @override
  String get retakePhoto => 'Rifai la foto';

  @override
  String get extractingText => 'Estrazione del testo...';

  @override
  String get micPermissionRequired => 'Permesso del microfono richiesto';

  @override
  String get tapToRecord => 'Tocca per registrare';

  @override
  String get recordingInProgress => 'Registrazione in corso...';

  @override
  String get retakeRecording => 'Rifai';

  @override
  String get transcriptionInProgress => 'Trascrizione in corso...';

  @override
  String get hintExtractedText => 'Testo estratto (modificabile)...';

  @override
  String get hintTranscription => 'Trascrizione (modificabile)...';

  @override
  String get hintAnnotation => 'Scrivi un pensiero, una citazione...';

  @override
  String get voiceAnnotationSaved => 'Annotazione vocale salvata!';

  @override
  String get annotationSaved => 'Annotazione salvata!';

  @override
  String get transcribing => 'Trascrizione...';

  @override
  String get pageHint => 'Pagina';

  @override
  String errorSelection(String error) {
    return 'Errore durante la selezione: $error';
  }

  @override
  String get pageNotDetected =>
      'Numero di pagina non rilevato. Inseriscilo manualmente.';

  @override
  String get pageNotDetectedManual =>
      'Numero di pagina non rilevato. Puoi inserirlo manualmente qui sotto.';

  @override
  String endPageBeforeStartDetailed(int endPage, int startPage) {
    return 'La pagina finale ($endPage) non può precedere la pagina iniziale ($startPage).';
  }

  @override
  String ocrError(String error) {
    return 'Errore OCR: $error';
  }

  @override
  String get invalidPageNumber => 'Inserisci un numero di pagina valido.';

  @override
  String get captureOrEnterPage =>
      'Scatta una foto o inserisci un numero di pagina.';

  @override
  String get endPageBeforeStart =>
      'La pagina finale non può precedere la pagina iniziale.';

  @override
  String get finishBookTitle => 'Termina il libro';

  @override
  String get finishBookConfirm => 'Complimenti! Hai finito questo libro?';

  @override
  String get yesFinished => 'Sì, finito!';

  @override
  String get endReading => 'Termina la lettura';

  @override
  String get currentSession => 'Sessione in corso';

  @override
  String startedAtPage(int page) {
    return 'Iniziata a pagina $page';
  }

  @override
  String durationValue(String duration) {
    return 'Durata: $duration';
  }

  @override
  String get instructions => 'Istruzioni';

  @override
  String get instructionEndPhoto => '1. Fotografa l\'ultima pagina letta';

  @override
  String get instructionEndVisible =>
      '2. Assicurati che il numero sia visibile';

  @override
  String get instructionEndValidate =>
      '3. Conferma per salvare i tuoi progressi';

  @override
  String get instructionStartPhoto => '1. Fotografa la pagina da cui inizi';

  @override
  String get instructionStartVisible =>
      '2. Assicurati che il numero di pagina sia visibile';

  @override
  String get instructionStartOcr =>
      '3. L\'OCR rileverà automaticamente il numero';

  @override
  String get takePhotoBtn => 'Scatta foto';

  @override
  String get galleryBtn => 'Galleria';

  @override
  String get analyzing => 'Analisi in corso...';

  @override
  String get photoCaptured => 'Foto acquisita:';

  @override
  String get pageCorrected => 'Pagina corretta:';

  @override
  String get pageDetected => 'Pagina rilevata:';

  @override
  String pagesReadCount(int count) {
    return 'Pagine lette: $count';
  }

  @override
  String get correctNumber => 'Correggi il numero';

  @override
  String get pageNumberLabel => 'Numero di pagina';

  @override
  String startPagePrefix(int page) {
    return 'Pagina di partenza: $page';
  }

  @override
  String get validate => 'Conferma';

  @override
  String get orEnterManually => 'Oppure inserisci direttamente il numero:';

  @override
  String get startReadingTitle => 'Inizia una lettura';

  @override
  String get sessionAlreadyActive => 'Una sessione è già in corso';

  @override
  String get resumeSession => 'Riprendi la sessione';

  @override
  String get startReadingSession => 'Avvia la sessione di lettura';

  @override
  String get congratulations => 'Complimenti!';

  @override
  String get bookFinishedExcl => 'Libro finito!';

  @override
  String get continueExcl => 'Continua così!';

  @override
  String get flowBadgeTitle => 'Badge Flow!';

  @override
  String consecutiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'giorni consecutivi',
      one: 'giorno consecutivo',
    );
    return '$days $_temp0!';
  }

  @override
  String museBookFinished(String title) {
    return 'Bravo per $title! Vuoi che Muse ti consigli la prossima lettura?';
  }

  @override
  String get later => 'Più tardi';

  @override
  String get chatWithMuse => 'Chatta con Muse';

  @override
  String get defaultUser => 'Utente';

  @override
  String get mySessions => 'Le mie sessioni';

  @override
  String get myStatistics => 'Statistiche';

  @override
  String get myLists => 'Le mie liste';

  @override
  String get statistics => 'Statistiche';

  @override
  String get readingStatistics => 'Statistiche di lettura';

  @override
  String get featureComingSoon => 'Funzionalità in arrivo';

  @override
  String get cannotAddBook => 'Impossibile aggiungere questo libro';

  @override
  String get titleAuthorPagesRequired => 'Titolo, autore e pagine obbligatori';

  @override
  String get bookAdded => 'Libro aggiunto';

  @override
  String get errorAdding => 'Errore durante l\'aggiunta';

  @override
  String get addBookTitle => 'Aggiungi un libro';

  @override
  String get googleBooksSearchTitle => 'Ricerca su Google Libri';

  @override
  String get titleAuthorIsbn => 'Titolo, autore o ISBN';

  @override
  String get noTitleDefault => 'Senza titolo';

  @override
  String get addButton => 'Aggiungi';

  @override
  String get manualAdd => 'Aggiunta manuale';

  @override
  String get titleHint => 'Titolo';

  @override
  String get authorHint => 'Autore';

  @override
  String get totalPages => 'Pagine totali';

  @override
  String get activeSessionDialogTitle => 'Sessione in corso';

  @override
  String get activeSessionDialogMessage =>
      'Per questo libro c\'è già una sessione di lettura in corso.';

  @override
  String pageAtNumber(int page) {
    return 'Pagina $page';
  }

  @override
  String get whatDoYouWant => 'Cosa vuoi fare?';

  @override
  String get resume => 'Riprendi';

  @override
  String get sessionCompleted => 'SESSIONE TERMINATA';

  @override
  String get sessionCompletedTitle => 'Sessione terminata!';

  @override
  String get myReadingDefault => 'La mia lettura';

  @override
  String get durationStatLabel => 'durata';

  @override
  String get pagesReadStatLabel => 'pagine lette';

  @override
  String get streakStatLabel => 'serie';

  @override
  String streakDaysShort(int days) {
    return '$days g';
  }

  @override
  String get readingPace => 'Ritmo di lettura';

  @override
  String get avgTimePerPage => 'Tempo medio per pagina';

  @override
  String get estimatedBookEnd => 'Fine stimata del libro';

  @override
  String get vsYourAverage => 'rispetto alla tua media';

  @override
  String fasterPercent(int percent) {
    return '+$percent% più veloce';
  }

  @override
  String slowerPercent(int percent) {
    return '$percent% più lento';
  }

  @override
  String get withinAverage => 'Nella tua media';

  @override
  String get sessionInsights => 'Insight della sessione';

  @override
  String get viewFullReport => '✨ Vedi il resoconto completo';

  @override
  String get paceAndTrends => 'Ritmo, tendenze, fine stimata e altro';

  @override
  String get tryPremium => 'Prova';

  @override
  String get shareSession => 'Condividi la sessione';

  @override
  String get hideSession => 'Nascondi questa sessione';

  @override
  String get sessionHiddenFromRankings => 'Sessione nascosta dalle classifiche';

  @override
  String get errorHidingSession => 'Errore durante l\'occultamento';

  @override
  String get skip => 'Salta';

  @override
  String nPages(int count) {
    return '$count pagine';
  }

  @override
  String get bookCompletedHeader => 'LIBRO FINITO';

  @override
  String get bookCompletedTitle => 'Libro finito!';

  @override
  String get congratsFinished => 'Complimenti, hai finito';

  @override
  String get completed => 'Finito';

  @override
  String get ofReading => 'di lettura';

  @override
  String get sessions => 'sessioni';

  @override
  String readingDaysCount(int count) {
    return '$count giorni di lettura';
  }

  @override
  String get bookReport => 'Resoconto del libro';

  @override
  String get avgPace => 'Ritmo medio';

  @override
  String get preferredSlot => 'Fascia oraria preferita';

  @override
  String get bestSession => 'Sessione migliore';

  @override
  String get readingRegularity => 'Regolarità di lettura';

  @override
  String get morningSlot => 'Mattina (6–12)';

  @override
  String get afternoonSlot => 'Pomeriggio (12–18)';

  @override
  String get eveningSlot => 'Sera (18–22)';

  @override
  String get nightSlot => 'Notte (22–6)';

  @override
  String get unknownSlot => 'Sconosciuto';

  @override
  String pagesInDuration(int pages, String duration) {
    return '$pages pagine in $duration';
  }

  @override
  String daysPerWeek(String count) {
    return '$count g/sett.';
  }

  @override
  String get unlockedBadges => 'Badge sbloccati';

  @override
  String get share => 'Condividi';

  @override
  String get backToHome => 'Torna alla home';

  @override
  String get paceAndSlots => 'Ritmo, fasce orarie, regolarità e altro';

  @override
  String get clubSubtitle => 'community';

  @override
  String get readingClubs => 'Club di lettura';

  @override
  String get readingClub => 'Club di lettura';

  @override
  String get myClubs => 'I miei club';

  @override
  String get myGroups => 'I miei gruppi';

  @override
  String get discover => 'Scopri';

  @override
  String get discoverReadersTitle => 'Scopri lettori';

  @override
  String get discoverReadersSubtitle => 'Trova profili simili al tuo';

  @override
  String get createClub => 'Crea un club';

  @override
  String get noGroups => 'Nessun gruppo';

  @override
  String get createOrJoinGroup => 'Crea o unisciti a un gruppo di lettura';

  @override
  String get noPublicGroups => 'Nessun gruppo pubblico';

  @override
  String get beFirstToCreate => 'Sii il primo a creare un gruppo pubblico!';

  @override
  String get privateTag => 'Privato';

  @override
  String get adminTag => 'Admin';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'membri',
      one: 'membro',
    );
    return '$count $_temp0';
  }

  @override
  String byCreator(String name) {
    return 'di $name';
  }

  @override
  String get limitReached => 'Limite raggiunto';

  @override
  String groupLimitMessage(int max) {
    return 'Hai raggiunto il limite di $max club di lettura. Passa a Premium per unirti a quanti ne vuoi!';
  }

  @override
  String get becomePremium => 'Diventa Premium';

  @override
  String get leaveGroupTitle => 'Lasciare il gruppo?';

  @override
  String get leaveGroupMessage => 'Vuoi davvero lasciare questo gruppo?';

  @override
  String get leftGroup => 'Hai lasciato il gruppo';

  @override
  String get groupNotFound => 'Gruppo non trovato';

  @override
  String get members => 'Membri';

  @override
  String get activities => 'Attività';

  @override
  String get activeChallenges => 'Sfide attive';

  @override
  String get createChallenge => 'Crea una sfida';

  @override
  String get noChallengeActive => 'Nessuna sfida attiva';

  @override
  String get groupActivities => 'Attività del gruppo';

  @override
  String get noActivity => 'Nessuna attività';

  @override
  String get activitiesWillAppear => 'Le attività dei membri appariranno qui';

  @override
  String readPagesOf(int pages, String title) {
    return 'ha letto $pages pagine di \"$title\"';
  }

  @override
  String finishedBook(String title) {
    return 'ha finito \"$title\" 🎉';
  }

  @override
  String get joinedGroup => 'è entrato nel gruppo';

  @override
  String recommendsBook(String title) {
    return 'consiglia \"$title\"';
  }

  @override
  String get unknownActivity => 'attività sconosciuta';

  @override
  String get justNow => 'Adesso';

  @override
  String get createGroupTitle => 'Crea un gruppo';

  @override
  String get addPhoto => 'Aggiungi una foto';

  @override
  String get groupNameRequired => 'Nome del gruppo *';

  @override
  String get groupNameHint => 'Es. Club dei lettori di fantascienza';

  @override
  String get nameRequired => 'Il nome è obbligatorio';

  @override
  String get descriptionOptional => 'Descrizione (facoltativa)';

  @override
  String get describeGroup => 'Descrivi il tuo gruppo di lettura...';

  @override
  String get privateGroup => 'Gruppo privato';

  @override
  String get inviteOnly => 'Accessibile solo su invito';

  @override
  String get visibleToAll => 'Visibile a tutti gli utenti';

  @override
  String get creatorAdminInfo =>
      'In quanto creatore, sarai automaticamente amministratore del gruppo e potrai invitare altri membri.';

  @override
  String get createGroup => 'Crea il gruppo';

  @override
  String get groupCreated => 'Gruppo creato con successo!';

  @override
  String get allFriendsInGroup =>
      'Tutti i tuoi amici sono già membri del gruppo';

  @override
  String get inviteFriend => 'Invita un amico';

  @override
  String invitationSent(String name) {
    return '✅ Invito inviato a $name';
  }

  @override
  String roleUpdated(String name) {
    return 'Ruolo di $name aggiornato';
  }

  @override
  String get removeFromGroupTitle => 'Rimuovere dal gruppo?';

  @override
  String removeFromGroupMessage(String name) {
    return 'Vuoi rimuovere $name dal gruppo?';
  }

  @override
  String get removeButton => 'Rimuovi';

  @override
  String memberRemoved(String name) {
    return '$name è stato rimosso dal gruppo';
  }

  @override
  String get demoteToMember => 'Retrocedi a membro';

  @override
  String get promoteAdmin => 'Promuovi ad admin';

  @override
  String get removeFromGroup => 'Rimuovi dal gruppo';

  @override
  String membersCount(int count) {
    return 'Membri ($count)';
  }

  @override
  String get noMembers => 'Nessun membro';

  @override
  String get youTag => 'Tu';

  @override
  String get administrator => 'Amministratore';

  @override
  String get memberRole => 'Membro';

  @override
  String get photoUpdated => 'Foto aggiornata';

  @override
  String get changesSaved => 'Modifiche salvate';

  @override
  String get deleteGroupTitle => 'Eliminare il gruppo?';

  @override
  String get deleteGroupMessage =>
      'Questa azione è irreversibile. Tutti i membri verranno rimossi e i dati del gruppo andranno persi.';

  @override
  String get deleteButton => 'Elimina';

  @override
  String get confirmDeleteGroupTitle => 'Conferma l\'eliminazione';

  @override
  String confirmDeleteGroupMessage(String name) {
    return 'Vuoi davvero eliminare definitivamente \"$name\"?';
  }

  @override
  String get groupDeleted => 'Gruppo eliminato';

  @override
  String get currentReading => 'Lettura del momento';

  @override
  String get noCurrentReading => 'Nessun libro in corso';

  @override
  String get setCurrentReading => 'Imposta la lettura del gruppo';

  @override
  String get inviteMembers => 'Invita membri';

  @override
  String get changeImage => 'Cambia immagine';

  @override
  String get groupSettings => 'Impostazioni del gruppo';

  @override
  String get groupPhoto => 'Foto del gruppo';

  @override
  String get information => 'Informazioni';

  @override
  String get description => 'Descrizione';

  @override
  String get visibility => 'Visibilità';

  @override
  String get publicGroup => 'Gruppo pubblico';

  @override
  String get saveChanges => 'Salva le modifiche';

  @override
  String get manageMembers => 'Gestisci i membri';

  @override
  String get manageMembersSubtitle => 'Visualizza, invita e gestisci i ruoli';

  @override
  String get deleteChallengeTitle => 'Eliminare la sfida?';

  @override
  String get deleteChallengeMessage => 'Questa azione è irreversibile.';

  @override
  String get challengeDeleted => 'Sfida eliminata';

  @override
  String get expired => 'Scaduta';

  @override
  String daysRemaining(int days) {
    return '$days g rimasti';
  }

  @override
  String hoursRemaining(int hours) {
    return '$hours h rimaste';
  }

  @override
  String minutesRemaining(int minutes) {
    return '$minutes min rimasti';
  }

  @override
  String get readABook => 'Leggere un libro';

  @override
  String pagesToRead(int count) {
    return '$count pagine da leggere';
  }

  @override
  String dailyChallenge(int minutes, int days) {
    return '$minutes min/giorno per $days giorni';
  }

  @override
  String get challengeDetail => 'Dettaglio della sfida';

  @override
  String get leaveChallenge => 'Lascia la sfida';

  @override
  String get joinChallenge => 'Unisciti alla sfida';

  @override
  String get leftChallenge => 'Hai lasciato la sfida';

  @override
  String get joinedChallenge => 'Partecipi alla sfida!';

  @override
  String participantsCount(int count) {
    return 'Partecipanti ($count)';
  }

  @override
  String get noParticipants => 'Nessun partecipante';

  @override
  String get challengeCompleted => 'Completata!';

  @override
  String get challengeInProgress => 'In corso...';

  @override
  String progressPages(int progress, int target) {
    return '$progress / $target pagine';
  }

  @override
  String progressDays(int progress, int target) {
    return '$progress / $target giorni';
  }

  @override
  String get myProgress => 'I miei progressi';

  @override
  String get completedTag => 'Completata';

  @override
  String get newChallenge => 'Nuova sfida';

  @override
  String get challengeType => 'Tipo di sfida';

  @override
  String get challengeTitleRequired => 'Titolo della sfida *';

  @override
  String get challengeTitleHint => 'Es. Maratona di lettura';

  @override
  String get titleRequired => 'Il titolo è obbligatorio';

  @override
  String get startDate => 'Data di inizio';

  @override
  String get startsOn => 'Inizia il';

  @override
  String get startsToday => 'Oggi';

  @override
  String get upcoming => 'In arrivo';

  @override
  String daysUntilStart(int days) {
    return 'Tra $days g';
  }

  @override
  String get challengeStartNotifTitle => 'La sfida inizia oggi!';

  @override
  String get deadline => 'Scadenza';

  @override
  String get createChallengeBtn => 'Crea la sfida';

  @override
  String get challengeCreated => 'Sfida creata!';

  @override
  String get pagesType => 'Pagine';

  @override
  String get bookType => 'Libro';

  @override
  String get dailyType => 'Quotidiana';

  @override
  String get bookToRead => 'Libro da leggere';

  @override
  String get goalLabel => 'Obiettivo';

  @override
  String get pagesCountRequired => 'Numero di pagine *';

  @override
  String get pagesCountHint => 'Es. 200';

  @override
  String get pagesUnit => 'pagine';

  @override
  String get required => 'Obbligatorio';

  @override
  String get invalidNumber => 'Numero non valido';

  @override
  String get dailyGoal => 'Obiettivo giornaliero';

  @override
  String get dailyMinutesRequired => 'Minuti di lettura al giorno *';

  @override
  String get dailyMinutesHint => 'Es. 30';

  @override
  String get minPerDay => 'min/giorno';

  @override
  String get daysCountRequired => 'Numero di giorni *';

  @override
  String get daysCountHint => 'Es. 7';

  @override
  String get daysUnit => 'giorni';

  @override
  String get oneWeek => '1 sett.';

  @override
  String get twoWeeks => '2 sett.';

  @override
  String get oneMonth => '1 mese';

  @override
  String get expiresOn => 'Scade il';

  @override
  String get chooseBook => 'Scegli un libro';

  @override
  String get searchBookHint => 'Cerca un libro...';

  @override
  String get noResult => 'Nessun risultato';

  @override
  String get selectBookPrompt => 'Seleziona un libro';

  @override
  String readBookTitle(String title) {
    return 'Leggi \"$title\"';
  }

  @override
  String get privateProfileLabel => 'Profilo privato';

  @override
  String privateProfileMessage(String name) {
    return 'Questo profilo è privato. Aggiungi $name come amico per vedere le sue statistiche.';
  }

  @override
  String get books => 'Libri';

  @override
  String get viewFullProfile => 'Vedi il profilo completo';

  @override
  String get followLabel => 'Aggiungi questo amico';

  @override
  String get pagesLabel => 'Pagine';

  @override
  String get readingLabel => 'Lettura';

  @override
  String get flowLabel => 'Flow';

  @override
  String get recentActivity => 'Attività recente';

  @override
  String get noRecentActivity => 'Nessuna attività recente';

  @override
  String get theirBadges => 'I suoi badge';

  @override
  String get theirBooks => 'Le sue letture';

  @override
  String get finishedBooksSection => 'Finiti';

  @override
  String get noBooksYet => 'Ancora nessun libro';

  @override
  String get removeFriend => 'Rimuovi dagli amici';

  @override
  String get cancelRequest => 'Annulla la richiesta';

  @override
  String get addFriend => 'Aggiungi come amico';

  @override
  String get removeFriendTitle => 'Rimuovere questo amico?';

  @override
  String removeFriendMessage(String name) {
    return 'Vuoi rimuovere $name dai tuoi amici?';
  }

  @override
  String get requestSent => 'Richiesta inviata';

  @override
  String get requestCancelled => 'Richiesta annullata';

  @override
  String get friendRemoved => 'Amico rimosso';

  @override
  String get today => 'Oggi';

  @override
  String get yesterday => 'Ieri';

  @override
  String daysAgo(int days) {
    return '$days giorni fa';
  }

  @override
  String get myFriends => 'I miei amici';

  @override
  String get findFriends => 'Trova amici';

  @override
  String get retry => 'Riprova';

  @override
  String get noFriendFound => 'Nessun amico trovato';

  @override
  String get addFriendsToSeeActivityMessage =>
      'Aggiungi amici per vedere la loro attività!';

  @override
  String get friendRemovedSnack => 'Amico rimosso';

  @override
  String cannotRemoveFriend(String error) {
    return 'Impossibile rimuovere questo amico: $error';
  }

  @override
  String get searchLabel => 'Cerca';

  @override
  String get friends => 'Amici';

  @override
  String get groups => 'Gruppi';

  @override
  String get searchByName => 'Cerca per nome';

  @override
  String get groupName => 'Nome del gruppo';

  @override
  String get inviteToRead => 'Invita i tuoi amici a leggere';

  @override
  String get shareWhatYouRead => 'Condividi cosa stai leggendo adesso';

  @override
  String get typeMin2Chars => 'Scrivi almeno 2 caratteri per cercare';

  @override
  String get invitationSentShort => 'Invito inviato';

  @override
  String get cannotAddFriend => 'Impossibile aggiungere questo amico';

  @override
  String get cannotCancelRequest => 'Impossibile annullare la richiesta';

  @override
  String relationAlreadyExists(String status) {
    return 'Relazione già $status';
  }

  @override
  String get invalidUser => 'Utente non valido';

  @override
  String get connectToAddFriend => 'Accedi per aggiungere un amico';

  @override
  String get errorDuringSearch => 'Errore durante la ricerca';

  @override
  String get firstSessionBravo =>
      'Bravo per la tua prima\nsessione di lettura!';

  @override
  String get friendsReadToo =>
      'Anche i tuoi amici leggono.\nAggiungili per vedere la loro attività!';

  @override
  String get findMyFriends => 'Trova i miei amici';

  @override
  String get searchingContacts => 'Ricerca dei tuoi amici...';

  @override
  String get noContactOnLexDay => 'Nessun contatto usa ancora LexDay';

  @override
  String friendsFoundOnLexDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'amici trovati',
      one: 'amico trovato',
    );
    return '$count $_temp0 su LexDay';
  }

  @override
  String get inviteFriendsToJoin => 'Invita i tuoi amici su LexDay!';

  @override
  String get sent => 'Inviato';

  @override
  String get contactsAccessDenied => 'Accesso ai contatti negato';

  @override
  String get cannotAccessContacts => 'Impossibile accedere ai contatti';

  @override
  String get authorizeContactsSettings =>
      'Per trovare i tuoi amici, consenti l\'accesso ai contatti nelle impostazioni.';

  @override
  String get errorOccurredRetryLater =>
      'Si è verificato un errore. Riprova più tardi.';

  @override
  String get openSettings => 'Apri le impostazioni';

  @override
  String get findContactsFriends => 'Trova amici';

  @override
  String get searchingYourContacts => 'Ricerca tra i tuoi contatti...';

  @override
  String get noContactFound => 'Nessun contatto trovato';

  @override
  String get contactsNotOnLexDay =>
      'I tuoi contatti sembrano non usare ancora LexDay.';

  @override
  String get alreadyOnLexDay => 'Già su LexDay';

  @override
  String get inviteToLexDay => 'Invita su LexDay';

  @override
  String get invited => 'Invitato';

  @override
  String get invite => 'Invita';

  @override
  String get authorizeContacts =>
      'Per trovare i tuoi amici, consenti l\'accesso ai tuoi contatti.';

  @override
  String get cannotAccessContactsRetry =>
      'Impossibile accedere ai tuoi contatti. Riprova più tardi.';

  @override
  String get badgeUnlockedByFriend => 'ha sbloccato un badge';

  @override
  String get timeAgoRecently => 'Di recente';

  @override
  String get onboardingAddBookTitle =>
      'Che libro stai leggendo in questo momento?';

  @override
  String get onboardingAddBookSubtitle =>
      'Scansiona la copertina o cercalo per titolo per iniziare';

  @override
  String get onboardingSearchHint => 'Titolo o autore...';

  @override
  String get onboardingBooksAddedHeader => 'Libri aggiunti';

  @override
  String onboardingBooksAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'libri aggiunti',
      one: 'libro aggiunto',
    );
    return '$count $_temp0';
  }

  @override
  String get feedFindFriendsTitle => 'Leggi con i tuoi amici!';

  @override
  String get feedFindFriendsSubtitle =>
      'Aggiungi amici per scoprire le loro letture\ne condividere con loro le tue sessioni';

  @override
  String get feedEmptyTitle => 'Il tuo feed è vuoto';

  @override
  String get feedEmptySubtitle => 'Invita degli amici per riempirlo!';

  @override
  String get feedOrSearchFriends => 'Oppure cerca amici su LexDay';

  @override
  String get feedShareLink => 'Condividi il link';

  @override
  String get feedPeopleYouMayKnow => 'Potresti conoscere';

  @override
  String get feedRequestPending => 'In attesa';

  @override
  String get feedReadersToDiscover => 'Lettori da scoprire';

  @override
  String get feedTrendingBooksTitle => 'Top libri del momento';

  @override
  String get feedListsCuratedBy => 'Selezioni curate da LexDay';

  @override
  String get feedSeeAllArrow => 'Vedi tutto →';

  @override
  String get feedSeeAllListsArrow => 'Vedi tutte\nle liste →';

  @override
  String get feedDiscoverCommunity => 'Scopri la community';

  @override
  String get feedActiveReadersTitle => 'Stanno leggendo';

  @override
  String get feedLiveBadge => 'IN DIRETTA';

  @override
  String feedSinceMinutes(int minutes) {
    return 'Da $minutes min';
  }

  @override
  String feedSinceHours(int hours) {
    return 'Da $hours h';
  }

  @override
  String feedPageOfTotal(int current, int total) {
    return 'Pagina $current / $total';
  }

  @override
  String get feedBookFinishedShout => 'LIBRO FINITO';

  @override
  String get statsPeriodAllTime => 'Sempre';

  @override
  String get statsHeroWeekEyebrow => 'LA TUA SETTIMANA';

  @override
  String get statsHeroMonthEyebrow => 'IL TUO MESE';

  @override
  String get statsHeroYearEyebrow => 'IL TUO ANNO DI LETTURA';

  @override
  String get statsHeroAllTimeEyebrow => 'LA TUA LIBRERIA';

  @override
  String get statsHeroWeekSubtitle => 'pagine, questa settimana';

  @override
  String get statsHeroMonthSubtitle => 'pagine, questo mese';

  @override
  String get statsHeroYearSubtitle => 'pagine, da gennaio';

  @override
  String get statsHeroAllTimeSubtitle => 'pagine, dalla tua prima sessione';

  @override
  String get statsHeadlineDefault => 'Le tue letture, mese dopo mese';

  @override
  String statsHeadlinePeakMonth(String month) {
    return '$month resta il tuo mese più intenso';
  }

  @override
  String get statsHeadlineLibrary => 'Ciò che compone la tua libreria';

  @override
  String statsHeadlineTopGenre(String genre) {
    return '$genre resta la tua bussola';
  }

  @override
  String get statsNoDataYet => 'Ancora nessun dato';

  @override
  String get statsGenreOne => 'GENERE';

  @override
  String get statsGenreMany => 'GENERI';

  @override
  String get statsYourBadges => 'I tuoi badge';

  @override
  String get statsNoBadgeUnlocked => 'Nessun badge sbloccato';

  @override
  String get statsPersonalRecords => 'Record personali';

  @override
  String get statsRecordLongestSession => 'Sessione più lunga';

  @override
  String get statsRecordBestFlow => 'Miglior flow';

  @override
  String get statsRecordPagesRead => 'Pagine lette';

  @override
  String get statsRecordBooksFinished => 'Libri finiti';

  @override
  String get statsRecordSessions => 'Sessioni';

  @override
  String get statsRecordReadingHours => 'Ore di lettura';

  @override
  String statsDaysShort(int days) {
    return '$days g';
  }

  @override
  String get statsSlotMorning => 'Mattina';

  @override
  String get statsSlotNoon => 'Mezzogiorno';

  @override
  String get statsSlotEvening => 'Sera';

  @override
  String get statsSlotNight => 'Notte';

  @override
  String get purchasePending =>
      'Acquisto annullato o non ancora confermato. Se ti è stato addebitato l\'importo, il tuo accesso Premium si attiverà non appena lo store lo confermerà: puoi anche toccare «Ripristina acquisti».';

  @override
  String get purchaseFailed =>
      'L\'acquisto non è andato a buon fine. Controlla la connessione e il metodo di pagamento, poi riprova.';

  @override
  String get errorOccurred => 'Si è verificato un errore';

  @override
  String get shareInviteToLexDay =>
      'Unisciti a me su LexDay per seguire le nostre letture insieme! Scarica l\'app: https://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String get friendRequests => 'Richieste di amicizia';

  @override
  String get cannotGetRequests => 'Impossibile recuperare le richieste';

  @override
  String get friendAdded => 'Amico aggiunto';

  @override
  String get requestDeclined => 'Richiesta rifiutata';

  @override
  String get actionImpossible => 'Azione impossibile';

  @override
  String get noRequest => 'Nessuna richiesta';

  @override
  String get museGreeting =>
      'Ciao, sono Muse, la tua consulente di lettura. Cosa ti va di leggere?';

  @override
  String get museRecommendNovel => 'Consigliami un romanzo';

  @override
  String get museSimilarBook => 'Un libro simile al mio ultimo';

  @override
  String get museClassic => 'Un classico da scoprire';

  @override
  String get museGiftChip => '🎁 Un libro da regalare';

  @override
  String get museFollowLessKnown => 'Spunti meno conosciuti';

  @override
  String get museFollowShorter => 'Più breve, meno di 250 pagine';

  @override
  String get museAlreadyRead => 'Già letto';

  @override
  String get museNotForMe => 'Non fa per me';

  @override
  String get museFeedbackNoted => 'Annotato, non te lo riproporrò.';

  @override
  String get museFollowSameAuthor => 'Un altro libro dello stesso autore';

  @override
  String museStarterAfterReading(String title) {
    return 'Sto leggendo «$title», cosa leggo dopo?';
  }

  @override
  String museStarterLikeFinished(String title) {
    return 'Qualcosa nello spirito di «$title»';
  }

  @override
  String get recoLimitedHint =>
      'I tuoi consigli IA gratuiti di questo mese sono esauriti: ecco gli ultimi generati.';

  @override
  String get museGiftPrefill => 'Che libro potrei regalare a ';

  @override
  String get museAssistantLabel => 'Assistente letteraria';

  @override
  String get museHeroSubtitle => 'Un libro, una domanda, una voglia…';

  @override
  String get museComposerHint => 'Cosa cerchi oggi?';

  @override
  String get museComposerSubhint => 'Titolo, autore, domanda…';

  @override
  String get museModeChat => 'Chatta';

  @override
  String get museModeSearch => 'Cerca un libro';

  @override
  String get museChipFavorite => 'Il preferito del momento';

  @override
  String get museFavoritePrompt => 'Qual è il tuo preferito del momento?';

  @override
  String get museSectionRecent => 'Recenti';

  @override
  String get museSectionConversations => 'Conversazioni';

  @override
  String get museSeeAll => 'Vedi tutto';

  @override
  String get museContinueConversation => 'Continua la conversazione';

  @override
  String museSearchPrefix(String query) {
    return 'Cerco un libro: $query';
  }

  @override
  String freeMessagesUsed(int max) {
    return 'Hai usato i tuoi $max messaggi gratuiti di questo mese';
  }

  @override
  String get subscribeForUnlimited =>
      'Abbonati per chattare senza limiti con Muse!';

  @override
  String get discoverSubscription => 'Scopri l\'abbonamento';

  @override
  String get askRecommendation => 'Chiedi un consiglio...';

  @override
  String cannotLoadBook(String error) {
    return 'Impossibile caricare il libro: $error';
  }

  @override
  String get inBookstore => 'In libreria';

  @override
  String get findNearMe => 'Trova vicino a me';

  @override
  String get enableLocationSettings =>
      'Attiva la localizzazione nelle impostazioni';

  @override
  String get locationAccessRequired => 'Accesso alla posizione richiesto';

  @override
  String get addToList => 'Aggiungi a una lista';

  @override
  String get addToThisList => 'Aggiungi alla lista';

  @override
  String get addToMyLibrary => 'Aggiungi alla mia libreria';

  @override
  String get seeAllAuthorBooks => 'Vedi tutti i suoi libri';

  @override
  String get noPersonalList => 'Nessuna lista personale.';

  @override
  String get createNewList => 'Crea una nuova lista';

  @override
  String addedToList(String title) {
    return 'Aggiunto a \"$title\"';
  }

  @override
  String get deleteConversation => 'Elimina la conversazione';

  @override
  String get deleteConversationConfirm =>
      'Sei sicuro di voler eliminare questa conversazione?';

  @override
  String get unlimitedChatbot => 'Uso illimitato del chatbot, abbonati';

  @override
  String messagesUsedCount(int used, int max) {
    return '$used/$max messaggi usati questo mese';
  }

  @override
  String get noConversation => 'Nessuna conversazione';

  @override
  String get startConversationMuse =>
      'Avvia una conversazione con Muse per ricevere consigli di lettura personalizzati.';

  @override
  String get newConversation => 'Nuova conversazione';

  @override
  String get readingLists => 'Liste di lettura';

  @override
  String nBooks(int count) {
    return '$count libri';
  }

  @override
  String nReaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'lettori',
      one: 'lettore',
    );
    return '$count $_temp0';
  }

  @override
  String nRead(int read, int total) {
    return '$read/$total letti';
  }

  @override
  String get deleteListTitle => 'Eliminare questa lista?';

  @override
  String deleteListMessage(String title) {
    return 'La lista \"$title\" verrà eliminata definitivamente.';
  }

  @override
  String get editButton => 'Modifica';

  @override
  String get addBookToList => 'Aggiungi un libro';

  @override
  String get noBooksInList => 'Nessun libro in questa lista';

  @override
  String get addBooksFromLibrary =>
      'Aggiungi libri dalla tua libreria o cercando un titolo.';

  @override
  String get removeBookTitle => 'Rimuovere questo libro?';

  @override
  String removeBookMessage(String title) {
    return 'Rimuovere \"$title\" da questa lista?';
  }

  @override
  String get removeFromLibraryTitle => 'Eliminare dalla mia libreria?';

  @override
  String removeFromLibraryMessage(String title) {
    return 'Eliminare definitivamente \"$title\" dalla tua libreria?';
  }

  @override
  String get removeFromLibraryAction => 'Elimina';

  @override
  String get bookRemovedFromLibrary => 'Libro eliminato dalla tua libreria';

  @override
  String get myListsSection => 'Le mie liste';

  @override
  String get savedLists => 'Liste salvate';

  @override
  String get noList => 'Nessuna lista';

  @override
  String get createListCta =>
      'Crea la tua lista di lettura o scopri le nostre selezioni curate.';

  @override
  String get createList => 'Crea una lista';

  @override
  String listLimitMessage(int max) {
    return 'Hai raggiunto il limite di $max liste di lettura. Passa a Premium per crearne quante vuoi!';
  }

  @override
  String get ok => 'OK';

  @override
  String get goPremium => 'Passa a Premium';

  @override
  String get editList => 'Modifica la lista';

  @override
  String get newList => 'Nuova lista';

  @override
  String get listName => 'Nome della lista';

  @override
  String get listNameHint => 'Es. Libri da leggere quest\'estate';

  @override
  String get iconLabel => 'Icona';

  @override
  String get colorLabel => 'Colore';

  @override
  String get createListBtn => 'Crea la lista';

  @override
  String get defaultListName => 'La mia lista';

  @override
  String get publicList => 'Lista pubblica';

  @override
  String get privateList => 'Lista privata';

  @override
  String get publicListDescription => 'Visibile ai tuoi amici sul tuo profilo';

  @override
  String get privateListDescription => 'Visibile solo a te';

  @override
  String get listShareMakePublicTitle => 'Rendere pubblica la lista?';

  @override
  String listShareMakePublicMessage(String title) {
    return 'Per condividere «$title», la lista deve essere pubblica. Chiunque abbia il link potrà vederla.';
  }

  @override
  String get makePublicButton => 'Rendi pubblica';

  @override
  String get listShareLinkOption => 'Condividi il link';

  @override
  String get listShareLinkSubtitle => 'Pagina web consultabile senza app';

  @override
  String get listShareImageOption => 'Condividi come immagine';

  @override
  String get listShareImageSubtitle => 'Una card per Instagram o TikTok';

  @override
  String listShareText(String title, String url) {
    return '📚 La mia lista «$title» su LexDay:\n$url';
  }

  @override
  String listByOwner(String name) {
    return 'Lista di $name';
  }

  @override
  String get addBooksTitle => 'Aggiungi libri';

  @override
  String get myLibraryTab => 'La mia libreria';

  @override
  String get searchTab => 'Cerca';

  @override
  String get emptyLibrary => 'Libreria vuota';

  @override
  String get useSearchTab =>
      'Usa la scheda Cerca per trovare e aggiungere libri.';

  @override
  String get filterLibrary => 'Filtra la mia libreria...';

  @override
  String get searchTitleAuthor => 'Cerca un titolo o un autore...';

  @override
  String get tryMoreSpecific => 'Prova con un titolo più preciso';

  @override
  String get searchByTitleAuthor => 'Cerca un libro per titolo o autore';

  @override
  String get themePickerTitle => 'Tema di colori';

  @override
  String get themePickerSubtitle =>
      'Personalizza i colori dell\'app. Sage è il tema predefinito, gli altri sono disponibili con Premium.';

  @override
  String get themePickerSettingsLabel => 'Tema di colori';

  @override
  String get noReadingSession => 'Nessuna sessione di lettura';

  @override
  String get startSessionPrompt => 'Avvia una sessione per iniziare!';

  @override
  String get unknownBook => 'Libro sconosciuto';

  @override
  String get inProgressTag => 'In corso';

  @override
  String nPagesRead(int count) {
    return '$count pagine';
  }

  @override
  String get thisWeek => 'Questa settimana';

  @override
  String get thisMonth => 'Questo mese';

  @override
  String get sessionTag => 'SESSIONE';

  @override
  String get makeVisible => 'Rendi visibile';

  @override
  String get hideSessionBtn => 'Nascondi la sessione';

  @override
  String get sessionHiddenInfo => 'Sessione nascosta da classifiche e feed';

  @override
  String get bookProgression => 'Progressi del libro';

  @override
  String get durationLabel => 'durata';

  @override
  String get pagesReadLabel => 'pagine lette';

  @override
  String get paceLabel => 'ritmo';

  @override
  String get sessionProgression => 'Progressi della sessione';

  @override
  String plusPages(int count) {
    return '+$count pagine';
  }

  @override
  String get startLabel => 'Inizio';

  @override
  String get endLabel => 'Fine';

  @override
  String get timeline => 'Cronologia';

  @override
  String get sessionStart => 'inizio sessione';

  @override
  String ofReadingDuration(String duration) {
    return '$duration di lettura';
  }

  @override
  String get sessionEnd => 'fine sessione';

  @override
  String get unlockInsights => '✨ Sblocca i tuoi insight';

  @override
  String get deleteSessionTitle => 'Elimina la sessione';

  @override
  String get deleteSessionMessage =>
      'Vuoi davvero eliminare questa sessione di lettura? Questa azione è irreversibile.';

  @override
  String get sessionVisible => 'Sessione visibile nelle classifiche';

  @override
  String get errorModifying => 'Errore durante la modifica';

  @override
  String get sessionTooLongBanner =>
      'Questa sessione supera le 6 ore: non conta per il tuo flow né per i badge, ma resta registrata su questo libro. Ricorda di chiudere le sessioni prima la prossima volta.';

  @override
  String get sessionTooFastBanner =>
      'Il ritmo di questa sessione sembra troppo veloce per contare nelle tue statistiche. Resta comunque registrata su questo libro.';

  @override
  String get surpriseSessionBanner =>
      'Sessione perfetta — piccolo bonus del giorno';

  @override
  String get errorDeleting => 'Errore durante l\'eliminazione';

  @override
  String get endSessionError =>
      'Impossibile terminare la sessione al momento. Riprova tra un istante.';

  @override
  String get loadingError => 'Errore di caricamento';

  @override
  String get pagesReadByMonth => 'Pagine lette per mese';

  @override
  String get genreDistribution => 'Distribuzione dei generi';

  @override
  String get whenDoYouRead => 'Quando leggi';

  @override
  String get favoriteSchedules => 'I tuoi orari preferiti della settimana';

  @override
  String get yourGoals => 'I tuoi obiettivi';

  @override
  String get noGoalDefined => 'Nessun obiettivo definito';

  @override
  String get defineGoals => 'Definisci i tuoi obiettivi';

  @override
  String get notifications => 'Notifiche';

  @override
  String get readingReminders => 'Promemoria di lettura';

  @override
  String get remindersDescription =>
      'Resta motivato con promemoria quotidiani per mantenere il tuo flow di lettura.';

  @override
  String get enableNotifications => 'Attiva le notifiche';

  @override
  String get receiveDailyReminders => 'Ricevi promemoria quotidiani';

  @override
  String get reminderDays => 'Giorni dei promemoria';

  @override
  String get whichDays => 'In quali giorni vuoi essere avvisato?';

  @override
  String get reminderTime => 'Orario del promemoria';

  @override
  String get whenReminder => 'Quando vuoi ricevere il promemoria?';

  @override
  String get aboutNotifications => 'Informazioni sulle notifiche';

  @override
  String get notificationInfo =>
      'Riceverai una notifica nei giorni selezionati per ricordarti di leggere e mantenere il tuo flow.';

  @override
  String get notificationCenter => 'Centro notifiche';

  @override
  String get notificationCenterDescription =>
      'Gestisci le tue preferenze di notifica.';

  @override
  String get friendRequestNotifications => 'Richieste di amicizia';

  @override
  String get friendRequestNotificationsDesc =>
      'Ricevi una notifica per le nuove richieste di amicizia';

  @override
  String get emailSection => 'Email';

  @override
  String get emailSectionDescription =>
      'Scegli le notifiche che vuoi ricevere via email.';

  @override
  String get friendRequestEmail => 'Richieste di amicizia via email';

  @override
  String get friendRequestEmailDesc =>
      'Ricevi un\'email quando qualcuno ti invia una richiesta di amicizia';

  @override
  String get commentEmail => 'Commenti via email';

  @override
  String get commentEmailDesc =>
      'Ricevi un\'email quando qualcuno commenta una delle tue letture';

  @override
  String get pushSection => 'Notifiche push';

  @override
  String get pushSectionDescription => 'Notifiche sul tuo dispositivo.';

  @override
  String get settingsSaved => 'Preferenze salvate';

  @override
  String get myGoals => 'I miei obiettivi';

  @override
  String get goalsDescription =>
      'Personalizza i tuoi obiettivi per restare motivato e seguire i tuoi progressi.';

  @override
  String get goalsSaved => 'Obiettivi salvati!';

  @override
  String get freeGoal => 'Obiettivo libero';

  @override
  String get selectedGoals => '💡 Obiettivi selezionati';

  @override
  String get goalPrefix => 'Obiettivo:';

  @override
  String get saveMyGoals => 'Salva i miei obiettivi';

  @override
  String get goalsModifiable =>
      'Potrai modificare i tuoi obiettivi in qualsiasi momento';

  @override
  String get upgradeToLabel => 'Passa a';

  @override
  String get lexdayPremium => 'LexDay Premium';

  @override
  String get unlockPotential => 'Sblocca tutto il potenziale della tua lettura';

  @override
  String get whatPremiumUnlocks => 'Cosa sblocca Premium';

  @override
  String get seeLess => 'Mostra meno';

  @override
  String moreFeatures(int count) {
    return '+$count funzionalità';
  }

  @override
  String get choosePlan => 'Scegli un piano';

  @override
  String get cannotLoadOffers => 'Impossibile caricare le offerte';

  @override
  String get startFreeTrial => 'Inizia la prova gratuita';

  @override
  String get subscribe => 'Abbonati';

  @override
  String get freeTrialInfo =>
      'Prova gratuita di 7 giorni. Nessun pagamento immediato.\nAnnullabile in qualsiasi momento.';

  @override
  String get monthlyBillingInfo =>
      'Fatturazione mensile. Annullabile in qualsiasi momento.';

  @override
  String get restorePurchases => 'Ripristina acquisti';

  @override
  String get termsOfUse => 'Termini di utilizzo';

  @override
  String get welcomePremium => 'Benvenuto in LexDay Premium!';

  @override
  String get subscriptionRestored => 'Abbonamento ripristinato!';

  @override
  String get noSubscriptionFound => 'Nessun abbonamento trovato';

  @override
  String get featureHeader => 'FUNZIONALITÀ';

  @override
  String get freeHeader => 'GRATIS';

  @override
  String get premiumHeader => 'PREMIUM';

  @override
  String get alreadyFree => 'GIÀ INCLUSO GRATIS';

  @override
  String get annual => 'Annuale';

  @override
  String get monthly => 'Mensile';

  @override
  String get yourReadingFlow => 'Il tuo flow di lettura';

  @override
  String consecutiveDaysActive(int days) {
    return '$days giorni consecutivi, attivo';
  }

  @override
  String get daysLabel => 'giorni';

  @override
  String get currentFlow => 'Flow attuale';

  @override
  String get totalDays => 'giorni in totale';

  @override
  String get recordDays => 'giorni di record';

  @override
  String get flowFreeze => 'Flow Freeze';

  @override
  String get autoFreezeActive => 'Auto-freeze attivo';

  @override
  String get protect => 'Proteggi';

  @override
  String get unlimited => 'Illimitato';

  @override
  String freezesAvailable(int count) {
    return '$count/2 disponibili';
  }

  @override
  String get exhausted => 'Esaurito';

  @override
  String get premiumAutoFreezes =>
      'Passa a Premium per auto-freeze illimitati e freeze manuale.';

  @override
  String get useFreezeTitle => 'Usare il freeze?';

  @override
  String get useFreezeMessage =>
      'Proteggerà il tuo flow di ieri usando un freeze manuale.';

  @override
  String get flowHistory => 'Cronologia del flow';

  @override
  String get flowHistoryDescription =>
      'Scorri tutta la tua cronologia di lettura mese per mese';

  @override
  String get unlockWithPremium => 'Sblocca con Premium';

  @override
  String beatPercentile(int percentile) {
    return 'Hai battuto il $percentile% dei lettori regolari.';
  }

  @override
  String get bravoExcl => 'Bravo! ';

  @override
  String get keepReadingTomorrow =>
      'Continua a leggere domani per mantenere il tuo flow!';

  @override
  String get iAcceptThe => 'Accetto i ';

  @override
  String get termsOfUseLink => 'Condizioni Generali di Utilizzo';

  @override
  String get ofLexDay => ' di LexDay';

  @override
  String readingNow(String label) {
    return 'Sta leggendo · $label';
  }

  @override
  String get amazon => 'Amazon';

  @override
  String get libraryTitle => 'Libreria';

  @override
  String get librarySubtitle => 'la tua collezione';

  @override
  String get filterAll => 'Tutti';

  @override
  String get filterReading => 'In corso';

  @override
  String get filterRead => 'Letti';

  @override
  String get filterMyLists => 'Le mie liste';

  @override
  String get seeAll => 'Vedi tutto';

  @override
  String get currentlyReading => 'In corso';

  @override
  String get readBooks => 'Letti';

  @override
  String get noCurrentlyReading => 'Nessun libro in corso';

  @override
  String get noReadBooks => 'Nessun libro letto';

  @override
  String get allReadingBooks => 'Libri in corso';

  @override
  String get allFinishedBooks => 'Libri letti';

  @override
  String get newSessionSubtitle => 'NUOVA SESSIONE';

  @override
  String get startSessionTitle => 'Inizia';

  @override
  String get startFromBeginning => 'Inizia dall\'inizio';

  @override
  String addBookManuallyCta(String query) {
    return 'Aggiungi «$query» manualmente';
  }

  @override
  String get titleAuthorRequired => 'Titolo e autore obbligatori';

  @override
  String get cameraPermissionDenied => 'Accesso alla fotocamera negato';

  @override
  String get cameraPermissionHint =>
      'Consenti la fotocamera nelle impostazioni per scansionare, oppure cerca il libro per titolo.';

  @override
  String get searchByTitleButton => 'Cerca per titolo';

  @override
  String get scanBookCta => 'Scansiona un libro';

  @override
  String get endActiveSessionCta => 'Termina la sessione in corso';

  @override
  String get referralSection => 'Presenta un amico';

  @override
  String get referralInvite => 'Invita un amico · 14 giorni gratis';

  @override
  String get whatPageAreYouAt => 'A CHE PAGINA SEI?';

  @override
  String get scanPageBtn => 'Scansiona la pagina';

  @override
  String get galleryPageBtn => 'Galleria';

  @override
  String get launchSessionBtn => 'Avvia la sessione';

  @override
  String continueFromPage(int page) {
    return 'Continua da pagina $page';
  }

  @override
  String lastSessionPage(int page) {
    return 'Ultima sessione — pagina $page';
  }

  @override
  String pagesProgress(int current, int total) {
    return '$current / $total pagine';
  }

  @override
  String get noPreviousSession => 'Prima sessione';

  @override
  String sharedByUser(String name) {
    return 'Condiviso da $name';
  }

  @override
  String get sessionAnnotations => 'Annotazioni della sessione';

  @override
  String get annotateButton => 'Annota';

  @override
  String get comments => 'Commenti';

  @override
  String get writeComment => 'Scrivi un commento...';

  @override
  String get commentBeingValidated => 'Commento in fase di verifica...';

  @override
  String get commentPending => 'In attesa';

  @override
  String get noCommentsYet => 'Ancora nessun commento';

  @override
  String get beFirstToComment => 'Sii il primo a commentare!';

  @override
  String get replyAction => 'Rispondi';

  @override
  String replyingTo(String name) {
    return 'In risposta a $name';
  }

  @override
  String get send => 'Invia';

  @override
  String get reactionPremiumOnly => 'Reazione riservata ai membri Premium';

  @override
  String get nearbyBookstores => 'Librerie vicine';

  @override
  String get noBookstoresFound => 'Nessuna libreria trovata nelle vicinanze';

  @override
  String get bookstoresLoadError =>
      'Impossibile caricare le librerie. Controlla la connessione e riprova.';

  @override
  String get openNow => 'Aperto';

  @override
  String get closed => 'Chiuso';

  @override
  String get navigate => 'Itinerario';

  @override
  String get searchingBookstores => 'Ricerca di librerie...';

  @override
  String get loadMoreBookstores => 'Mostra altre librerie';

  @override
  String get offlineBanner =>
      'Offline — le sessioni verranno sincronizzate automaticamente';

  @override
  String get updateAvailableBanner =>
      'È disponibile una nuova versione di LexDay';

  @override
  String get updateAvailableAction => 'Aggiorna';

  @override
  String get sessionSavedOffline =>
      'Sessione salvata offline. Verrà sincronizzata alla riconnessione.';

  @override
  String offlineSyncSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessioni sincronizzate',
      one: '1 sessione sincronizzata',
    );
    return '$_temp0';
  }

  @override
  String get markAllRead => 'Segna tutto come letto';

  @override
  String get newNotifications => 'Nuove';

  @override
  String get recentNotifications => 'Recenti';

  @override
  String get noNotifications => 'Nessuna notifica';

  @override
  String get noNotificationsDesc =>
      'Riceverai notifiche per like, commenti e richieste di amicizia';

  @override
  String get notifTypeFriends => 'Amici';

  @override
  String get notifTypeLike => 'Like';

  @override
  String get notifTypeComment => 'Commento';

  @override
  String get notifTypeClub => 'Club';

  @override
  String get accept => 'Accetta';

  @override
  String get ignore => 'Ignora';

  @override
  String sentYouFriendRequest(String name) {
    return '$name ti ha inviato una richiesta di amicizia';
  }

  @override
  String sentGroupJoinRequest(String name, String groupName) {
    return '$name vuole unirsi a $groupName';
  }

  @override
  String likedYourReading(String name, String bookTitle) {
    return 'A $name è piaciuta la tua lettura di $bookTitle';
  }

  @override
  String commentedYourReading(String name, String bookTitle) {
    return '$name ha commentato la tua lettura di $bookTitle';
  }

  @override
  String repliedYourComment(String name, String bookTitle) {
    return '$name ha risposto al tuo commento su $bookTitle';
  }

  @override
  String get prizeSelections => 'Selezioni LexDay';

  @override
  String get prizeSelectionsSubtitle => 'Premi letterari ufficiali';

  @override
  String get officialLexDay => 'Ufficiale LexDay';

  @override
  String get bookSummary => 'Riassunto del libro';

  @override
  String get noDescriptionAvailable =>
      'Nessun riassunto disponibile per questo libro.';

  @override
  String get buyOnAmazon => 'Acquista su Amazon';

  @override
  String get amazonAffiliateDisclosure =>
      'In qualità di Affiliato Amazon io ricevo un guadagno dagli acquisti idonei.';

  @override
  String get requestToJoin => 'Chiedi di unirti';

  @override
  String get joinRequestSent => 'Richiesta inviata!';

  @override
  String get joinRequestPending => 'Richiesta in attesa…';

  @override
  String get joinRequestCancelled => 'Richiesta annullata';

  @override
  String joinRequestAccepted(String name) {
    return '$name è stato accettato nel club';
  }

  @override
  String joinRequestRejected(String name) {
    return 'Richiesta di $name rifiutata';
  }

  @override
  String pendingJoinRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count richieste in sospeso',
      one: '1 richiesta in sospeso',
    );
    return '$_temp0';
  }

  @override
  String get reject => 'Rifiuta';

  @override
  String get readingForLabel => 'LEGGO PER';

  @override
  String get readingForJustMe => 'Me';

  @override
  String get readingForDaughter => 'Mia figlia';

  @override
  String get readingForSon => 'Mio figlio';

  @override
  String get readingForFriend => 'Un amico / un\'amica';

  @override
  String get readingForGrandmother => 'Mia nonna';

  @override
  String get readingForGrandfather => 'Mio nonno';

  @override
  String get readingForPartner => 'Il mio partner / la mia partner';

  @override
  String get readingForFather => 'Mio padre';

  @override
  String get readingForMother => 'Mia madre';

  @override
  String get readingForOther => 'Altro';

  @override
  String get readingForAddPrompt => 'Letto per qualcuno?';

  @override
  String readingForDisplay(String person) {
    return 'Letto per $person';
  }

  @override
  String readWithDisplay(String person) {
    return 'Letto con $person';
  }

  @override
  String get readingForStatsTitle => 'Letture condivise';

  @override
  String get readingForStatsSubtitle =>
      'Tempo dedicato alla lettura per i tuoi cari';

  @override
  String readingForNoStats(String person) {
    return 'Non hai ancora nessuna sessione di lettura per $person';
  }

  @override
  String readingForSessions(int count) {
    return '$count sessioni';
  }

  @override
  String readingForMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String readingForPages(int pages) {
    return '$pages pagine';
  }

  @override
  String get refreshCovers => 'Aggiorna le copertine';

  @override
  String get refreshingCovers => 'Aggiornamento in corso…';

  @override
  String coversRefreshed(int count) {
    return '$count copertine aggiornate';
  }

  @override
  String get coversUpToDate => 'Tutte le copertine sono già aggiornate';

  @override
  String get friendsLabel => 'Amici';

  @override
  String get kindleLoginTitle => 'Accesso a Kindle';

  @override
  String get kindleTrustBanner =>
      'Connessione diretta ad Amazon. Le tue credenziali non transitano mai da LexDay.';

  @override
  String kindleBooksFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'libri trovati',
      one: 'libro trovato',
    );
    return '$_temp0';
  }

  @override
  String get kindleStepLibrary => 'Libri';

  @override
  String get kindleStepInsights => 'Statistiche';

  @override
  String get kindleStepImport => 'Importazione';

  @override
  String get kindlePhaseLoginTitle => 'Accedi ad Amazon';

  @override
  String get kindlePhaseLoginSubtitle =>
      'Le tue credenziali restano su Amazon,\nnon vi abbiamo mai accesso.';

  @override
  String get kindlePhaseConnectingTitle => 'Connessione riuscita!';

  @override
  String get kindlePhaseConnectingSubtitle =>
      'Reindirizzamento alla tua libreria…';

  @override
  String get kindlePhaseLibraryTitle => 'Recupero dei tuoi libri…';

  @override
  String get kindlePhaseLibrarySubtitle =>
      'Stiamo scorrendo la tua libreria Kindle.';

  @override
  String get kindlePhaseInsightsTitle => 'Analisi delle tue abitudini…';

  @override
  String get kindlePhaseInsightsSubtitle =>
      'Recuperiamo le tue statistiche di lettura.';

  @override
  String get kindlePhaseImportingTitle => 'Importazione in corso…';

  @override
  String get kindlePhaseImportingSubtitle =>
      'I tuoi libri stanno arrivando nella tua libreria LexDay.';

  @override
  String get kindlePhaseDoneTitle => 'Tutto pronto!';

  @override
  String get kindlePhaseDoneSubtitle =>
      'La tua libreria Kindle è sincronizzata.';

  @override
  String get kindleOnboardingTitle => 'Collega il tuo Kindle';

  @override
  String get kindleOnboardingSubtitle =>
      'Importa automaticamente la tua libreria Kindle.\nLe tue credenziali restano su Amazon,\nnon vi abbiamo mai accesso.';

  @override
  String get kindleOnboardingButton => 'Collega il mio Kindle';

  @override
  String get kindleOnboardingSkip => 'Salta questo passaggio';

  @override
  String get kindlePhaseErrorTitle =>
      'La sincronizzazione ha richiesto troppo tempo';

  @override
  String get kindlePhaseErrorSubtitle =>
      'Amazon non ha risposto in tempo.\nPuoi riprovare, di solito bastano pochi secondi.';

  @override
  String get kindleRetryButton => 'Riprova';

  @override
  String get kindleReviewTitle => 'Scegli i tuoi libri';

  @override
  String get kindleReviewSubtitle =>
      'Deseleziona quelli che non vuoi nella tua libreria LexDay.';

  @override
  String get kindleReviewSelectAll => 'Seleziona tutto';

  @override
  String get kindleReviewDeselectAll => 'Deseleziona tutto';

  @override
  String kindleReviewSelectedCount(int selected, int total) {
    return '$selected/$total selezionati';
  }

  @override
  String kindleReviewImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importa $count libri',
      one: 'Importa 1 libro',
      zero: 'Nessun libro da importare',
    );
    return '$_temp0';
  }

  @override
  String get kindleReviewStatusReading => 'In corso';

  @override
  String get kindleReviewStatusFinished => 'Finito';

  @override
  String get kindleReviewStatusToRead => 'Da leggere';

  @override
  String get premiumFeature => 'Funzionalità Premium';

  @override
  String get unlockFeatureWith => 'Sblocca con Premium';

  @override
  String get premiumUpsellCta => 'Scopri Premium';

  @override
  String get billingIssueTitle => 'Problema di pagamento';

  @override
  String get billingIssueSubtitle =>
      'Controlla il tuo metodo di pagamento per continuare';

  @override
  String savingsPercent(int percent) {
    return 'Risparmia il $percent%';
  }

  @override
  String get trialBadge => '7 giorni gratis';

  @override
  String get perMonth => '/mese';

  @override
  String thenPerYear(String price) {
    return 'poi $price/anno';
  }

  @override
  String get noCommitment => 'Senza impegno';

  @override
  String get recommended => '✦ Consigliato';

  @override
  String get freeIncludedSessions => 'Sessioni illimitate';

  @override
  String get freeIncludedLibrary => 'Libreria illimitata';

  @override
  String get freeIncludedStats =>
      'Statistiche e monitoraggio completo della lettura';

  @override
  String get freeIncludedFeed => 'Feed social';

  @override
  String get freeIncludedGoals => 'Obiettivi e badge di base';

  @override
  String get freeIncludedWrapped => 'Wrapped mensile e annuale';

  @override
  String get freeIncludedWidget => 'Widget iOS';

  @override
  String get fabTooltip => 'Inizia una lettura';

  @override
  String get shareMySession => 'Condividi la mia sessione';

  @override
  String get saveImage => 'Salva l\'immagine';

  @override
  String get imageSaved => 'Immagine salvata';

  @override
  String get staleSessionModalTitle => 'Sessione in corso';

  @override
  String get staleSessionModalBody =>
      'Hai una sessione di lettura attiva. Hai finito di leggere?';

  @override
  String get staleSessionFinishButton => 'Termina';

  @override
  String get staleSessionContinueButton => 'Continua';

  @override
  String get staleSessionNotifTitle => 'Sessione di lettura in corso';

  @override
  String get staleSessionNotifBody =>
      'Hai lasciato aperta una sessione di lettura. Hai finito?';

  @override
  String wrappedBannerTitle(String month) {
    return 'Il tuo Wrapped di $month è arrivato!';
  }

  @override
  String get wrappedBannerSubtitle => 'Immergiti nel tuo mese in cifre';

  @override
  String get wrappedBannerDismiss => 'Chiudi';

  @override
  String get groupLibrary => 'Libreria';

  @override
  String get groupLibrarySubtitle => 'Liste di lettura del club';

  @override
  String get groupLibraryEmpty => 'Ancora nessuna lista';

  @override
  String get groupLibraryEmptyHint =>
      'Crea una prima lista per condividere le tue letture con il club.';

  @override
  String get groupLibraryViewAll => 'Vedi tutto';

  @override
  String get groupLibraryNewList => 'Nuova lista';

  @override
  String get groupLibraryListTitle => 'Nome della lista';

  @override
  String get groupLibraryListTitlePlaceholder => 'Es. Letture estive';

  @override
  String get groupLibraryListDescription => 'Descrizione (facoltativa)';

  @override
  String get groupLibraryListDescriptionPlaceholder =>
      'A cosa serve questa lista?';

  @override
  String get groupLibraryCreateList => 'Crea la lista';

  @override
  String get groupLibraryDeleteList => 'Elimina la lista';

  @override
  String groupLibraryDeleteListConfirm(String title) {
    return 'Eliminare «$title»? I libri collegati verranno rimossi dalla lista.';
  }

  @override
  String groupLibraryBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libri',
      one: '1 libro',
      zero: 'Nessun libro',
    );
    return '$_temp0';
  }

  @override
  String get groupLibraryAddBook => 'Aggiungi un libro';

  @override
  String get groupLibraryAddBookFromLibrary => 'Dalla mia libreria';

  @override
  String get groupLibraryAddBookFromSearch => 'Cerca un libro';

  @override
  String get groupLibraryRemoveBook => 'Rimuovi dalla lista';

  @override
  String get groupLibraryListEmpty => 'Nessun libro in questa lista';

  @override
  String get groupLibraryListEmptyHint => 'Tocca «+» per aggiungere un libro.';

  @override
  String groupLibraryAddedBy(String name) {
    return 'Aggiunto da $name';
  }

  @override
  String groupLibraryCreatedBy(String name) {
    return 'Creata da $name';
  }

  @override
  String get reportSheetTitle => 'Segnala';

  @override
  String get reportSheetSubtitle =>
      'Dicci cosa non va. Le segnalazioni sono riservate e vengono esaminate dal nostro team.';

  @override
  String get reportDetailsLabel => 'Dettagli aggiuntivi (facoltativo)';

  @override
  String get reportDetailsHint =>
      'Aggiungi contesto per aiutarci a moderare più in fretta…';

  @override
  String get reportSubmitButton => 'Invia la segnalazione';

  @override
  String get reportSubmittedMessage =>
      'Segnalazione inviata. Grazie per proteggere la community.';

  @override
  String get reportAlreadySubmittedMessage =>
      'Hai già segnalato questo contenuto.';

  @override
  String get reportNotAuthenticatedMessage =>
      'Devi essere connesso per segnalare.';

  @override
  String get reportErrorMessage =>
      'Impossibile inviare la segnalazione. Riprova.';

  @override
  String get reportReasonSpam => 'Spam o contenuto ingannevole';

  @override
  String get reportReasonHarassment => 'Molestie o bullismo';

  @override
  String get reportReasonHateSpeech => 'Discorsi d\'odio';

  @override
  String get reportReasonSexualContent => 'Contenuti sessuali o espliciti';

  @override
  String get reportReasonViolence => 'Violenza o comportamento pericoloso';

  @override
  String get reportReasonSelfHarm => 'Autolesionismo o suicidio';

  @override
  String get reportReasonMisinformation => 'Disinformazione';

  @override
  String get reportReasonImpersonation => 'Furto di identità';

  @override
  String get reportReasonIllegal => 'Attività illegale';

  @override
  String get reportReasonOther => 'Altro motivo';

  @override
  String get reportUserAction => 'Segnala questo utente';

  @override
  String get reportCommentAction => 'Segnala il commento';

  @override
  String get reportActivityAction => 'Segnala questo post';

  @override
  String get blockUserAction => 'Blocca l\'utente';

  @override
  String get unblockUserAction => 'Sblocca';

  @override
  String blockUserConfirmTitle(String name) {
    return 'Bloccare $name?';
  }

  @override
  String get blockUserConfirmMessage =>
      'Questa persona non potrà più trovarti né interagire con te, e tu non vedrai più i suoi contenuti. Se eravate amici, l\'amicizia verrà rimossa.';

  @override
  String get blockUserConfirmCta => 'Blocca';

  @override
  String get userBlockedMessage => 'Utente bloccato.';

  @override
  String get userUnblockedMessage => 'Utente sbloccato.';

  @override
  String get blockUserErrorMessage =>
      'Impossibile bloccare questo utente. Riprova.';

  @override
  String get blockedUsersTitle => 'Utenti bloccati';

  @override
  String get blockedUsersEmpty => 'Non hai bloccato nessuno.';

  @override
  String get manualSearchTitle => 'Cerca un libro';

  @override
  String get manualSearchHint => 'Titolo, autore o ISBN';

  @override
  String get manualSearchClear => 'Cancella';

  @override
  String get manualSearchRetry => 'Riprova';

  @override
  String get manualSearchEmptyTitle => 'Trova il tuo libro con poche lettere';

  @override
  String get manualSearchEmptyHint =>
      'Scrivi un titolo, un autore o un ISBN. I suggerimenti compaiono mentre digiti.';

  @override
  String get manualSearchTipTitle => 'Es. «Harry Potter pietra filosofale»';

  @override
  String get manualSearchTipAuthor => 'Es. «Harari Sapiens»';

  @override
  String get manualSearchTipIsbn =>
      'Puoi anche incollare un ISBN (10 o 13 cifre)';

  @override
  String get manualSearchTrendingTitle => 'Tendenze del momento';

  @override
  String get manualSearchNoResults => 'Nessun libro trovato';

  @override
  String get manualSearchNoResultsHint =>
      'Prova un\'altra ortografia, aggiungi il nome dell\'autore o togli qualche parola.';

  @override
  String get totalPagesUnknownLabel => 'Numero totale di pagine';

  @override
  String get totalPagesUnknownHint =>
      'Non lo abbiamo per questo libro: inseriscilo per seguire i tuoi progressi.';

  @override
  String get totalPagesPlaceholder => 'es. 320';

  @override
  String get totalPagesSaveBtn => 'Salva';

  @override
  String get totalPagesSaved => 'Numero di pagine salvato ✓';

  @override
  String get totalPagesSaveError => 'Impossibile salvare. Riprova.';

  @override
  String get totalPagesInvalid => 'Inserisci un numero valido (> 0).';

  @override
  String get statsPageTitle => 'Statistiche';

  @override
  String get statsPageHeading => 'Statistiche di lettura';

  @override
  String get statsPageComingSoon => 'Funzionalità in arrivo';

  @override
  String get allBadgesPageTitle => 'I miei badge';

  @override
  String get badgesFilterAll => 'Tutti';

  @override
  String get badgeUnlockWhy => 'Perché l\'hai ottenuto';

  @override
  String get peopleYouMayKnowPageTitle => 'Da scoprire';

  @override
  String get addBookPageTitle => 'Aggiungi un libro';

  @override
  String get addBookSearchHeading => 'Ricerca su Google Libri';

  @override
  String get addBookSearchHint => 'Titolo, autore o ISBN';

  @override
  String get addBookSaveBtn => 'Salva';

  @override
  String get startReadingPageTitle => 'Inizia una lettura';

  @override
  String get startReadingSelectedBook => 'Libro selezionato';

  @override
  String get feedSectionListsForYou => 'Liste per te';

  @override
  String get feedSectionTrending => 'Tendenze';

  @override
  String get feedSectionPublicClubs => 'Club pubblici da scoprire';

  @override
  String get feedGuestCtaTitle => 'Unisciti a LexDay';

  @override
  String get feedGuestCtaSubtitle =>
      'Segui le tue letture, i tuoi amici, i tuoi obiettivi.';

  @override
  String get legalNoticeTitle => 'Note legali';

  @override
  String get onboardingHabitQuestion => 'Come leggi\npiù spesso?';

  @override
  String get onboardingHabitEreaderLabel => 'E-reader';

  @override
  String get onboardingHabitEreaderSubtitle => 'Kindle, Kobo...';

  @override
  String get onboardingHabitPaperLabel => 'Carta';

  @override
  String get onboardingHabitPaperSubtitle => 'Libri fisici';

  @override
  String get onboardingHabitMixLabel => 'Un mix';

  @override
  String get onboardingHabitMixSubtitle => 'Entrambi!';

  @override
  String get autoFreezeUsedTitle => 'Il tuo flow è stato protetto!';

  @override
  String autoFreezeUsedBody(int days) {
    return 'Un freeze automatico ha salvato la tua serie di $days giorni. Leggi qualche pagina oggi per farla continuare.';
  }

  @override
  String get autoFreezeUsedCta => 'Continua la mia serie';

  @override
  String get feedGoalsCardTitle => 'I miei obiettivi';

  @override
  String get feedGoalsCta => 'Fissa un obiettivo di lettura';

  @override
  String get rateBookSheetTitle => 'Valuta questo libro';

  @override
  String rateBookSheetTitleWithBook(String title) {
    return 'Hai finito «$title»!';
  }

  @override
  String get rateBookSheetSubtitle => 'Cosa ne hai pensato?';

  @override
  String get bookRatingSaved => 'Valutazione salvata!';

  @override
  String get bookRatingError => 'Impossibile salvare la valutazione';

  @override
  String get yourRating => 'La mia valutazione';

  @override
  String get rateThisBook => 'Valuta questo libro';

  @override
  String get rateBookRefine => 'Affina la tua opinione';

  @override
  String get criteriaWriting => 'Scrittura';

  @override
  String get criteriaStory => 'Storia';

  @override
  String get criteriaPace => 'Ritmo';

  @override
  String get criteriaDifficulty => 'Difficoltà';

  @override
  String get criteriaLevelWeak => 'Così così';

  @override
  String get criteriaLevelGood => 'Bene';

  @override
  String get criteriaLevelExcellent => 'Eccellente';

  @override
  String get paceSlow => 'Lento';

  @override
  String get paceBalanced => 'Equilibrato';

  @override
  String get paceFast => 'Incalzante';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyMedium => 'Medio';

  @override
  String get difficultyHard => 'Impegnativo';

  @override
  String get emotionTagsLabel => 'Questo libro era…';

  @override
  String get emotionMoving => 'Commovente';

  @override
  String get emotionFunny => 'Divertente';

  @override
  String get emotionInstructive => 'Istruttivo';

  @override
  String get emotionComforting => 'Confortante';

  @override
  String get emotionDisturbing => 'Inquietante';

  @override
  String get emotionGripping => 'Avvincente';

  @override
  String get emotionInspiring => 'Ispirante';

  @override
  String get emotionDark => 'Cupo';

  @override
  String get emotionPoetic => 'Poetico';

  @override
  String get emotionMindBlowing => 'Sconvolgente';

  @override
  String get reviewHint => 'La tua opinione in poche parole…';

  @override
  String get wouldRecommendLabel => 'Lo consiglio';

  @override
  String get wouldRereadLabel => 'Lo rileggerei';

  @override
  String get shareWithFriends => 'Condividi con i miei amici';

  @override
  String get feedRatedBook => 'ha valutato un libro';

  @override
  String get feedRecommendedBadge => 'Consigliato';

  @override
  String get filterAbandoned => 'Abbandonati';

  @override
  String get abandonedBooks => 'Libri abbandonati';

  @override
  String get noAbandonedBooks => 'Nessun libro abbandonato';

  @override
  String get abandonBookAction => 'Abbandona questo libro';

  @override
  String get abandonBookConfirmTitle => 'Abbandonare questo libro?';

  @override
  String get abandonBookConfirmBody =>
      'Potrai riprenderlo più tardi dalla tua libreria.';

  @override
  String get abandonBookConfirmYes => 'Sì, smetto';

  @override
  String get abandonSheetTitle => 'Stai abbandonando questo libro';

  @override
  String get abandonSheetSubtitle => 'Una valutazione comunque? È facoltativa.';

  @override
  String get watchCatchupTitle => 'Lettura dal tuo Watch';

  @override
  String watchCatchupBody(int minutes) {
    return '$minutes min registrati dal tuo Apple Watch. Completa le pagine per aggiornare i tuoi progressi.';
  }

  @override
  String get watchCatchupStartPage => 'Pagina iniziale';

  @override
  String get watchCatchupEndPage => 'Pagina finale';

  @override
  String get watchCatchupScan => 'Scansiona la pagina';

  @override
  String get watchCatchupSave => 'Salva';

  @override
  String get watchCatchupSkip => 'Ignora';

  @override
  String get watchCatchupEnterPages =>
      'Indica la pagina iniziale e quella finale.';

  @override
  String get watchCatchupOcrFailed =>
      'Numero di pagina non rilevato, riprova o inseriscilo a mano.';

  @override
  String get watchCatchupError => 'Impossibile salvare. Riprova.';

  @override
  String get addPastSessionButton => 'Aggiungi una lettura passata';

  @override
  String get addPastSessionTitle => 'Lettura passata';

  @override
  String get addPastSessionDuration => 'Per quanto tempo hai letto?';

  @override
  String get addPastSessionCustomDuration => 'Durata (minuti)';

  @override
  String get addPastSessionToday => 'Oggi';

  @override
  String get addPastSessionSave => 'Salva la lettura';

  @override
  String get addPastSessionSaved => 'Lettura salvata!';

  @override
  String get addPastSessionEnterDuration =>
      'Indica la durata della tua lettura.';

  @override
  String get addPastSessionBackdatedInfo =>
      'Questa lettura conterà nelle tue statistiche ma non per il tuo flow.';

  @override
  String get addPastSessionTooShortWarning =>
      'Meno di 2 min o nessuna pagina: questa lettura non conterà per il tuo flow.';

  @override
  String get addPastSessionActiveSessionError =>
      'Termina prima la tua sessione in corso su questo libro.';

  @override
  String scanIsbnDetected(String code) {
    return 'ISBN rilevato: $code';
  }

  @override
  String get scanNoBookForIsbn =>
      'Nessun libro trovato per questo ISBN. Prova la scansione della copertina.';

  @override
  String scanSearchError(String error) {
    return 'Errore di ricerca: $error';
  }

  @override
  String get scanNoTextDetected => 'Nessun testo rilevato sulla copertina.';

  @override
  String get scanNoBookFound =>
      'Nessun libro trovato. Prova la ricerca manuale.';

  @override
  String get scanIsbnTitle => 'Scansiona ISBN';

  @override
  String get scanCoverTitle => 'Scansiona copertina';

  @override
  String get manualSearchTooltip => 'Ricerca manuale';

  @override
  String get coverLabel => 'Copertina';

  @override
  String get scanPaused => 'Scanner in pausa';

  @override
  String get scanPointCamera => 'Punta la fotocamera sul codice a barre ISBN';

  @override
  String get scanBarcodeHint => '(sul retro del libro, inizia con 978 o 979)';

  @override
  String get scanNoBarcodeHint =>
      'Niente codice a barre? Usa la scheda \"Copertina\"';

  @override
  String get scanAnalyzingCover => 'Analisi della copertina...';

  @override
  String get scanScannedCover => 'Copertina scansionata:';

  @override
  String get scanDetectedText => 'Testo rilevato';

  @override
  String get scanPhotographCover => 'Fotografa la copertina';

  @override
  String get scanCoverExplain => 'Rileviamo il titolo e troviamo il libro';

  @override
  String get scanStepDetection => 'Rilevamento';

  @override
  String get scanStepSearch => 'Ricerca';

  @override
  String get scanIsbnAutoDetect =>
      'Se l\'ISBN è visibile, verrà rilevato automaticamente';

  @override
  String get scanResults => 'Risultati:';

  @override
  String bookAddedShort(String title) {
    return '$title aggiunto';
  }

  @override
  String get emptyLibraryUseSearch =>
      'Usa la scheda Cerca per trovare e aggiungere libri.';

  @override
  String get searchBookByTitleAuthorHint =>
      'Cerca un libro per titolo o autore';

  @override
  String get chooseCoverTitle => 'Scegli una copertina';

  @override
  String get noCoversAvailable => 'Nessuna copertina disponibile';

  @override
  String get coversComingSoon => 'La libreria verrà presto arricchita.';

  @override
  String get bookHiddenFromOthers => 'Libro nascosto agli altri utenti';

  @override
  String get bookVisibleToOthers => 'Libro visibile agli altri utenti';

  @override
  String get errorUpdating => 'Errore durante l\'aggiornamento';

  @override
  String get markBookFinishedQuestion => 'Segnare questo libro come finito?';

  @override
  String get bookMarkedFinished => 'Libro segnato come finito!';

  @override
  String get bookHiddenTooltip => 'Libro nascosto agli altri';

  @override
  String get hideBookTooltip => 'Nascondi questo libro';

  @override
  String get kindleBook => 'Libro Kindle';

  @override
  String get scannedBook => 'Libro scansionato';

  @override
  String get addGenre => 'Aggiungi un genere';

  @override
  String sessionStartedAtPage(int page) {
    return 'Iniziata a pagina $page';
  }

  @override
  String sinceDuration(String duration) {
    return 'Da $duration';
  }

  @override
  String get endThisReading => 'Termina questa lettura';

  @override
  String get progressPhotoHint =>
      'Segui i tuoi progressi scattando una foto o inserendo il numero di pagina.';

  @override
  String get markAsFinished => 'Segna come finito';

  @override
  String currentlyAtPage(String page) {
    return 'Attualmente a pagina $page';
  }

  @override
  String remainingAiSummaries(int count, int max) {
    return '$count/$max riassunti rimasti';
  }

  @override
  String get noAnnotationsForBook =>
      'Nessuna annotazione per questo libro.\nAnnota durante le tue sessioni!';

  @override
  String aiSheetExplain(int count) {
    return 'L’IA analizza le tue $count annotazioni per creare una scheda di lettura personalizzata: temi chiave, citazioni significative, progressi e sintesi.';
  }

  @override
  String get generateMySheet => 'Genera la mia scheda';

  @override
  String get regenerate => 'Rigenera';

  @override
  String get sheetTakeaways => 'Idee da ricordare';

  @override
  String get sheetOpenQuestions => 'Domande aperte';

  @override
  String get sheetSentToNotion => 'Scheda inviata a Notion!';

  @override
  String get aiSummaryLabel => 'Riassunto IA';

  @override
  String get summarizing => 'Riassunto in corso...';

  @override
  String get summarizeAction => 'Riassumi';

  @override
  String usedMonthlySummaries(int count) {
    return 'Hai usato i tuoi $count riassunti del mese';
  }

  @override
  String get premiumSummariesUpsell =>
      'Passa a Premium per riassumere tutti i tuoi passaggi senza limiti';

  @override
  String get retryNextMonth => 'Riprova il mese prossimo';

  @override
  String addedToListNamed(String title) {
    return 'Aggiunto a \"$title\"';
  }

  @override
  String get barcodeLabel => 'Codice a barre';

  @override
  String get scanStepPhoto => 'Foto';

  @override
  String get chooseGenre => 'Scegli il genere';

  @override
  String get profileCurrentSection => 'In questo momento';

  @override
  String profileCurrentSince(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'da $count giorni',
      one: 'da 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String profilePageProgress(int current, int total) {
    return 'p. $current / $total';
  }

  @override
  String get profileFavoritesSection => 'I suoi preferiti';

  @override
  String get profileCommonSection => 'Li avete letti entrambi';

  @override
  String get profileCommonSubtitle =>
      'I libri presenti in entrambe le vostre librerie';

  @override
  String get profileYouLabel => 'Tu';

  @override
  String get profileLibrarySection => 'La sua libreria';

  @override
  String get profileToReadChip => 'Da leggere';

  @override
  String get profileSeeFullLibrary => 'Vedi tutta la sua libreria';

  @override
  String memberSinceDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membro da $count giorni',
      one: 'Membro da 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String memberSinceWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membro da $count settimane',
      one: 'Membro da 1 settimana',
    );
    return '$_temp0';
  }

  @override
  String memberSinceMonths(int count) {
    return 'Membro da $count mesi';
  }

  @override
  String memberSinceYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membro da $count anni',
      one: 'Membro da 1 anno',
    );
    return '$_temp0';
  }

  @override
  String get profileTheirRating => 'La sua valutazione';

  @override
  String sessionPageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get chooseNameTitle => 'Come vuoi apparire?';

  @override
  String get chooseNameSubtitle =>
      'È il nome che vedranno i tuoi amici e gli altri lettori su LexDay.';

  @override
  String get nameRejected =>
      'Questo nome non può essere accettato. Provane un altro.';

  @override
  String get feedbackTooltip => 'Lascia un feedback';

  @override
  String get feedbackSheetTitle => 'Lascia un feedback';

  @override
  String get feedbackSheetSubtitle =>
      'Un bug, un\'idea, qualcosa che ti disturba? Dicci tutto: ogni feedback ci aiuta a migliorare LexDay.';

  @override
  String get feedbackMessageLabel => 'Il tuo messaggio';

  @override
  String get feedbackMessageHint => 'Scrivi qui il tuo feedback…';

  @override
  String get feedbackSubmitButton => 'Invia';

  @override
  String get feedbackSentMessage => 'Grazie per il tuo feedback!';

  @override
  String get feedbackErrorMessage =>
      'Impossibile inviare il tuo feedback. Riprova.';

  @override
  String get fabLogPastRead => 'Ho letto';

  @override
  String get highlightTitle => 'Evidenzia il passaggio';

  @override
  String get highlightAnalyzing => 'Lettura della foto…';

  @override
  String get highlightHint => 'Fai scorrere il dito sul passaggio';

  @override
  String get highlightNoText =>
      'Nessun testo rilevato. Prova una foto più nitida o lascia che l\'IA rilegga la pagina.';

  @override
  String get highlightSelectAll => 'Seleziona tutto';

  @override
  String get highlightClear => 'Cancella';

  @override
  String get highlightUse => 'Usa';

  @override
  String get highlightOneWord => '1 parola evidenziata';

  @override
  String highlightWordCount(int count) {
    return '$count parole evidenziate';
  }

  @override
  String get highlightEnhanceAi => 'Correggi con l\'IA';

  @override
  String get highlightExtractAi => 'Leggi con l\'IA';

  @override
  String get highlightEnhancing => 'Rilettura…';

  @override
  String get highlightAiDone => 'Passaggio riletto dall\'IA';

  @override
  String get highlightAiLabel => 'Testo riletto dall\'IA';

  @override
  String get highlightModeMove => 'Zoom / sposta';

  @override
  String get highlightModeSelect => 'Evidenzia';

  @override
  String get highlightImageError => 'Impossibile aprire questa foto.';

  @override
  String get highlightRetakePhoto => 'Rifai la foto';

  @override
  String get takePhotoAction => 'Scatta una foto';

  @override
  String get editHighlight => 'Modifica l\'evidenziazione';

  @override
  String pageDetectedSuggestion(int page) {
    return 'Pagina $page rilevata';
  }

  @override
  String get capturePassageFab => 'Conserva un passaggio';

  @override
  String get capturePassageTitle => 'Conserva questo passaggio';

  @override
  String get capturePassageSave => 'Salva';

  @override
  String get capturePassageSaved => 'Passaggio conservato';

  @override
  String get capturePassageNoBook => 'Scegli un libro';

  @override
  String get capturePassageNeedBook => 'Scegli un libro per questo passaggio.';

  @override
  String get capturePassagePageLabel => 'Pagina';

  @override
  String get capturePassageChooseBook => 'Quale libro?';

  @override
  String get capturePassageScanCover =>
      'Scansiona la copertina di un nuovo libro';

  @override
  String get capturePassageCameraError => 'Impossibile aprire la fotocamera.';

  @override
  String get myPassages => 'I miei passaggi';

  @override
  String get myPassagesSearchHint => 'Cerca nei miei passaggi…';

  @override
  String get myPassagesNoResult =>
      'Nessun passaggio corrisponde a questa ricerca.';

  @override
  String get myPassagesEmptyTitle => 'Ancora niente di conservato';

  @override
  String get myPassagesEmptyBody =>
      'Fotografa una pagina, evidenzia il passaggio con il dito: ti aspetterà qui.';

  @override
  String myPassagesPage(int page) {
    return 'p. $page';
  }

  @override
  String get myPassagesCopy => 'Copia il testo';

  @override
  String get myPassagesCopied => 'Passaggio copiato';

  @override
  String get myPassagesDeleteTitle => 'Eliminare questo passaggio?';

  @override
  String get myPassagesDeleteBody =>
      'Il testo e la foto verranno eliminati definitivamente.';

  @override
  String get myPassagesDeleteConfirm => 'Elimina';

  @override
  String get myPassagesSourceKindle => 'Kindle';

  @override
  String get myPassagesNoteLabel => 'La mia nota';

  @override
  String get myPassagesUnknownBook => 'Libro sconosciuto';

  @override
  String myPassagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passaggi',
      one: 'passaggio',
    );
    return '$count $_temp0';
  }

  @override
  String get startPageOptionalLabel => 'PAGINA DI PARTENZA · FACOLTATIVA';

  @override
  String willResumeAtPage(int page) {
    return 'Riprenderai da pagina $page';
  }

  @override
  String get willStartAtBeginning => 'Inizierai dall\'inizio';

  @override
  String abandonSessionElapsed(String duration) {
    return 'Stai leggendo da $duration.';
  }

  @override
  String get abandonDeletesTime =>
      'Abbandonando, questo tempo di lettura verrà eliminato definitivamente.';

  @override
  String get abandonKeepReading => 'Continua a leggere';

  @override
  String get abandonEndInstead => 'Termina la sessione';

  @override
  String get abandonDiscard => 'Elimina comunque';

  @override
  String get focusModeSettingsEntry => 'Modalità senza distrazioni';

  @override
  String get focusModeTitle => 'Modalità senza distrazioni';

  @override
  String get focusModeIntroTitle => 'Silenzia le notifiche mentre leggi';

  @override
  String get focusModeIntroBody =>
      'Con due automazioni nell\'app Comandi Rapidi di Apple, il tuo iPhone passa a «Non disturbare» appena apri LexDay e torna normale quando esci. Impostazione unica, in 2 minuti.';

  @override
  String get focusModeAutomation1Title => 'All\'apertura di LexDay';

  @override
  String get focusModeAutomation1Subtitle =>
      'Attiva automaticamente Non disturbare';

  @override
  String get focusModeAutomation2Title => 'Alla chiusura di LexDay';

  @override
  String get focusModeAutomation2Subtitle => 'Disattiva Non disturbare';

  @override
  String get focusModeStepOpenShortcuts =>
      'Apri l\'app Comandi Rapidi (preinstallata sul tuo iPhone)';

  @override
  String get focusModeStepAutomationTab =>
      'Scheda «Automazione», poi «Nuova automazione»';

  @override
  String get focusModeStepChooseApp => 'Scegli «App», poi seleziona LexDay';

  @override
  String get focusModeStepIsOpened =>
      'Seleziona «È aperta» e «Esegui immediatamente»';

  @override
  String get focusModeStepIsClosed =>
      'Seleziona «È chiusa» e «Esegui immediatamente»';

  @override
  String get focusModeStepActionOn =>
      'Aggiungi l\'azione «Imposta Full» → Non disturbare → Attiva';

  @override
  String get focusModeStepActionOff =>
      'Aggiungi l\'azione «Imposta Full» → Non disturbare → Disattiva';

  @override
  String get focusModeOpenShortcuts => 'Apri Comandi Rapidi';

  @override
  String get focusModeNote =>
      'Impostazione 100% iOS: LexDay non accede a nulla e puoi eliminare l\'automazione in qualsiasi momento da Comandi Rapidi.';

  @override
  String get focusModeShortcutsUnavailable =>
      'Impossibile aprire Comandi Rapidi. Reinstallala dall\'App Store.';

  @override
  String get focusSuggestionTitle => 'Leggere senza essere disturbato?';

  @override
  String get focusSuggestionBody =>
      'Il tuo iPhone può passare automaticamente a «Non disturbare» a ogni sessione. Impostazione unica, in 2 minuti.';

  @override
  String get focusSuggestionCta => 'Scopri come';

  @override
  String get onboardingFirstSessionReady => 'Pronto a leggere?';

  @override
  String get onboardingFirstSessionHint =>
      'Bastano 5 minuti per iniziare. Potrai fermarti quando vuoi.';

  @override
  String get onboardingFirstSessionCta => 'Leggi 5 minuti adesso';

  @override
  String get onboardingFirstSessionLater => 'Non ora';

  @override
  String get onboardingNoBookTitle => 'È tutto pronto!';

  @override
  String get onboardingNoBookBody =>
      'Aggiungi un libro quando vuoi per iniziare la tua prima sessione di lettura.';

  @override
  String get onboardingNoBookCta => 'Si parte';

  @override
  String get onboardingReminderTitle => 'Ti ricordiamo domani?';

  @override
  String onboardingReminderBody(String title) {
    return 'Un solo promemoria per riprendere «$title», e nient’altro finché non hai letto.';
  }

  @override
  String get onboardingReminderYes => 'Sì, ricordamelo';

  @override
  String get onboardingReminderNo => 'No grazie';

  @override
  String get onboardingReminderPick => 'Oppure scegli quando leggi:';

  @override
  String get onboardingReminderTonight => 'Stasera · 21:00';

  @override
  String get onboardingReminderTomorrowMorning => 'Domani mattina · 8:00';

  @override
  String get onboardingReminderTomorrowEvening => 'Domani sera · 21:00';

  @override
  String get onboardingReminderNone => 'Senza promemoria';

  @override
  String get onboardingBookInHandQuestion =>
      'Hai il tuo libro a portata di mano?';

  @override
  String get onboardingBookInHandHint =>
      'Bastano 5 minuti per iniziare. Altrimenti te lo ricordiamo al momento giusto.';

  @override
  String get onboardingBookInHandYes => 'Sì, leggo 5 minuti';

  @override
  String onboardingBookInHandNo(String slot) {
    return 'No, ricordamelo ($slot)';
  }

  @override
  String onboardingRemindMeAt(String slot) {
    return 'Ricordamelo: $slot';
  }

  @override
  String get firstSessionRetryTitle => 'Non hai il libro a portata di mano?';

  @override
  String get firstSessionRetryBody =>
      'Nessun problema. Scegli quando leggerai e te lo ricorderemo.';

  @override
  String get firstSessionRetryNotifBody =>
      '5 minuti di lettura? Il tuo libro ti aspetta.';

  @override
  String get onboardingReminderNotifTitle => 'È ora di leggere 📖';

  @override
  String onboardingReminderNotifBody(String title) {
    return '5 minuti con «$title»? Il tuo libro ti aspetta.';
  }

  @override
  String get firstSessionGoalTitle => 'Fissa un piccolo obiettivo';

  @override
  String get firstSessionGoalBody =>
      'Scegline uno per mantenere il ritmo. Potrai cambiarlo quando vuoi.';

  @override
  String get firstSessionGoalPresetMinutes => '10 min al giorno';

  @override
  String get firstSessionGoalPresetDays => '3 giorni a settimana';

  @override
  String get firstSessionGoalPresetBook => '1 libro al mese';

  @override
  String get firstSessionGoalLater => 'Più tardi';

  @override
  String get firstSessionGoalSaved => 'Obiettivo salvato ✓';

  @override
  String get goalReminderTitle => 'Ti ricordiamo il tuo obiettivo?';

  @override
  String goalReminderBody(String goal) {
    return 'Un promemoria al giorno per rispettare «$goal», finché non hai letto. Puoi disattivarlo quando vuoi nelle impostazioni.';
  }

  @override
  String get friendChallengeTitle => 'Leggi con un amico';

  @override
  String get friendChallengeBody =>
      'Una sfida in due è più facile da portare avanti: 10 minuti al giorno per 7 giorni. Ti scriviamo noi il messaggio.';

  @override
  String get friendChallengeCta => 'Invia la sfida';

  @override
  String friendChallengeShareText(String link) {
    return '📚 Sfida: leggiamo 10 minuti al giorno per 7 giorni?\n\nUso LexDay per seguire le mie letture: unisciti a me e motiviamoci a vicenda!\n$link';
  }

  @override
  String referralSmsText(String link) {
    return 'Unisciti a me su LexDay per seguire le nostre letture insieme! Otteniamo entrambi 14 giorni di premium: $link';
  }

  @override
  String referralProgressTitle(int target) {
    return 'Prossimo traguardo: $target amici';
  }

  @override
  String get referralReward3 => '+1 mese di premium in regalo';

  @override
  String get referralReward5 => '+3 mesi di premium in regalo';

  @override
  String get referralProgressHint =>
      'Un amico conta non appena ha terminato la sua prima sessione di lettura.';

  @override
  String get referralProgressDone =>
      'Tutti i traguardi raggiunti. Grazie per far crescere LexDay 🎉';

  @override
  String get referralPageHeadline =>
      'Invita un amico, otterrete entrambi 14 giorni di premium';

  @override
  String get referralPageSubtitle =>
      'Condividi il tuo codice. Appena il tuo amico inizia a leggere, ricevete entrambi 14 giorni di premium.';

  @override
  String get referralPageYourCode => 'Il tuo codice';

  @override
  String get referralPageCopy => 'Copia';

  @override
  String get referralPageCopied => 'Codice copiato!';

  @override
  String get referralPageShareButton => 'Condividi il mio link';

  @override
  String get referralPageShareSubject => 'Unisciti a me su LexDay';

  @override
  String get referralPageInvited => 'Amici invitati';

  @override
  String get referralPageRewards => 'Ricompense';

  @override
  String get referralPageHaveCode => 'Hai un codice?';

  @override
  String get referralPagePasteTooltip => 'Incolla il codice';

  @override
  String get referralPageValidate => 'Conferma';

  @override
  String get referralPageNoClipboardCode =>
      'Nessun codice valido negli appunti';

  @override
  String get referralPageApplied =>
      'Codice applicato! Inizia a leggere per sbloccare i vostri 14 giorni di premium.';

  @override
  String get referralPageInvalidCode => 'Questo codice non esiste.';

  @override
  String get referralPageSelfReferral => 'Non puoi usare il tuo stesso codice.';

  @override
  String get referralPageAlreadyReferred =>
      'Hai già usato un codice di invito.';

  @override
  String get referralPageNotEligible =>
      'L\'invito è riservato ai nuovi account.';

  @override
  String get referralPageError => 'Si è verificato un errore. Riprova.';

  @override
  String get referralPromptBookTitle => 'E se leggeste il prossimo in due?';

  @override
  String get referralPromptBookBody =>
      'Manda un messaggio a un amico che ama leggere: otterrete entrambi 14 giorni di premium non appena inizia a leggere.';

  @override
  String referralPromptStreakTitle(int days) {
    return '$days giorni di lettura di fila 🔥';
  }

  @override
  String get referralPromptStreakBody =>
      'È più facile resistere in due. Invita un amico: otterrete entrambi 14 giorni di premium non appena inizia a leggere.';

  @override
  String referralBookShareText(String title, String link) {
    return '📚 Ho appena finito «$title»! Leggiamo insieme il prossimo? Seguo le mie letture con LexDay: unisciti a me, otteniamo entrambi 14 giorni di premium quando inizi a leggere.\n$link';
  }

  @override
  String referralStreakShareText(int days, String link) {
    return '🔥 $days giorni di lettura di fila! Mi stai dietro? Tengo il ritmo con LexDay: unisciti a me, otteniamo entrambi 14 giorni di premium quando inizi a leggere.\n$link';
  }

  @override
  String get referralPromptChallengeTitle => 'Sfida riuscita 🎉';

  @override
  String get referralPromptChallengeBody =>
      'Pronto per la prossima? Invita un amico a seguirti: otterrete entrambi 14 giorni di premium non appena inizia a leggere.';

  @override
  String referralChallengeShareText(String link) {
    return '🎯 Ho appena completato la mia sfida di lettura su LexDay! Fai la prossima con me? Otteniamo entrambi 14 giorni di premium quando inizi a leggere.\n$link';
  }

  @override
  String referralShareCodeLine(String code) {
    return 'Il mio codice invito: $code';
  }

  @override
  String get referralPromptCta => 'Invita un amico';

  @override
  String referralPromptShareText(String link) {
    return '📚 Seguo le mie letture con LexDay. Unisciti a me: otteniamo entrambi 14 giorni di premium quando inizi a leggere!\n$link';
  }

  @override
  String get referralInviteTooltip => 'Invita un amico';

  @override
  String get ffTitleAdvancedReactions => 'Reazioni avanzate';

  @override
  String get ffTitleFlowManualFreeze => 'Freeze manuale';

  @override
  String get ffTitleAdvancedStats => 'Statistiche avanzate';

  @override
  String get ffTitleCustomThemes => 'Temi personalizzati';

  @override
  String get ffTitlePremiumBadges => 'Badge Premium';

  @override
  String get ffTitleFlowHistory => 'Cronologia del flow';

  @override
  String get ffTitleKindleAutoSync => 'Sincronizzazione Kindle automatica';

  @override
  String get ffTitleCustomLists => 'Liste di lettura';

  @override
  String get ffTitleAiChat => 'Muse - Consulente di lettura';

  @override
  String get ffTitleAiSummary => 'Riassunti IA';

  @override
  String get ffTitleReadingSheet => 'Scheda di lettura IA';

  @override
  String get ffDescAdvancedReactions =>
      'Reagisci alle attività dei tuoi amici con emoji esclusive';

  @override
  String get ffDescFlowManualFreeze =>
      'Proteggi manualmente il tuo flow quando non puoi leggere';

  @override
  String get ffDescAdvancedStats =>
      'Accedi a statistiche dettagliate sulla tua lettura';

  @override
  String get ffDescCustomThemes => 'Personalizza l\'aspetto della tua app';

  @override
  String get ffDescPremiumBadges =>
      'Sblocca oltre 65 badge esclusivi, animati e segreti';

  @override
  String get ffDescFlowHistory =>
      'Scorri tutta la tua cronologia di lettura mese per mese';

  @override
  String get ffDescKindleAutoSync =>
      'Sincronizza automaticamente la tua libreria Kindle a ogni apertura';

  @override
  String get ffDescCustomLists => 'Crea le tue liste di lettura personalizzate';

  @override
  String get ffDescAiChat =>
      'Chatta con Muse per ricevere consigli di lettura personalizzati';

  @override
  String get ffDescAiSummary =>
      'Riassumi i tuoi passaggi annotati con un tocco grazie all\'IA';

  @override
  String get ffDescReadingSheet =>
      'Una scheda per ogni libro finito, da 3 domande o dai tuoi passaggi';

  @override
  String get ffFreeBasic => 'Di base';

  @override
  String get ffFreeLocked => 'Bloccati';

  @override
  String get ffFreeAiChat => '3 msg/mese';

  @override
  String get ffFreeAiSummary => '3/mese';

  @override
  String get ffFreeCustomLists => 'max 5';

  @override
  String get ffFreeCustomThemes => 'Chiaro / Scuro';

  @override
  String get ffFreeManual => 'Manuale';

  @override
  String get ffFreeSimpleCounter => 'Contatore semplice';

  @override
  String get ffFreeLikes => 'Like';

  @override
  String get ffFreeUnavailable => 'Non disponibile';

  @override
  String get ffPremAdvancedStats => 'Anelli, heatmap, grafici';

  @override
  String get ffPremPremiumBadges => 'Animati, segreti, per genere';

  @override
  String get ffPremUnlimited => 'Illimitato';

  @override
  String get ffPremUnlimitedPlural => 'Illimitati';

  @override
  String get ffPremCustomThemes => 'Temi aggiuntivi';

  @override
  String get ffPremAutomatic => 'Automatico';

  @override
  String get ffPremFreezeHistory => 'Freeze + cronologia';

  @override
  String get ffPremAdvancedReactions => 'Emoji personalizzate';

  @override
  String get ffPremReadingSheet => 'Illimitata';

  @override
  String get ffTitleShelfScan => 'Scansione dello scaffale';

  @override
  String get ffDescShelfScan =>
      'Fotografa i tuoi scaffali per riempire la tua libreria';

  @override
  String get ffFreeShelfScan => '2/mese';

  @override
  String get ffPremShelfScan => '60/mese';

  @override
  String get kindlePremiumOffer =>
      'Il tuo Kindle è collegato. Con Premium si sincronizza da solo a ogni apertura dell\'app.';

  @override
  String get shelfScanLastFree =>
      'Era la tua ultima scansione gratuita del mese. Con Premium puoi scansionare fino a 60 scaffali al mese.';

  @override
  String priceSlashYear(String price) {
    return '$price/anno';
  }

  @override
  String priceSlashMonth(String price) {
    return '$price/mese';
  }

  @override
  String get listSuggestionSummer => 'Da leggere quest\'estate';

  @override
  String get listSuggestionFavorites => 'Preferiti';

  @override
  String get listSuggestionClassics => 'I miei classici';

  @override
  String get listSuggestionGifts => 'Idee regalo';

  @override
  String get customizeList => 'Personalizza';

  @override
  String get createListAddBooks => 'Crea e aggiungi libri';

  @override
  String addSelectionCount(int count) {
    return 'Aggiungi ($count)';
  }

  @override
  String get firstSessionBannerTitle => 'Inizia la tua prima sessione';

  @override
  String firstSessionBannerSubtitle(String title) {
    return 'Apri «$title»: bastano 5 minuti, ti fermi quando vuoi.';
  }

  @override
  String get firstSessionBannerCta => 'Leggi adesso';

  @override
  String get shelfScanCta => 'Scansiona il mio scaffale';

  @override
  String get shelfScanTitle => 'Scansiona il mio scaffale';

  @override
  String get shelfScanIntroTitle => 'Crea la tua libreria con una foto';

  @override
  String get shelfScanIntroBody =>
      'Fotografa uno scaffale: riconosciamo i libri, tu confermi e finiscono nella tua libreria in «Letti».';

  @override
  String get shelfScanTip1 => 'Uno scaffale alla volta';

  @override
  String get shelfScanTip2 => 'Ben frontale e con buona luce';

  @override
  String get shelfScanTip3 => 'I dorsi devono essere leggibili';

  @override
  String get shelfScanTakePhoto => 'Scatta una foto';

  @override
  String get shelfScanFromGallery => 'Scegli dalla galleria';

  @override
  String get shelfScanAnalyzing => 'Lettura dei dorsi…';

  @override
  String shelfScanResolving(int done, int total) {
    return 'Ricerca dei libri ($done/$total)';
  }

  @override
  String get shelfScanNothingFound =>
      'Nessun libro riconosciuto in questa foto. Avvicinati, evita i riflessi e riprova.';

  @override
  String shelfScanFoundSummary(int found, int selected) {
    return '$found libri individuati · $selected selezionati';
  }

  @override
  String get shelfScanReviewHint => 'Tocca una copertina per rimuoverla.';

  @override
  String get shelfScanAlreadyInLibrary => 'Già nella tua libreria';

  @override
  String get shelfScanNotFound => 'Non trovato — cercalo';

  @override
  String get shelfScanUncertain => 'Lettura incerta';

  @override
  String get shelfScanWrongBook => 'Non è il libro giusto?';

  @override
  String shelfScanAddCount(int count) {
    return 'Aggiungi $count libri';
  }

  @override
  String shelfScanAdding(int done, int total) {
    return 'Aggiunta in corso ($done/$total)';
  }

  @override
  String shelfScanAddedTitle(int count) {
    return '$count libri aggiunti';
  }

  @override
  String shelfScanAddedFailed(int count) {
    return '$count non è stato possibile aggiungerli.';
  }

  @override
  String get shelfScanStartTonight => 'Con quale inizi stasera?';

  @override
  String get shelfScanDone => 'Fine';

  @override
  String get shelfScanAnother => 'Scansiona un altro scaffale';

  @override
  String get shelfScanLimitReached =>
      'Hai raggiunto il limite di scansioni dello scaffale per questo mese.';

  @override
  String get shelfScanSeePremium => 'Vedi Premium';

  @override
  String get shelfScanError =>
      'La scansione non è riuscita. Riprova tra un istante.';

  @override
  String get quickCommentGreatRead => 'Bella lettura! 📚';

  @override
  String get quickCommentOnMyList => 'È nella mia lista 🔖';

  @override
  String get quickCommentDidYouLikeIt => 'Ti è piaciuto?';

  @override
  String get quickCommentBravo => 'Bravo 👏';

  @override
  String get buddyReadTitle => 'Leggiamo insieme';

  @override
  String get buddyReadInviteCta => 'Leggiamo insieme';

  @override
  String get buddyReadInvited => 'Invito inviato';

  @override
  String buddyReadInviteSent(String name) {
    return 'Invito inviato a $name';
  }

  @override
  String get buddyReadInviteError => 'Impossibile inviare l\'invito.';

  @override
  String get buddyReadActionError =>
      'Si è verificato un errore. Riprova tra un istante.';

  @override
  String buddyReadInvitedYou(String name, String title) {
    return '$name ti invita a leggere «$title» insieme';
  }

  @override
  String get buddyReadAccept => 'Accetta';

  @override
  String get buddyReadDecline => 'Rifiuta';

  @override
  String buddyReadWaiting(String name, String title) {
    return 'In attesa di $name per leggere «$title» insieme';
  }

  @override
  String get buddyReadCancelInvite => 'Annulla l\'invito';

  @override
  String get buddyReadStop => 'Interrompi la lettura condivisa';

  @override
  String get buddyReadYou => 'Tu';

  @override
  String get buddyReadNotStarted => 'Non ancora iniziato';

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
    return '$minutes min questa settimana';
  }

  @override
  String get challengeDuoTitle => 'Sfida in due';

  @override
  String challengeDuoRules(int minutes, int days) {
    return '$minutes min al giorno per $days giorni';
  }

  @override
  String challengeDuoCta(String name) {
    return 'Sfida $name';
  }

  @override
  String challengeDuoInviteSent(String name) {
    return 'Sfida inviata a $name';
  }

  @override
  String get challengeDuoInviteError => 'Impossibile inviare la sfida.';

  @override
  String get challengeDuoActionError =>
      'Si è verificato un errore. Riprova tra un istante.';

  @override
  String challengeDuoInvitedYou(String name, int minutes, int days) {
    return '$name ti sfida: $minutes min di lettura al giorno per $days giorni';
  }

  @override
  String get challengeDuoAccept => 'Accetta la sfida';

  @override
  String get challengeDuoDecline => 'Rifiuta';

  @override
  String challengeDuoWaiting(String name) {
    return 'In attesa di $name';
  }

  @override
  String get challengeDuoCancelInvite => 'Annulla la sfida';

  @override
  String get challengeDuoStop => 'Abbandona la sfida';

  @override
  String get challengeDuoYou => 'Tu';

  @override
  String challengeDuoDayOf(int current, int total) {
    return 'Giorno $current di $total';
  }

  @override
  String challengeDuoDaysProgress(int done, int total) {
    return '$done / $total giorni';
  }

  @override
  String challengeDuoTodayLeft(int minutes) {
    return 'Ancora $minutes min oggi';
  }

  @override
  String get challengeDuoTodayDone => 'Obiettivo del giorno raggiunto ✓';

  @override
  String get challengeDuoFinished => 'Sfida terminata';

  @override
  String get challengeDuoSuccess => 'Sfida riuscita 🎉';

  @override
  String get challengeDuoProfilePending =>
      'Sfida inviata · in attesa di risposta';

  @override
  String challengeDuoProfileActive(int done, int total) {
    return 'Sfida in corso · $done / $total giorni';
  }

  @override
  String get importPastReadsTitle => 'Hai già letto libri altrove?';

  @override
  String get importPastReadsBody =>
      'Importa il tuo export di Goodreads o StoryGraph: i tuoi libri entrano nella tua libreria e nelle tue statistiche, senza comparire nel feed dei tuoi amici.';

  @override
  String get importPastReadsCta => 'Importa le mie letture';

  @override
  String get importPastReadsSettingsLabel =>
      'Importa da Goodreads / StoryGraph';

  @override
  String get dataSection => 'I miei dati';

  @override
  String get bookSeriesTitle => 'Serie';

  @override
  String get bookSeriesEmptyTitle => 'Nessuna serie per ora';

  @override
  String get bookSeriesEmptyBody =>
      'Raggruppa i volumi di una saga per seguire i tuoi progressi e sapere quale leggere dopo. Apri un libro della tua libreria e scegli «Aggiungi a una serie».';

  @override
  String bookSeriesProgress(int read, int total) {
    return '$read/$total letti';
  }

  @override
  String bookSeriesVolume(String n) {
    return 'Volume $n';
  }

  @override
  String get bookSeriesNextVolume => 'Prossimo volume';

  @override
  String bookSeriesStartVolume(String n) {
    return 'Inizia il volume $n';
  }

  @override
  String bookSeriesMissingVolume(String n) {
    return 'Volume $n · non è nella tua libreria';
  }

  @override
  String bookSeriesNextMissing(String n) {
    return 'Il volume $n non è nella tua libreria';
  }

  @override
  String get bookSeriesSuggestTitle => 'Aggiungere a una serie?';

  @override
  String bookSeriesSuggestBody(String name, String n) {
    return '«$name»: sembra il volume $n.';
  }

  @override
  String bookSeriesSuggestBodyNoName(String n) {
    return 'Sembra il volume $n di una serie.';
  }

  @override
  String get bookSeriesAddCta => 'Aggiungi a una serie';

  @override
  String bookSeriesInSeries(String name, String n) {
    return '$name · Volume $n';
  }

  @override
  String get bookSeriesEdit => 'Modifica la serie';

  @override
  String get bookSeriesSheetTitle => 'Inserisci in una serie';

  @override
  String get bookSeriesNameLabel => 'Nome della serie';

  @override
  String get bookSeriesAuthorLabel => 'Autore';

  @override
  String get bookSeriesVolumeLabel => 'Numero del volume';

  @override
  String get bookSeriesTotalLabel => 'Numero di volumi (facoltativo)';

  @override
  String get bookSeriesYourSeries => 'Le tue serie';

  @override
  String get bookSeriesNew => 'Nuova serie';

  @override
  String get bookSeriesSave => 'Salva';

  @override
  String get bookSeriesRemoveBook => 'Rimuovi dalla serie';

  @override
  String get bookSeriesDelete => 'Elimina la serie';

  @override
  String get bookSeriesDeleteConfirm =>
      'I tuoi libri restano nella libreria; viene eliminato solo il raggruppamento.';

  @override
  String get bookSeriesCompleted => 'Serie completata';

  @override
  String get bookSeriesReminderTitle => 'Continui la storia?';

  @override
  String bookSeriesReminderBody(String n, String name) {
    return 'Pronto per il volume $n di $name?';
  }

  @override
  String get bookSeriesInvalidVolume => 'Numero di volume non valido';

  @override
  String get bookSeriesNameRequired => 'Dai un nome alla serie';

  @override
  String get readingCalendarTitle => 'Calendario di lettura';

  @override
  String get readingCalendarEntrySubtitle => 'Il tuo mese in copertine';

  @override
  String get readingCalendarToday => 'Oggi';

  @override
  String readingCalendarDaysRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni letti',
      one: '1 giorno letto',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarBooksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libri',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagine',
      one: '1 pagina',
    );
    return '$_temp0';
  }

  @override
  String get readingCalendarShelfTitle => 'Lo scaffale del mese';

  @override
  String get readingCalendarEmptyMonth => 'Nessuna lettura questo mese';

  @override
  String get readingCalendarLoadError => 'Impossibile caricare il calendario';

  @override
  String get soloMode => '🧘 Modalità solo';

  @override
  String get soloModeOn => 'Leggi per te: non viene pubblicato nulla';

  @override
  String get soloModeOff =>
      'Le tue letture possono comparire nel feed dei tuoi amici';

  @override
  String get soloModeInfo =>
      'Il tuo profilo resta privato, non compari nella ricerca né nei suggerimenti, e le tue letture non vengono più pubblicate nel feed. La tua serie e le tue statistiche restano invariate. I tuoi amici attuali mantengono l\'accesso alle tue statistiche.';

  @override
  String get soloModeEnabledSnack => 'Modalità solo attivata.';

  @override
  String get soloModeDisabledSnack =>
      'Modalità solo disattivata. Il tuo profilo resta privato: puoi cambiarlo nelle impostazioni.';

  @override
  String get badgeCatReadingTime => 'Tempo di lettura';

  @override
  String get badgeCatHabit => 'Abitudine di lettura';

  @override
  String get badgeCatGoals => 'Obiettivi';

  @override
  String get badgeCatSocial => 'Social';

  @override
  String get badgeCatGenres => 'Esplorazione e generi';

  @override
  String get badgeCatEngagement => 'Coinvolgimento';

  @override
  String get badgeCatAnimated => 'Badge animati';

  @override
  String get badgeCatSecret => 'Badge segreti';

  @override
  String get badgeCatStyle => 'Stile e personalità';

  @override
  String get badgeCatMonthly => 'Sfide mensili';

  @override
  String get badgeCatYearly => 'Anno e riepilogo';

  @override
  String get badgeCatAnniversary => 'Anniversario';

  @override
  String get badgeCatAnnualBooks => 'Libri dell\'anno';

  @override
  String get badgeCatOccasion => 'Occasioni speciali';

  @override
  String get badgesHelpTitle => 'Come funziona?';

  @override
  String get badgesHelpRead =>
      'Leggi libri e completa le sessioni per sbloccare i badge';

  @override
  String get badgesHelpLocked => 'I badge bloccati mostrano i tuoi progressi';

  @override
  String get badgesHelpPremium =>
      'I badge Premium sono esclusivi per gli abbonati';

  @override
  String get badgesHelpSecret => 'I badge segreti hanno condizioni nascoste';

  @override
  String badgesUnlockedCount(int count) {
    return '$count badge sbloccati';
  }

  @override
  String badgesOutOfTotal(int total) {
    return ' su $total';
  }

  @override
  String get badgesPremiumTeaserTitle => 'Sblocca badge esclusivi';

  @override
  String get badgesPremiumTeaserSubtitle => 'Badge Premium + sfide segrete';

  @override
  String get seePremium => 'Scopri Premium';

  @override
  String get badgesFilterUnlocked => 'Sbloccati';

  @override
  String get badgesEmptyUnlocked =>
      'Nessun badge sbloccato per ora.\nContinua a leggere per sbloccarne!';

  @override
  String get badgesEmptyAllUnlocked =>
      'Tutti i badge sono sbloccati.\nComplimenti!';

  @override
  String get badgesEmptyNone => 'Nessun badge disponibile.';

  @override
  String get badgeSecretHint =>
      'Condizione nascosta... Continua a leggere per scoprirla!';

  @override
  String get badgeUnlockedLabel => 'Sbloccato';

  @override
  String badgeUnlockedOn(String date) {
    return 'Il $date';
  }

  @override
  String get badgeUpgradeToUnlock => 'Passa a Premium per sbloccarlo';

  @override
  String pagesPerSessionValue(String count) {
    return '$count pagine/sessione';
  }

  @override
  String secPerPageValue(int count) {
    return '$count sec/pagina';
  }

  @override
  String minPerPageValue(String count) {
    return '$count min/pagina';
  }

  @override
  String timeAgoWeeks(int weeks) {
    return '$weeks sett. fa';
  }

  @override
  String get activityBookFinished => 'ha finito un libro';

  @override
  String get activityPreviousBookAdded => 'ha aggiunto un libro già letto';

  @override
  String get activityReadOnePage => 'ha letto 1 pagina';

  @override
  String activityReadPages(int count) {
    return 'ha letto $count pagine';
  }

  @override
  String get activitySessionFinished => 'ha concluso una sessione di lettura';

  @override
  String get shareDefaultBook => 'un libro';

  @override
  String shareByAuthor(String author) {
    return ' di $author';
  }

  @override
  String shareFinishedText(String title, String author, String url) {
    return 'Ho appena finito \"$title\"$author! 📚✨\n\n#Lettura #LexDay\n$url';
  }

  @override
  String shareReadPagesPrefix(int count) {
    return '$count pagine di ';
  }

  @override
  String shareReadText(String pages, String title, String author, String url) {
    return 'Ho appena letto $pages\"$title\"$author 📖\n\n#Lettura #LexDay\n$url';
  }

  @override
  String get friendDefaultName => 'Un amico';

  @override
  String get previousReadTitle => 'Lettura precedente';

  @override
  String get previousReadAddedToLibrary => '· aggiunta alla libreria';

  @override
  String get sessionDetailsTitle => 'Dettagli della sessione';

  @override
  String get shareAchievement => 'Condividi questo traguardo';

  @override
  String dateAtTime(String date, String time) {
    return '$date alle $time';
  }

  @override
  String get moreRewardsOne =>
      '+1 altro premio sbloccato — lo trovi nel tuo profilo';

  @override
  String moreRewardsMany(int count) {
    return '+$count altri premi sbloccati — li trovi nel tuo profilo';
  }

  @override
  String get thisBookFallback => 'questo libro';

  @override
  String museFinishedPrompt(String title, String author) {
    return 'Ho appena finito \"$title\"$author. Cosa mi consiglieresti di leggere dopo?';
  }

  @override
  String startedAtPageDuration(String page, String duration) {
    return 'Iniziata a pagina $page · $duration';
  }

  @override
  String get iFinishedTheBook => 'Ho finito il libro';

  @override
  String get congratsExclaim => 'Complimenti!';

  @override
  String consecutiveDaysOne(int days) {
    return '$days giorno consecutivo!';
  }

  @override
  String consecutiveDaysMany(int days) {
    return '$days giorni consecutivi!';
  }

  @override
  String get statsKpiStreak => 'SERIE';

  @override
  String get statsKpiFinished => 'FINITI';

  @override
  String get statsKpiReading => 'LETTURA';

  @override
  String get statsKpiPace => 'RITMO';

  @override
  String get statsUnitDay => 'g';

  @override
  String get statsUnitBook => 'libro';

  @override
  String get statsUnitBooks => 'libri';

  @override
  String get statsUnitPagesPerSession => 'p./sessione';

  @override
  String get statsAuthorsHeadlineOne => 'Un autore ti accompagna';

  @override
  String get statsAuthorsHeadlineTwo => 'Due autori ti accompagnano';

  @override
  String get statsAuthorsHeadlineThree => 'Tre autori ti accompagnano';

  @override
  String get statsEyebrowPagesPerMonth => 'PAGINE AL MESE';

  @override
  String get statsEyebrowCurrentRhythm => 'RITMO — LIBRO IN CORSO';

  @override
  String get statsEyebrowGenres => 'DISTRIBUZIONE DEI GENERI';

  @override
  String get statsEyebrowWhen => 'QUANDO LEGGI?';

  @override
  String get statsHeadlineWeeklySlots =>
      'I tuoi appuntamenti preferiti della settimana';

  @override
  String get statsEyebrowAuthors => 'I TUOI AUTORI';

  @override
  String statsBooksReadOne(int count) {
    return '$count libro letto';
  }

  @override
  String statsBooksReadMany(int count) {
    return '$count libri letti';
  }

  @override
  String get detailsTitle => 'Dettagli';

  @override
  String get goalsQtyTitle => 'Obiettivo di quantità';

  @override
  String get goalsQtySubtitle => 'Quanti libri vuoi leggere quest\'anno?';

  @override
  String get goalsRegTitle => 'Obiettivi di regolarità';

  @override
  String get goalsRegSubtitle =>
      'La costanza è la chiave. Scegli ciò che ti motiva.';

  @override
  String get goalsQualTitle => 'Obiettivi di qualità';

  @override
  String get goalsQualSubtitle => 'Dai un\'intenzione alle tue letture.';

  @override
  String get goalsPreset6 => '6 libri all\'anno';

  @override
  String get goalsPresetSoft => 'Leggero / principiante';

  @override
  String goalsBooksPerYear(int count) {
    return '$count libri/anno';
  }

  @override
  String get goalsPresetMonthly1 => '1 libro al mese';

  @override
  String get goalsPresetMonthly2 => '2 libri al mese';

  @override
  String get goalsPresetWeekly => '1 libro a settimana';

  @override
  String goalsTimeMinPerDay(int minutes) {
    return '~$minutes min/giorno';
  }

  @override
  String get goalsTimeHourPerDay => '~1 h/giorno';

  @override
  String get goalsDaysPerWeekHeader => 'Giorni di lettura a settimana';

  @override
  String goalsDaysCount(int count) {
    return '$count giorni';
  }

  @override
  String get goalsFlowHeader => 'Mantenere un flow di';

  @override
  String get goalsMinutesHeader => 'Minuti di lettura al giorno';

  @override
  String goalsMinutesCount(int count) {
    return '$count min';
  }

  @override
  String goalsSummaryDaysPerWeek(int count) {
    return 'Leggere $count giorni/settimana';
  }

  @override
  String goalsSummaryFlow(int count) {
    return 'Flow di $count giorni';
  }

  @override
  String goalsSummaryMinutes(int count) {
    return '$count min/giorno';
  }

  @override
  String get goalNonfiction => 'Libri di saggistica';

  @override
  String get goalFiction => 'Romanzi';

  @override
  String get goalFinishStarted => 'Finire i libri iniziati';

  @override
  String get goalDifferentGenres => 'Esplorare generi diversi';

  @override
  String get readingSessionTitle => 'Sessione di lettura';

  @override
  String get readingInProgressEllipsis => 'Lettura in corso...';

  @override
  String get startAReading => 'Inizia una lettura';

  @override
  String get myReadingSheet => 'La mia scheda di lettura';

  @override
  String aiAnalyzingAnnotations(int count) {
    return 'L\'IA sta analizzando le tue $count annotazioni...';
  }

  @override
  String get sheetMainThemes => 'Temi principali';

  @override
  String get sheetThoughtProgression => 'Evoluzione del pensiero';

  @override
  String get sheetPersonalSynthesis => 'Sintesi personale';

  @override
  String get deleteAnnotationQuestion => 'Eliminare questa annotazione?';

  @override
  String fasterThanAverage(int percent) {
    return '+$percent% più veloce';
  }

  @override
  String slowerThanAverage(int percent) {
    return '$percent% più lento';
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
    return 'Ho appena letto $pages pagine di \"$title\"$author in $duration! 📚\n\n#LexDay #Lettura\n$url';
  }

  @override
  String get groupCommentFallback => 'ha lasciato un commento';

  @override
  String get flowAutoProtectPremium =>
      'Il tuo flow sarà protetto automaticamente, oppure usa il freeze manuale.';

  @override
  String get flowAutoProtectFree =>
      'Il tuo flow sarà protetto automaticamente se oggi non leggi.';

  @override
  String get flowLimitReachedPremium =>
      'Limite di giorni consecutivi raggiunto. Leggi oggi per proteggere il tuo flow!';

  @override
  String get flowLimitReachedFree =>
      'Auto-freeze esauriti questo mese. Leggi oggi per proteggere il tuo flow!';

  @override
  String flowFreezeInfoPremium(int max) {
    return 'Il tuo flow è protetto automaticamente se non leggi. Max $max giorni consecutivi senza leggere.';
  }

  @override
  String flowFreezeInfoFree(int max) {
    return '2 auto-freeze/mese. Max $max giorno/i consecutivo/i senza leggere.';
  }

  @override
  String get notifChannelMonthly => 'Riepilogo mensile';

  @override
  String get notifChannelMonthlyDesc =>
      'Notifica mensile per consultare il tuo riepilogo di lettura';

  @override
  String get notifChannelChallenge => 'Inizio sfida';

  @override
  String get notifChannelChallengeDesc =>
      'Notifica quando inizia una sfida del club';

  @override
  String get notifChannelStale => 'Sessione in corso';

  @override
  String get notifChannelStaleDesc =>
      'Promemoria quando una sessione di lettura resta aperta in background';

  @override
  String get notifChannelReading => 'Promemoria di lettura';

  @override
  String get notifChannelReadingDesc => 'Promemoria giornalieri per leggere';

  @override
  String monthlyReadyTitle(String month) {
    return 'Il tuo riepilogo di $month è pronto!';
  }

  @override
  String get monthlyReadyBody =>
      'Scopri le tue statistiche di lettura del mese scorso';

  @override
  String get readingReminderTitle => '📚 È l\'ora di leggere!';

  @override
  String get readingReminderBody =>
      'Prenditi qualche minuto per avanzare nel tuo libro';

  @override
  String get goalLabelBooksPerYear => 'Libri all\'anno';

  @override
  String get goalLabelDaysPerWeek => 'Giorni di lettura / settimana';

  @override
  String get goalLabelStreakTarget => 'Flow obiettivo';

  @override
  String get goalLabelMinutesPerDay => 'Minuti di lettura / giorno';

  @override
  String get goalLabelDifferentGenres => 'Generi diversi';

  @override
  String goalUnitBooks(int count) {
    return '$count libri';
  }

  @override
  String goalUnitDaysPerWeek(int count) {
    return '$count giorni/sett.';
  }

  @override
  String goalUnitNovels(int count) {
    return '$count romanzi';
  }

  @override
  String goalUnitGenres(int count) {
    return '$count generi';
  }

  @override
  String get goalUnitAll => 'Tutti';

  @override
  String suggReasonFriendReads(String name) {
    return '$name sta leggendo questo libro';
  }

  @override
  String suggReasonFriendsReading(int count) {
    return '$count dei tuoi amici stanno leggendo questo libro';
  }

  @override
  String get suggReasonPopularFriends => 'Popolare tra i tuoi amici';

  @override
  String get suggReasonSameAuthor => 'Dello stesso autore del tuo ultimo libro';

  @override
  String suggReasonLiked(String title) {
    return 'Suggerito perché ti è piaciuto \"$title\"';
  }

  @override
  String suggReasonUsersAdded(int count) {
    return '$count lettori hanno aggiunto questo libro';
  }

  @override
  String suggReasonGenre(String genre) {
    return 'Perché ti piace il genere $genre';
  }

  @override
  String get suggReasonAI => 'Consigliato dall\'IA';

  @override
  String wrpFinalSummary(int books, int hours, int sessions) {
    return 'Un anno eccezionale.\n$books libri. $hours ore. $sessions sessioni.';
  }

  @override
  String get wrpLabelFlow => 'flow';

  @override
  String wrpShareMyWrapped(int year) {
    return 'Condividi il mio Wrapped $year';
  }

  @override
  String wrpShareText(int year, String time, int books, int flow, int rank) {
    return 'Il mio Wrapped $year su LexDay:\n$time di lettura\n$books libri finiti\n$flow giorni di flow!\nTop $rank% dei lettori';
  }

  @override
  String get wrpCopied => 'Copiato negli appunti!';

  @override
  String wrpBravo(String name) {
    return 'Bravo $name';
  }

  @override
  String get wrpReaderProfile => 'Il tuo profilo di lettore';

  @override
  String wrpNightPeak(int percent, String hour) {
    return '$percent% delle tue sessioni dopo le 21\nLa tua ora di punta: $hour';
  }

  @override
  String get wrpActiveDays => 'Giorni attivi';

  @override
  String get wrpOutOf365 => 'su 365';

  @override
  String get wrpBestFlow => 'Miglior flow';

  @override
  String get wrpSessionRecord => 'Record sessione';

  @override
  String get wrpSessionsLabel => 'Sessioni';

  @override
  String wrpAvgMinutes(int minutes) {
    return '$minutes min in media';
  }

  @override
  String get wrpAmongCommunity => 'Nella community di LexDay';

  @override
  String get wrpMostDevoted => 'dei lettori più assidui';

  @override
  String get wrpMetricReadingTime => 'Tempo di lettura';

  @override
  String get wrpMetricBooksFinished => 'Libri finiti';

  @override
  String get wrpMetricLongestFlow => 'Flow più lungo';

  @override
  String get wrpMetricNightSessions => 'Sessioni notturne';

  @override
  String wrpHumanizedHours(int hours) {
    return 'Ovvero $hours ore di pura lettura';
  }

  @override
  String wrpHumanizedDays(int days, int hours) {
    return 'Ovvero $days giorni e $hours ore di pura lettura';
  }

  @override
  String get annivNewBadge => 'Hai un nuovo badge!';

  @override
  String get annivTapToDiscover => 'Tocca per scoprirlo';

  @override
  String get annivDiscover => 'Scopri ✨';

  @override
  String get annivBookRead => 'libro letto';

  @override
  String get annivBooksRead => 'libri letti';

  @override
  String get annivHoursReading => 'h di lettura';

  @override
  String get annivConsecutiveDay => 'giorno consecutivo';

  @override
  String get annivConsecutiveDaysMax => 'giorni consecutivi max';

  @override
  String get annivComment => 'commento';

  @override
  String get annivComments => 'commenti';

  @override
  String annivYearsOneShare(String icon, String url) {
    return '1 anno su LexDay! $icon #LexDay\n$url';
  }

  @override
  String annivYearsManyShare(int years, String icon, String url) {
    return '$years anni su LexDay! $icon #LexDay\n$url';
  }

  @override
  String wrpShareMonthly(String month) {
    return 'Condividi il mio Wrapped di $month';
  }

  @override
  String wrpMonthWas(String month) {
    return '$month è stato\n';
  }

  @override
  String get wrpGreatMonth => 'un ottimo mese';

  @override
  String get wrpQuietMonth => 'un mese tranquillo';

  @override
  String get notifYourReading => 'la tua lettura';

  @override
  String get notifYourClub => 'il tuo club';

  @override
  String notifLiked(String name, String title) {
    return 'A $name è piaciuta la tua lettura di $title';
  }

  @override
  String notifCommented(String name, String title) {
    return '$name ha commentato la tua lettura di $title';
  }

  @override
  String notifReplied(String name, String title) {
    return '$name ha risposto al tuo commento su $title';
  }

  @override
  String notifFriendRequest(String name) {
    return '$name ti ha inviato una richiesta di amicizia';
  }

  @override
  String notifGroupJoin(String name, String group) {
    return '$name vuole unirsi a $group';
  }

  @override
  String wrpPeriodSameMonth(int start, int end, String month) {
    return 'Dal $start al $end $month';
  }

  @override
  String wrpPeriodTwoMonths(
    int startDay,
    String startMonth,
    int endDay,
    String endMonth,
  ) {
    return 'Dal $startDay $startMonth al $endDay $endMonth';
  }

  @override
  String wrpMilestoneFlow(int days) {
    return 'Flow di $days giorni consecutivi';
  }

  @override
  String wrpMilestoneMarathon(String duration) {
    return 'Sessione maratona di $duration';
  }

  @override
  String wrpMilestoneBestMonth(int count) {
    return 'Mese più produttivo — $count libri';
  }

  @override
  String get unstableConnectionRetry =>
      'Connessione instabile, riprova tra un attimo.';

  @override
  String loadingErrorWithMessage(String message) {
    return 'Errore durante il caricamento: $message';
  }

  @override
  String get pymkEmptyTitle => 'Nessun suggerimento per ora';

  @override
  String get pymkEmptyBody =>
      'Leggi qualche libro, unisciti a un club o aggiungi amici così potremo suggerirti lettori con interessi affini.';

  @override
  String get pymkMutualFriendsOne => '1 amico in comune';

  @override
  String pymkMutualFriendsMany(int count) {
    return '$count amici in comune';
  }

  @override
  String get pymkCommonBooksOne => '1 libro in comune';

  @override
  String pymkCommonBooksMany(int count) {
    return '$count libri in comune';
  }

  @override
  String get pymkSameClub => 'Membro dello stesso club';

  @override
  String pymkCommonClubs(int count) {
    return '$count club in comune';
  }

  @override
  String get pymkSameGenre => 'Stesso genere preferito';

  @override
  String pymkCommonGenres(int count) {
    return '$count generi in comune';
  }

  @override
  String get splashTagline => 'UNA PAGINA. OGNI GIORNO.';

  @override
  String get motivatedReader => 'Lettore motivato';

  @override
  String motivatedSince(String duration) {
    return 'Lettore motivato da $duration';
  }

  @override
  String get durDaysOne => '1 giorno';

  @override
  String durDaysMany(int count) {
    return '$count giorni';
  }

  @override
  String get durWeeksOne => '1 settimana';

  @override
  String durWeeksMany(int count) {
    return '$count settimane';
  }

  @override
  String durMonths(int count) {
    return '$count mesi';
  }

  @override
  String get durYearsOne => '1 anno';

  @override
  String durYearsMany(int count) {
    return '$count anni';
  }

  @override
  String durAnd(String a, String b) {
    return '$a e $b';
  }

  @override
  String get flowStatusUnlimited => 'Auto-freeze illimitato';

  @override
  String flowStatusLimitDays(int max) {
    return 'Limite di $max giorni consecutivi raggiunto';
  }

  @override
  String flowStatusRemaining(int count) {
    return '$count auto-freeze rimasto/i questo mese';
  }

  @override
  String flowStatusExhausted(int days) {
    return 'Auto-freeze esauriti (rinnovo tra $days g)';
  }

  @override
  String get flowStatusLimitReached => 'Limite di giorni consecutivi raggiunto';

  @override
  String get suggTypeSameAuthor => 'Dello stesso autore';

  @override
  String get suggTypeSimilarGenre => 'Genere simile';

  @override
  String get suggTypeRecommended => 'Consigliato';

  @override
  String get suggTypeTrending => 'Di tendenza';

  @override
  String get oneDay => '1 giorno';

  @override
  String sharePagesMinutes(int pages, String minutes) {
    return '$pages pagine · $minutes min';
  }

  @override
  String get communityCatFlow => 'Flow di lettura';

  @override
  String get badgeShareFollow => 'Segui la mia lettura su lexday.app';

  @override
  String get badgeUnlockedBanner => 'BADGE SBLOCCATO';

  @override
  String badgeRemainingOne(String unit) {
    return 'Manca solo 1 $unit';
  }

  @override
  String badgeRemainingMany(int count, String unit) {
    return 'Mancano solo $count $unit';
  }

  @override
  String badgeNearHoursMinutes(int hours, String minutes) {
    return 'Ancora ${hours}h$minutes';
  }

  @override
  String badgeNearHours(int hours) {
    return 'Ancora ${hours}h';
  }

  @override
  String badgeNearMinutes(int minutes) {
    return 'Ancora $minutes min';
  }

  @override
  String badgeShareText(String name, String url) {
    return 'Ho appena sbloccato il badge \"$name\" 🏆 #LexDay\n$url';
  }

  @override
  String get shareOn => 'Condividi su';

  @override
  String get flowCannotFreezeFuture => 'Impossibile congelare una data futura';

  @override
  String genericErrorOccurred(String message) {
    return 'Si è verificato un errore: $message';
  }

  @override
  String get reminderChannelFirstSession => 'Promemoria della prima lettura';

  @override
  String get reminderChannelFirstSessionDesc =>
      'Un solo promemoria per iniziare la tua prima sessione di lettura';

  @override
  String get reminderChannelNextVolume => 'Prossimo volume';

  @override
  String get reminderChannelNextVolumeDesc =>
      'Promemoria per proseguire con il prossimo volume di una serie';

  @override
  String pageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get saveError => 'Errore durante il salvataggio';

  @override
  String get anniv1Name => 'Prima Candelina 🌱';

  @override
  String get anniv2Name => 'Lettore Fedele 📖';

  @override
  String get anniv3Name => 'Saggio delle Pagine 🦉';

  @override
  String get anniv4Name => 'Stella Letteraria ✨';

  @override
  String get anniv5Name => 'Leggenda Vivente 👑';

  @override
  String get anniv1Desc =>
      'Hai piantato il seme. Un anno di letture condivise, sessioni ispiranti e scoperte.';

  @override
  String get anniv2Desc =>
      'Già due anni! La tua passione per la lettura non si spegne. Sei uno dei pilastri della community.';

  @override
  String get anniv3Desc =>
      'Tre anni di saggezza letteraria. Il tuo percorso ispira i nuovi lettori che si uniscono all\'avventura.';

  @override
  String get anniv4Desc =>
      'Quattro anni con le stelle negli occhi. La tua costanza è notevole, brilli nella galassia LexDay.';

  @override
  String get anniv5Desc =>
      'Cinque anni. Sei una leggenda. I libri ti hanno trasformato e tu hai trasformato questa community.';

  @override
  String get anniversaryYearSingular => 'ANNO';

  @override
  String get anniversaryYearPlural => 'ANNI';

  @override
  String get themeSageName => 'Salvia';

  @override
  String get themeInkName => 'Inchiostro';

  @override
  String get themeTerraName => 'Terra';

  @override
  String get themeLavenderName => 'Lavanda';

  @override
  String get themeForestName => 'Foresta';

  @override
  String get themeDawnName => 'Alba';

  @override
  String get themeSageDesc => 'Lettura accogliente, predefinito LexDay';

  @override
  String get themeInkDesc => 'Biblioteca classica';

  @override
  String get themeTerraDesc => 'Lettura al caffè, autunnale';

  @override
  String get themeLavenderDesc => 'Dolce, romanzesco';

  @override
  String get themeForestDesc => 'Natura, contemplativo';

  @override
  String get themeDawnDesc => 'Vivace, moderno';

  @override
  String rsTitleByAuthor(String title, String author) {
    return '$title di $author';
  }

  @override
  String rsShareHeader(String book) {
    return '📖 La mia scheda di lettura di $book';
  }

  @override
  String rsAnnotationsAnalyzed(int count) {
    return '$count annotazioni analizzate dall\'IA';
  }

  @override
  String rsThemesLine(String themes) {
    return 'Temi: $themes';
  }

  @override
  String rsSheetHeading(String book) {
    return 'SCHEDA DI LETTURA — $book';
  }

  @override
  String get rsTakeaways => 'IDEE DA RICORDARE';

  @override
  String get rsMainThemes => 'TEMI PRINCIPALI';

  @override
  String get rsQuotes => 'CITAZIONI NOTEVOLI';

  @override
  String get rsQuestions => 'DOMANDE APERTE';

  @override
  String get rsProgression => 'EVOLUZIONE DEL PENSIERO';

  @override
  String get rsSynthesis => 'SINTESI PERSONALE';

  @override
  String rsGeneratedBy(String url) {
    return 'Generato da LexDay — $url';
  }

  @override
  String get rsCopied => 'Scheda copiata negli appunti';

  @override
  String get recapCardTitle => 'Conserva una traccia di questo libro';

  @override
  String get recapCardBody =>
      'Rispondi a 3 domande, per iscritto o a voce. Muse crea la tua scheda e più avanti ti ricorda l\'essenziale.';

  @override
  String get recapFirstFree => 'Prima scheda gratuita';

  @override
  String get recapStart => 'Crea la mia scheda';

  @override
  String get recapView => 'Vedi la mia scheda';

  @override
  String get recapQuestion1 =>
      'Se raccontassi questo libro a un amico, cosa diresti?';

  @override
  String get recapQuestion2 => 'Quale momento o idea ti ha colpito di più?';

  @override
  String get recapQuestion3 => 'Che cosa vorresti non dimenticare?';

  @override
  String get recapAnswerHint => 'Bastano poche frasi';

  @override
  String get recapDictate => 'Rispondi a voce';

  @override
  String get recapStopDictation => 'Ferma';

  @override
  String get recapNext => 'Avanti';

  @override
  String get recapSkip => 'Salta';

  @override
  String get recapBack => 'Indietro';

  @override
  String get recapGenerating => 'Muse sta scrivendo la tua scheda…';

  @override
  String get recapTooShort =>
      'Racconta un po\' di più: bastano una o due frasi.';

  @override
  String get recapError =>
      'Non è stato possibile creare la scheda. Le tue risposte sono salvate, riprova.';

  @override
  String get recapVoiceError =>
      'La dettatura non ha funzionato. Riprova o scrivi la risposta.';

  @override
  String get recapEditAnswers => 'Modifica le mie risposte';

  @override
  String get recapReminderToggle => 'Ricordami l\'essenziale';

  @override
  String get recapReminderDetail => 'Tra una settimana e poi tra un mese';

  @override
  String get recapReminderDenied =>
      'Consenti le notifiche di LexDay nelle impostazioni del telefono.';

  @override
  String recapReminderTitle(String title) {
    return 'Ti ricordi di «$title»?';
  }

  @override
  String get reminderChannelBookRecap => 'Promemoria delle schede';

  @override
  String get reminderChannelBookRecapDesc =>
      'L\'essenziale di un libro finito, dopo una settimana e un mese';

  @override
  String get sheetQuotes => 'Citazioni significative';

  @override
  String get ffFreeReadingSheet => '1 gratuita';

  @override
  String get storyRecallCardTitle => 'Dov\'ero rimasto?';

  @override
  String get storyRecallCardBody =>
      'Muse ti ricorda la storia e i personaggi fino alla tua pagina, senza spoiler.';

  @override
  String storyRecallFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riepiloghi gratis',
      one: '1 riepilogo gratis',
    );
    return '$_temp0';
  }

  @override
  String get storyRecallStart => 'Rinfrescami la memoria';

  @override
  String get storyRecallPageLabel => 'A che pagina sei?';

  @override
  String get storyRecallTotalLabel => 'Numero di pagine del libro';

  @override
  String get storyRecallPageInvalid => 'Controlla il numero di pagina.';

  @override
  String get storyRecallLoading =>
      'Muse ripercorre la storia fino alla tua pagina…';

  @override
  String get storyRecallLoadingDetail =>
      'La prima volta per un libro può servire fino a un minuto.';

  @override
  String get storyRecallLatest => 'Ultimamente';

  @override
  String get storyRecallEarlier => 'Prima di questo';

  @override
  String get storyRecallCharacters => 'Chi era, già?';

  @override
  String get storyRecallSearch => 'Cerca un personaggio';

  @override
  String get storyRecallNoCharacter =>
      'Non trovo questo nome in quello che hai letto finora.';

  @override
  String get storyRecallUnknownTitle => 'Non conosco abbastanza questo libro';

  @override
  String get storyRecallUnknownBody =>
      'Piuttosto che inventare o rovinarti il seguito, preferisco non dirti nulla. Questo riepilogo non conta.';

  @override
  String get storyRecallEarlyTitle => 'Sei ancora all\'inizio';

  @override
  String get storyRecallEarlyBody =>
      'Torna dopo qualche capitolo e potrò rinfrescarti la memoria. Questo riepilogo non conta.';

  @override
  String get storyRecallError =>
      'Non è stato possibile preparare il riepilogo. Riprova tra poco.';

  @override
  String get storyRecallLimit =>
      'Oggi hai chiesto di molti libri nuovi. Riprova domani.';

  @override
  String get storyRecallDisclaimer =>
      'Muse si basa su riassunti trovati online e può sbagliare. Si ferma un po\' prima della tua pagina.';

  @override
  String get storyRecallChangePage => 'Cambia pagina';

  @override
  String storyRecallUpToPage(int page) {
    return 'Fino a pagina $page';
  }

  @override
  String get ffTitleStoryRecall => 'Dov\'ero rimasto?';

  @override
  String get ffDescStoryRecall =>
      'Riprendi un libro con un riepilogo della storia fino alla tua pagina, senza spoiler';

  @override
  String get ffFreeStoryRecall => '2 gratis';

  @override
  String get ffPremStoryRecall => 'Illimitato';

  @override
  String get ambienceTitle => 'Atmosfera di lettura';

  @override
  String get ambienceNone => 'Nessun suono';

  @override
  String get ambienceRain => 'Pioggia';

  @override
  String get ambienceFireplace => 'Camino';

  @override
  String get ambienceCafe => 'Caffetteria';

  @override
  String get ambienceStream => 'Ruscello';

  @override
  String get ambienceSummerNight => 'Notte d\'estate';

  @override
  String get ambiencePreviewHint => 'Anteprima di 20 secondi';

  @override
  String get ambienceUnlock => 'Sblocca';

  @override
  String get ambienceSleepTitle => 'Si spegne dolcemente';

  @override
  String get ambienceSleepSession => 'Fine sessione';

  @override
  String ambienceSleepMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get ambienceCredit =>
      'Pioggia: «rain ambience» di alex36917 (freesound.org), CC BY 4.0, suono modificato.';

  @override
  String get ffTitleAmbience => 'Atmosfere di lettura';

  @override
  String get ffDescAmbience =>
      'Leggi con un camino, una caffetteria, un ruscello o una notte d\'estate in sottofondo';

  @override
  String get ffFreeAmbience => 'Pioggia';

  @override
  String get ffPremAmbience => '5 atmosfere';

  @override
  String badgeUnlockedBy(String name) {
    return 'Sbloccato da $name';
  }

  @override
  String get badgeReactPrompt => 'Reagisci a questo badge';

  @override
  String badgeReactedNotif(String name, String badge) {
    return '$name ha reagito al tuo badge «$badge»';
  }

  @override
  String get badgeDescriptionError => 'Impossibile caricare la descrizione.';

  @override
  String get onboardingSearchByTitleOrAuthor =>
      'Oppure cerca per titolo o autore';

  @override
  String get onboardingNoResultHint =>
      'Controlla l\'ortografia, o prova con il titolo del libro.';

  @override
  String get bookNotFoundAddManually => 'Non lo trovi? Aggiungilo a mano';

  @override
  String get googleSignInInterrupted =>
      'L\'accesso con Google non è andato a buon fine. Riprova, o crea il tuo account con la tua email.';

  @override
  String get googleSignInFailed =>
      'Impossibile accedere con Google. Riprova, o usa la tua email.';

  @override
  String get googleSignInNetworkError =>
      'Nessuna connessione internet. Controlla la rete e riprova.';

  @override
  String get orSignUpWithEmail => 'o con la tua email';

  @override
  String get clubDiscussions => 'Discussioni';

  @override
  String get clubDiscussBook => 'Discuti';

  @override
  String get clubNewDiscussion => 'Parla di un libro';

  @override
  String get clubDiscussionsEmpty =>
      'Avvia la prima discussione: scegli un libro e di\' cosa ne pensi.';

  @override
  String get clubChooseCurrentBook => 'Scegli un libro';

  @override
  String get clubChangeCurrentBook => 'Cambia';

  @override
  String get clubRemoveCurrentBook => 'Rimuovi';

  @override
  String clubMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi',
      one: '1 messaggio',
      zero: 'Nessun messaggio',
    );
    return '$_temp0';
  }

  @override
  String get clubMessageHint => 'La tua opinione, una domanda…';

  @override
  String get clubNoMessagesTitle => 'Nessuno ha ancora parlato di questo libro';

  @override
  String get clubNoMessagesHint =>
      'Basta una domanda o una prima impressione per iniziare.';

  @override
  String get clubSpoilerMark => 'Contiene uno spoiler';

  @override
  String clubSpoilerUpTo(int page) {
    return 'Spoiler fino a pagina $page';
  }

  @override
  String clubSpoilerHidden(int page) {
    return 'Spoiler: parla di pagina $page. Tocca per leggere comunque.';
  }

  @override
  String get clubSpoilerMaskedShort => 'Messaggio nascosto (spoiler)';

  @override
  String get clubSpoilerPageTitle => 'Fino a quale pagina?';

  @override
  String get clubSpoilerPageHelp =>
      'Il tuo messaggio sarà nascosto a chi non è ancora arrivato a questa pagina.';

  @override
  String get clubPageLabel => 'Pagina';

  @override
  String get clubMessageNotPublished => 'Non pubblicato';

  @override
  String get clubMessageError => 'Impossibile inviare il messaggio. Riprova.';

  @override
  String get clubMessageDelete => 'Elimina messaggio';

  @override
  String get clubMessageReport => 'Segnala messaggio';

  @override
  String get clubJoinToTalk =>
      'Unisciti al club per partecipare alla discussione.';

  @override
  String get clubPublicNotice =>
      'Club pubblico: tutti i lettori possono leggere questa discussione.';

  @override
  String get clubLoadOlder => 'Vedi i messaggi precedenti';

  @override
  String get clubDiscussionLoadError => 'Impossibile caricare la discussione.';

  @override
  String get clubRetry => 'Riprova';

  @override
  String clubInvitedYou(String club, String name) {
    return '$name ti invita a unirti a «$club»';
  }

  @override
  String get clubInvitationDecline => 'Rifiuta';

  @override
  String clubTalkedAbout(String club, String name, String title) {
    return '$name parla di «$title» in $club';
  }

  @override
  String clubRepliedToYou(String name, String title) {
    return '$name ti ha risposto su «$title»';
  }
}
