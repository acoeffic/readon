// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navFeed => 'Feed';

  @override
  String get navLibrary => 'Library';

  @override
  String get navMuse => 'Muse';

  @override
  String get navClub => 'Club';

  @override
  String get navProfile => 'My space';

  @override
  String get tutorialDashboardTitle => 'Your daily snapshot';

  @override
  String get tutorialDashboardDescription =>
      'Your streak, today\'s minutes and pages this week — track your progress at a glance.';

  @override
  String get tutorialFeedTitle => 'Your feed';

  @override
  String get tutorialFeedDescription =>
      'See your friends\' activity, trending books and your current reads here.';

  @override
  String get tutorialMuseTitle => 'Muse, your AI coach';

  @override
  String get tutorialMuseDescription =>
      'Chat with Muse for recommendations, summaries, or to talk about what you\'re reading.';

  @override
  String get tutorialFabTitle => 'Start reading';

  @override
  String get tutorialFabDescription =>
      'Tap here to start a reading session — we\'ll track the time for you.';

  @override
  String get tutorialProfileTitle => 'Your space';

  @override
  String get tutorialProfileDescription =>
      'Stats, badges, goals and settings all live here.';

  @override
  String get tutorialNext => 'Next';

  @override
  String get tutorialDone => 'Done';

  @override
  String get tutorialSkip => 'Skip';

  @override
  String get kindleSyncedAutomatically => 'Kindle synced automatically';

  @override
  String get kindleSessionExpired =>
      'Your Kindle session has expired, sign in again to keep syncing';

  @override
  String get kindleReconnect => 'Reconnect';

  @override
  String get kindleStopSyncing => 'Stop syncing';

  @override
  String get kindleSyncDisabled =>
      'Kindle sync turned off. You can turn it back on in Settings.';

  @override
  String get sessionSourceKindle => 'Read on Kindle · estimated time';

  @override
  String kindleSessionsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kindle readings added',
      one: 'Your Kindle reading was added',
    );
    return '$_temp0';
  }

  @override
  String get enterEmailToReset => 'Enter your email to reset';

  @override
  String get emailSentCheckInbox => 'Email sent, check your inbox.';

  @override
  String get errorSendingEmail => 'Error sending email';

  @override
  String tooManyAttemptsRetryIn(int seconds) {
    return 'Too many attempts. Retry in ${seconds}s';
  }

  @override
  String get emailAndPasswordRequired => 'Email and password required';

  @override
  String get loginFailed => 'Login failed';

  @override
  String get unknownError => 'Unknown error';

  @override
  String get errorSignInApple => 'Error signing in with Apple';

  @override
  String get errorSignInGoogle => 'Error signing in with Google';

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
  String get continueWithoutAccount => 'Continue without an account';

  @override
  String get guestModeBannerTitle => 'Guest mode';

  @override
  String get guestModeBannerSubtitle =>
      'Sign up to unlock the full LexDay experience.';

  @override
  String get guestRequireAccountTitle => 'Create a free account';

  @override
  String get sessionExpiredReconnect =>
      'Your session has expired, please sign in again.';

  @override
  String get guestRequireAccountSubtitle =>
      'This action needs a LexDay account. Create yours in seconds to continue.';

  @override
  String get guestSignUpCta => 'Create an account';

  @override
  String get guestSignInCta => 'I already have an account';

  @override
  String get guestCancelCta => 'Later';

  @override
  String get emailAlreadyUsed => 'Email already in use';

  @override
  String get emailAlreadyUsedMessage =>
      'This email is already associated with an existing account. Would you like to reset your password?';

  @override
  String get back => 'Back';

  @override
  String get reset => 'Reset';

  @override
  String get resetEmailSent => 'Reset email sent. Check your inbox.';

  @override
  String get passwordMin8Chars => 'Password must be at least 8 characters';

  @override
  String get passwordRequirements =>
      'Password must contain uppercase, lowercase and a number';

  @override
  String get resetNewPasswordTitle => 'New password';

  @override
  String get resetNewPasswordHeading => 'Choose a new password';

  @override
  String get resetNewPasswordSubtitle => 'Enter your new password below.';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get updatePasswordButton => 'Update password';

  @override
  String get passwordUpdatedSuccess => 'Password updated.';

  @override
  String get mustAcceptTerms => 'You must accept the terms of use';

  @override
  String get accountCreatedCheckEmail => 'Account created, check your emails.';

  @override
  String get createAccountTitle => 'Create an account';

  @override
  String get joinLexDay => 'Join LexDay';

  @override
  String get enterInfoToStart => 'Enter your information to start reading';

  @override
  String get name => 'Name';

  @override
  String get yourName => 'Your name';

  @override
  String get yourEmail => 'your.email@mail.com';

  @override
  String get passwordLabel => 'Password';

  @override
  String get createAccount => 'Create an account';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign in';

  @override
  String get legalNotices => 'Legal notices';

  @override
  String get emailSent => 'Email sent';

  @override
  String get checkYourEmail => 'Check your email';

  @override
  String get confirmEmailSent =>
      'We sent you a link to confirm your email address.';

  @override
  String confirmEmailSentTo(String email) {
    return 'We sent a link to $email. Click it to activate your account.';
  }

  @override
  String get iConfirmedMyEmail => 'I confirmed my email';

  @override
  String get resendConfirmationEmail => 'Resend confirmation email';

  @override
  String resendConfirmationCooldown(int seconds) {
    return 'Try again in ${seconds}s';
  }

  @override
  String get resendConfirmationSent =>
      'Confirmation email resent. Check your inbox.';

  @override
  String resendConfirmationError(String message) {
    return 'Couldn\'t resend email: $message';
  }

  @override
  String get emailNotConfirmedTitle => 'Email not confirmed';

  @override
  String get emailNotConfirmedMessage =>
      'Your account isn\'t activated yet. Click the link from the email, or request a new one.';

  @override
  String get suggestionsForYou => 'Suggestions for you';

  @override
  String bookAddedToLibrary(String title) {
    return '$title added to your library';
  }

  @override
  String get errorAddingBook => 'Error adding book';

  @override
  String get recentSessions => 'Recent sessions';

  @override
  String get recentBadges => 'Recent badges';

  @override
  String get friendsActivity => 'Your friends\' activity';

  @override
  String get refresh => 'Refresh';

  @override
  String get friendsNotReadToday => 'Your friends haven\'t read today yet';

  @override
  String get noActivityYet => 'No activity yet';

  @override
  String get addFriendsToSeeActivity => 'Add friends to see their reading!';

  @override
  String get shareInviteText =>
      '📖 Join me on LexDay!\n\nWhat are you reading? 👀\nhttps://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String errorGeneric(String message) {
    return 'Error: $message';
  }

  @override
  String get myLibrary => 'My Library';

  @override
  String get refreshTooltip => 'Refresh';

  @override
  String get searchBook => 'Search a book...';

  @override
  String get statusLabel => 'Status';

  @override
  String get genreLabel => 'Genre';

  @override
  String get noBooksInLibrary => 'No books in your library';

  @override
  String get scanOrSyncBooks => 'Scan a cover or sync your Kindle books';

  @override
  String authorFoundForBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return 'Author found for $count book$_temp0';
  }

  @override
  String get noAuthorFound => 'No author found';

  @override
  String get errorSearchingAuthors => 'Error searching for authors';

  @override
  String get searchingInProgress => 'Searching...';

  @override
  String get searchMissingAuthors => 'Search for missing authors';

  @override
  String get settings => 'Settings';

  @override
  String get profileSection => 'Profile';

  @override
  String get editName => '✏️ Edit name';

  @override
  String get uploadingPhoto => '📸 Uploading...';

  @override
  String get changeProfilePicture => '📸 Change profile picture';

  @override
  String get subscriptionSection => 'Subscription';

  @override
  String get upgradeToPremium => 'Upgrade to Premium';

  @override
  String get freeTrial => 'Free trial';

  @override
  String freeTrialUntil(String date) {
    return 'Free trial (until $date)';
  }

  @override
  String get premiumActive => 'Premium active';

  @override
  String premiumActiveUntil(String date) {
    return 'Premium active (until $date)';
  }

  @override
  String get manageSubscriptionTitle => 'Manage subscription';

  @override
  String manageSubscriptionButton(String store) {
    return 'Manage in $store';
  }

  @override
  String manageSubscriptionHint(String store) {
    return 'To change or cancel your subscription, open the $store subscription manager. Cancellation takes effect at the end of the current period.';
  }

  @override
  String get subPlanLabel => 'Plan';

  @override
  String get subPriceLabel => 'Price';

  @override
  String get subStartDateLabel => 'Subscribed since';

  @override
  String get subNextRenewalLabel => 'Next renewal';

  @override
  String get subEndsOnLabel => 'Ends on';

  @override
  String get subAutoRenewLabel => 'Auto-renewal';

  @override
  String get enabled => 'Enabled';

  @override
  String get disabled => 'Disabled';

  @override
  String get noActiveSubscription => 'No active subscription';

  @override
  String get noActiveSubscriptionHint =>
      'You\'re on LexDay\'s free tier. Upgrade to Premium to unlock every feature.';

  @override
  String get purchasesRestored => 'Purchases restored successfully';

  @override
  String get noPurchasesToRestore => 'No purchases to restore';

  @override
  String get privacySection => 'Privacy';

  @override
  String get privateProfile => '🔒 Private profile';

  @override
  String get statsHidden => 'Your stats are hidden';

  @override
  String get statsPublic => 'Your stats are public';

  @override
  String get privateProfileInfoOn =>
      'Other users will only see your name and profile picture.';

  @override
  String get privateProfileInfoOff =>
      'Other users can see your badges, books, flow and statistics.';

  @override
  String get hideReadingHours => '⏱️ Hide reading hours';

  @override
  String get readingHoursHidden => 'Your reading hours are hidden';

  @override
  String get readingHoursVisible => 'Your reading hours are visible';

  @override
  String get readingHoursInfo =>
      'Other users won\'t see your total reading time.';

  @override
  String get profilePrivateEnabled =>
      'Private profile enabled. Only your friends will see your stats.';

  @override
  String get profilePublicEnabled =>
      'Public profile enabled. Everyone can see your stats.';

  @override
  String get readingHoursHiddenSnack => 'Reading hours hidden.';

  @override
  String get readingHoursVisibleSnack => 'Reading hours visible.';

  @override
  String get readingSection => 'Reading';

  @override
  String get editReadingGoal => '🎯 Edit reading goal';

  @override
  String get flowNotifications => '🔔 Flow notifications';

  @override
  String get kindleSection => 'Kindle';

  @override
  String get resyncKindle => '📚 Resync Kindle';

  @override
  String get connectKindle => '📚 Connect Kindle';

  @override
  String lastSync(String date) {
    return '✅ Last sync: $date';
  }

  @override
  String get autoSync => 'Auto sync';

  @override
  String get kindleAutoSyncDescription =>
      'Sync your Kindle books at each app launch';

  @override
  String get kindleSyncedSuccess => 'Kindle synced successfully!';

  @override
  String get kindleDisconnect => 'Disconnect my Kindle';

  @override
  String get kindleDisconnectConfirmTitle => 'Disconnect Kindle account?';

  @override
  String get kindleDisconnectConfirmMessage =>
      'Books already imported will stay in your LexDay library. Login cookies, local cache and your Kindle stats will be removed.';

  @override
  String get kindleDisconnectedSuccess => 'Kindle account disconnected';

  @override
  String get notionSection => 'Notion';

  @override
  String connectedTo(String name) {
    return 'Connected to $name';
  }

  @override
  String get notionSheetsDescription =>
      'Your reading sheets can be sent to Notion';

  @override
  String get reconnect => 'Reconnect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get connectNotion => '📝 Connect Notion';

  @override
  String get notionSyncDescription =>
      'Sync your AI reading sheets to a Notion database';

  @override
  String get disconnectNotionTitle => 'Disconnect Notion?';

  @override
  String get disconnectNotionMessage =>
      'Your already synced sheets will remain in Notion.';

  @override
  String get notionDisconnected => 'Notion disconnected';

  @override
  String get appearanceSection => 'Appearance';

  @override
  String get lightTheme => '🌞 Light theme';

  @override
  String get lightThemeActive => '🌞 Light theme (active)';

  @override
  String get darkTheme => '🌙 Dark theme';

  @override
  String get darkThemeActive => '🌙 Dark theme (active)';

  @override
  String get systemTheme => '📱 System';

  @override
  String get systemThemeActive => '📱 System (active)';

  @override
  String get languageSection => 'Language';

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
  String get spanishActive => '🇪🇸 Español (active)';

  @override
  String get accountSection => 'Account';

  @override
  String get manageConnections => '🖥️ Manage connections & devices';

  @override
  String get legalSection => 'Legal';

  @override
  String get termsOfService => '📜 Terms of service';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get legalNoticesItem => '⚖️ Legal notices';

  @override
  String get logoutTitle => 'Sign out?';

  @override
  String get logoutMessage => 'You will be signed out. Continue?';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get logout => '❌ Sign out';

  @override
  String get dangerZone => 'Danger zone';

  @override
  String get deleteAccountWarning => 'Account deletion is irreversible.';

  @override
  String get deleteMyAccount => 'Delete my account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountMessage =>
      'This action is irreversible. All your data (books, reading sessions, badges, friends, groups) will be permanently deleted.';

  @override
  String get continueButton => 'Continue';

  @override
  String get confirmDeletion => 'Confirm deletion';

  @override
  String get typeDeleteToConfirm => 'To confirm, type DELETE below:';

  @override
  String get deleteKeyword => 'DELETE';

  @override
  String get deleteForever => 'Delete forever';

  @override
  String errorDeletingAccount(String error) {
    return 'Error deleting account: $error';
  }

  @override
  String get editNameTitle => 'Edit name';

  @override
  String get displayName => 'Display name';

  @override
  String get save => 'Save';

  @override
  String get nameMinLength => 'Name must be at least 2 characters';

  @override
  String get nameMaxLength => 'Name must not exceed 50 characters';

  @override
  String get nameUpdated => 'Name updated!';

  @override
  String get takePhoto => 'Take a photo';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get imageTooLarge => 'Image too large. Maximum size: 5MB';

  @override
  String get unsupportedFormat => 'Unsupported format. Use JPG, PNG or WebP';

  @override
  String get notConnected => 'Not connected';

  @override
  String get profilePictureUpdated => '✅ Profile picture updated!';

  @override
  String timeAgoMinutes(int minutes) {
    return '$minutes min ago';
  }

  @override
  String timeAgoHours(int hours) {
    return '${hours}h ago';
  }

  @override
  String timeAgoDays(int days) {
    return '${days}d ago';
  }

  @override
  String get libraryEmpty => 'Your library is empty';

  @override
  String get sessionAbandoned => 'Session abandoned';

  @override
  String get muse => '💡 Muse';

  @override
  String get newBook => 'New book';

  @override
  String get myLibraryFab => 'My library';

  @override
  String get searchEllipsis => 'Search...';

  @override
  String get noBookFound => 'No book found';

  @override
  String get abandonSessionTitle => 'Abandon session';

  @override
  String get abandonSessionMessage =>
      'Do you really want to abandon this reading session?';

  @override
  String get no => 'No';

  @override
  String get yes => 'Yes';

  @override
  String get leaveSessionTitle => 'Leave session';

  @override
  String get leaveSessionMessage =>
      'The session stays active. You can finish it later.';

  @override
  String get stay => 'Stay';

  @override
  String get leave => 'Leave';

  @override
  String get sessionInProgress => 'SESSION IN PROGRESS';

  @override
  String get cancelSessionTitle => 'Cancel session';

  @override
  String get cancelSessionMessage =>
      'Are you sure you want to cancel this reading session?';

  @override
  String errorCapture(String error) {
    return 'Error during capture: $error';
  }

  @override
  String get errorGoogleBooks => 'Google Books search error';

  @override
  String get termsOfServiceTitle => 'Terms of service';

  @override
  String get privacyPolicyTitle => 'Privacy policy';

  @override
  String get legalNoticesTitle => 'Legal Notices';

  @override
  String get iAcceptTerms => 'I accept the terms';

  @override
  String get sessionDuration => 'SESSION DURATION';

  @override
  String get startPage => 'Start page';

  @override
  String get streakLabel => 'Streak';

  @override
  String streakDays(int days) {
    return '$days days';
  }

  @override
  String get endSessionSlide => 'End session';

  @override
  String get abandonButton => 'Abandon';

  @override
  String quickStartBanner(String title, int page) {
    return 'Reading $title, p. $page';
  }

  @override
  String get quickStartChange => 'Change';

  @override
  String get newAnnotation => 'New annotation';

  @override
  String get annotationText => 'Text';

  @override
  String get annotationPhoto => 'Photo';

  @override
  String get annotationVoice => 'Voice';

  @override
  String get retakePhoto => 'Retake photo';

  @override
  String get extractingText => 'Extracting text...';

  @override
  String get micPermissionRequired => 'Microphone permission required';

  @override
  String get tapToRecord => 'Tap to record';

  @override
  String get recordingInProgress => 'Recording in progress...';

  @override
  String get retakeRecording => 'Redo';

  @override
  String get transcriptionInProgress => 'Transcription in progress...';

  @override
  String get hintExtractedText => 'Extracted text (editable)...';

  @override
  String get hintTranscription => 'Transcription (editable)...';

  @override
  String get hintAnnotation => 'Write a thought, a quote...';

  @override
  String get voiceAnnotationSaved => 'Voice annotation saved!';

  @override
  String get annotationSaved => 'Annotation saved!';

  @override
  String get transcribing => 'Transcribing...';

  @override
  String get pageHint => 'Page';

  @override
  String errorSelection(String error) {
    return 'Error during selection: $error';
  }

  @override
  String get pageNotDetected => 'Page number not detected. Enter it manually.';

  @override
  String get pageNotDetectedManual =>
      'Page number not detected. You can enter it manually below.';

  @override
  String endPageBeforeStartDetailed(int endPage, int startPage) {
    return 'End page ($endPage) cannot be before start page ($startPage).';
  }

  @override
  String ocrError(String error) {
    return 'OCR error: $error';
  }

  @override
  String get invalidPageNumber => 'Please enter a valid page number.';

  @override
  String get captureOrEnterPage =>
      'Please take a photo or enter a page number.';

  @override
  String get endPageBeforeStart => 'End page cannot be before start page.';

  @override
  String get finishBookTitle => 'Finish book';

  @override
  String get finishBookConfirm =>
      'Congratulations! Have you finished this book?';

  @override
  String get yesFinished => 'Yes, finished!';

  @override
  String get endReading => 'End reading';

  @override
  String get currentSession => 'Current session';

  @override
  String startedAtPage(int page) {
    return 'Started at page $page';
  }

  @override
  String durationValue(String duration) {
    return 'Duration: $duration';
  }

  @override
  String get instructions => 'Instructions';

  @override
  String get instructionEndPhoto => '1. Take a photo of your last page read';

  @override
  String get instructionEndVisible => '2. Make sure the number is visible';

  @override
  String get instructionEndValidate => '3. Confirm to save your progress';

  @override
  String get instructionStartPhoto =>
      '1. Take a photo of the page where you start';

  @override
  String get instructionStartVisible =>
      '2. Make sure the page number is visible';

  @override
  String get instructionStartOcr =>
      '3. OCR will automatically detect the number';

  @override
  String get takePhotoBtn => 'Take Photo';

  @override
  String get galleryBtn => 'Gallery';

  @override
  String get analyzing => 'Analyzing...';

  @override
  String get photoCaptured => 'Photo captured:';

  @override
  String get pageCorrected => 'Page corrected:';

  @override
  String get pageDetected => 'Page detected:';

  @override
  String pagesReadCount(int count) {
    return 'Pages read: $count';
  }

  @override
  String get correctNumber => 'Correct the number';

  @override
  String get pageNumberLabel => 'Page number';

  @override
  String startPagePrefix(int page) {
    return 'Start page: $page';
  }

  @override
  String get validate => 'Confirm';

  @override
  String get orEnterManually => 'Or enter the number directly:';

  @override
  String get startReadingTitle => 'Start a reading session';

  @override
  String get sessionAlreadyActive => 'A session is already in progress';

  @override
  String get resumeSession => 'Resume session';

  @override
  String get startReadingSession => 'Start reading session';

  @override
  String get congratulations => 'Congratulations!';

  @override
  String get bookFinishedExcl => 'Book finished!';

  @override
  String get continueExcl => 'Continue!';

  @override
  String get flowBadgeTitle => 'Flow Badge!';

  @override
  String consecutiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$days consecutive day$_temp0!';
  }

  @override
  String museBookFinished(String title) {
    return 'Well done on $title! Want Muse to suggest your next read?';
  }

  @override
  String get later => 'Later';

  @override
  String get chatWithMuse => 'Chat with Muse';

  @override
  String get defaultUser => 'User';

  @override
  String get mySessions => 'My Sessions';

  @override
  String get myStatistics => 'Statistics';

  @override
  String get myLists => 'My Lists';

  @override
  String get statistics => 'Statistics';

  @override
  String get readingStatistics => 'Reading statistics';

  @override
  String get featureComingSoon => 'Feature coming soon';

  @override
  String get cannotAddBook => 'Cannot add this book';

  @override
  String get titleAuthorPagesRequired => 'Title, author and pages required';

  @override
  String get bookAdded => 'Book added';

  @override
  String get errorAdding => 'Error adding book';

  @override
  String get addBookTitle => 'Add a book';

  @override
  String get googleBooksSearchTitle => 'Google Books search';

  @override
  String get titleAuthorIsbn => 'Title, author or ISBN';

  @override
  String get noTitleDefault => 'No title';

  @override
  String get addButton => 'Add';

  @override
  String get manualAdd => 'Manual add';

  @override
  String get titleHint => 'Title';

  @override
  String get authorHint => 'Author';

  @override
  String get totalPages => 'Total pages';

  @override
  String get activeSessionDialogTitle => 'Active session';

  @override
  String get activeSessionDialogMessage =>
      'A reading session is already in progress for this book.';

  @override
  String pageAtNumber(int page) {
    return 'Page $page';
  }

  @override
  String get whatDoYouWant => 'What would you like to do?';

  @override
  String get resume => 'Resume';

  @override
  String get sessionCompleted => 'SESSION COMPLETED';

  @override
  String get sessionCompletedTitle => 'Session completed!';

  @override
  String get myReadingDefault => 'My reading';

  @override
  String get durationStatLabel => 'duration';

  @override
  String get pagesReadStatLabel => 'pages read';

  @override
  String get streakStatLabel => 'streak';

  @override
  String streakDaysShort(int days) {
    return '$days d.';
  }

  @override
  String get readingPace => 'Reading pace';

  @override
  String get avgTimePerPage => 'Avg. time per page';

  @override
  String get estimatedBookEnd => 'Estimated book end';

  @override
  String get vsYourAverage => 'vs. your average';

  @override
  String fasterPercent(int percent) {
    return '+$percent% faster';
  }

  @override
  String slowerPercent(int percent) {
    return '$percent% slower';
  }

  @override
  String get withinAverage => 'Within your average';

  @override
  String get sessionInsights => 'Session insights';

  @override
  String get viewFullReport => '✨ View full report';

  @override
  String get paceAndTrends => 'Pace, trends, estimated end and more';

  @override
  String get tryPremium => 'Try';

  @override
  String get shareSession => 'Share session';

  @override
  String get hideSession => 'Hide this session';

  @override
  String get sessionHiddenFromRankings => 'Session hidden from rankings';

  @override
  String get errorHidingSession => 'Error hiding session';

  @override
  String get skip => 'Skip';

  @override
  String nPages(int count) {
    return '$count pages';
  }

  @override
  String get bookCompletedHeader => 'BOOK COMPLETED';

  @override
  String get bookCompletedTitle => 'Book completed!';

  @override
  String get congratsFinished => 'Congratulations, you\'ve finished';

  @override
  String get completed => 'Completed';

  @override
  String get ofReading => 'of reading';

  @override
  String get sessions => 'sessions';

  @override
  String readingDaysCount(int count) {
    return '$count reading days';
  }

  @override
  String get bookReport => 'Book report';

  @override
  String get avgPace => 'Average pace';

  @override
  String get preferredSlot => 'Preferred time slot';

  @override
  String get bestSession => 'Best session';

  @override
  String get readingRegularity => 'Reading regularity';

  @override
  String get morningSlot => 'Morning (6am–12pm)';

  @override
  String get afternoonSlot => 'Afternoon (12pm–6pm)';

  @override
  String get eveningSlot => 'Evening (6pm–10pm)';

  @override
  String get nightSlot => 'Night (10pm–6am)';

  @override
  String get unknownSlot => 'Unknown';

  @override
  String pagesInDuration(int pages, String duration) {
    return '$pages pages in $duration';
  }

  @override
  String daysPerWeek(String count) {
    return '$count d/wk';
  }

  @override
  String get unlockedBadges => 'Unlocked badges';

  @override
  String get share => 'Share';

  @override
  String get backToHome => 'Back to home';

  @override
  String get paceAndSlots => 'Pace, time slots, regularity and more';

  @override
  String get clubSubtitle => 'community';

  @override
  String get readingClubs => 'Reading Clubs';

  @override
  String get readingClub => 'Reading Club';

  @override
  String get myClubs => 'My clubs';

  @override
  String get myGroups => 'My groups';

  @override
  String get discover => 'Discover';

  @override
  String get discoverReadersTitle => 'Discover readers';

  @override
  String get discoverReadersSubtitle => 'Find profiles you\'ll click with';

  @override
  String get createClub => 'Create a Club';

  @override
  String get noGroups => 'No groups';

  @override
  String get createOrJoinGroup => 'Create or join a reading group';

  @override
  String get noPublicGroups => 'No public groups';

  @override
  String get beFirstToCreate => 'Be the first to create a public group!';

  @override
  String get privateTag => 'Private';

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
    return '$count member$_temp0';
  }

  @override
  String byCreator(String name) {
    return 'by $name';
  }

  @override
  String get limitReached => 'Limit reached';

  @override
  String groupLimitMessage(int max) {
    return 'You\'ve reached the limit of $max reading clubs. Upgrade to Premium to join as many as you want!';
  }

  @override
  String get becomePremium => 'Go Premium';

  @override
  String get leaveGroupTitle => 'Leave group?';

  @override
  String get leaveGroupMessage => 'Do you really want to leave this group?';

  @override
  String get leftGroup => 'You left the group';

  @override
  String get groupNotFound => 'Group not found';

  @override
  String get members => 'Members';

  @override
  String get activities => 'Activities';

  @override
  String get activeChallenges => 'Active challenges';

  @override
  String get createChallenge => 'Create a challenge';

  @override
  String get noChallengeActive => 'No active challenge';

  @override
  String get groupActivities => 'Group activities';

  @override
  String get noActivity => 'No activity';

  @override
  String get activitiesWillAppear => 'Member activities will appear here';

  @override
  String readPagesOf(int pages, String title) {
    return 'read $pages pages of \"$title\"';
  }

  @override
  String finishedBook(String title) {
    return 'finished \"$title\" 🎉';
  }

  @override
  String get joinedGroup => 'joined the group';

  @override
  String recommendsBook(String title) {
    return 'recommends \"$title\"';
  }

  @override
  String get unknownActivity => 'unknown activity';

  @override
  String get justNow => 'Just now';

  @override
  String get createGroupTitle => 'Create a group';

  @override
  String get addPhoto => 'Add a photo';

  @override
  String get groupNameRequired => 'Group name *';

  @override
  String get groupNameHint => 'E.g.: Sci-Fi Readers Club';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get descriptionOptional => 'Description (optional)';

  @override
  String get describeGroup => 'Describe your reading group...';

  @override
  String get privateGroup => 'Private group';

  @override
  String get inviteOnly => 'Accessible by invitation only';

  @override
  String get visibleToAll => 'Visible to all users';

  @override
  String get creatorAdminInfo =>
      'As the creator, you will automatically be the group admin and can invite other members.';

  @override
  String get createGroup => 'Create group';

  @override
  String get groupCreated => 'Group created successfully!';

  @override
  String get allFriendsInGroup => 'All your friends are already group members';

  @override
  String get inviteFriend => 'Invite a friend';

  @override
  String invitationSent(String name) {
    return '✅ Invitation sent to $name';
  }

  @override
  String roleUpdated(String name) {
    return '$name\'s role updated';
  }

  @override
  String get removeFromGroupTitle => 'Remove from group?';

  @override
  String removeFromGroupMessage(String name) {
    return 'Do you want to remove $name from the group?';
  }

  @override
  String get removeButton => 'Remove';

  @override
  String memberRemoved(String name) {
    return '$name has been removed from the group';
  }

  @override
  String get demoteToMember => 'Demote to member';

  @override
  String get promoteAdmin => 'Promote to admin';

  @override
  String get removeFromGroup => 'Remove from group';

  @override
  String membersCount(int count) {
    return 'Members ($count)';
  }

  @override
  String get noMembers => 'No members';

  @override
  String get youTag => 'You';

  @override
  String get administrator => 'Administrator';

  @override
  String get memberRole => 'Member';

  @override
  String get photoUpdated => 'Photo updated';

  @override
  String get changesSaved => 'Changes saved';

  @override
  String get deleteGroupTitle => 'Delete group?';

  @override
  String get deleteGroupMessage =>
      'This action is irreversible. All members will be removed and group data will be lost.';

  @override
  String get deleteButton => 'Delete';

  @override
  String get confirmDeleteGroupTitle => 'Confirm deletion';

  @override
  String confirmDeleteGroupMessage(String name) {
    return 'Do you really want to permanently delete \"$name\"?';
  }

  @override
  String get groupDeleted => 'Group deleted';

  @override
  String get currentReading => 'Current Reading';

  @override
  String get noCurrentReading => 'No current book';

  @override
  String get setCurrentReading => 'Set the group\'s current reading';

  @override
  String get inviteMembers => 'Invite members';

  @override
  String get changeImage => 'Change image';

  @override
  String get groupSettings => 'Group settings';

  @override
  String get groupPhoto => 'Group photo';

  @override
  String get information => 'Information';

  @override
  String get description => 'Description';

  @override
  String get visibility => 'Visibility';

  @override
  String get publicGroup => 'Public group';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get manageMembers => 'Manage members';

  @override
  String get manageMembersSubtitle => 'View, invite and manage roles';

  @override
  String get deleteChallengeTitle => 'Delete challenge?';

  @override
  String get deleteChallengeMessage => 'This action is irreversible.';

  @override
  String get challengeDeleted => 'Challenge deleted';

  @override
  String get expired => 'Expired';

  @override
  String daysRemaining(int days) {
    return '${days}d remaining';
  }

  @override
  String hoursRemaining(int hours) {
    return '${hours}h remaining';
  }

  @override
  String minutesRemaining(int minutes) {
    return '${minutes}min remaining';
  }

  @override
  String get readABook => 'Read a book';

  @override
  String pagesToRead(int count) {
    return '$count pages to read';
  }

  @override
  String dailyChallenge(int minutes, int days) {
    return '$minutes min/day for $days days';
  }

  @override
  String get challengeDetail => 'Challenge detail';

  @override
  String get leaveChallenge => 'Leave challenge';

  @override
  String get joinChallenge => 'Join challenge';

  @override
  String get leftChallenge => 'You left the challenge';

  @override
  String get joinedChallenge => 'You joined the challenge!';

  @override
  String participantsCount(int count) {
    return 'Participants ($count)';
  }

  @override
  String get noParticipants => 'No participants';

  @override
  String get challengeCompleted => 'Completed!';

  @override
  String get challengeInProgress => 'In progress...';

  @override
  String progressPages(int progress, int target) {
    return '$progress / $target pages';
  }

  @override
  String progressDays(int progress, int target) {
    return '$progress / $target days';
  }

  @override
  String get myProgress => 'My progress';

  @override
  String get completedTag => 'Completed';

  @override
  String get newChallenge => 'New challenge';

  @override
  String get challengeType => 'Challenge type';

  @override
  String get challengeTitleRequired => 'Challenge title *';

  @override
  String get challengeTitleHint => 'E.g.: Reading marathon';

  @override
  String get titleRequired => 'Title is required';

  @override
  String get startDate => 'Start date';

  @override
  String get startsOn => 'Starts on';

  @override
  String get startsToday => 'Today';

  @override
  String get upcoming => 'Upcoming';

  @override
  String daysUntilStart(int days) {
    return 'In ${days}d';
  }

  @override
  String get challengeStartNotifTitle => 'The challenge starts today!';

  @override
  String get deadline => 'Deadline';

  @override
  String get createChallengeBtn => 'Create challenge';

  @override
  String get challengeCreated => 'Challenge created!';

  @override
  String get pagesType => 'Pages';

  @override
  String get bookType => 'Book';

  @override
  String get dailyType => 'Daily';

  @override
  String get bookToRead => 'Book to read';

  @override
  String get goalLabel => 'Goal';

  @override
  String get pagesCountRequired => 'Number of pages *';

  @override
  String get pagesCountHint => 'E.g.: 200';

  @override
  String get pagesUnit => 'pages';

  @override
  String get required => 'Required';

  @override
  String get invalidNumber => 'Invalid number';

  @override
  String get dailyGoal => 'Daily goal';

  @override
  String get dailyMinutesRequired => 'Reading minutes per day *';

  @override
  String get dailyMinutesHint => 'E.g.: 30';

  @override
  String get minPerDay => 'min/day';

  @override
  String get daysCountRequired => 'Number of days *';

  @override
  String get daysCountHint => 'E.g.: 7';

  @override
  String get daysUnit => 'days';

  @override
  String get oneWeek => '1 wk';

  @override
  String get twoWeeks => '2 wks';

  @override
  String get oneMonth => '1 month';

  @override
  String get expiresOn => 'Expires on';

  @override
  String get chooseBook => 'Choose a book';

  @override
  String get searchBookHint => 'Search a book...';

  @override
  String get noResult => 'No result';

  @override
  String get selectBookPrompt => 'Please select a book';

  @override
  String readBookTitle(String title) {
    return 'Read \"$title\"';
  }

  @override
  String get privateProfileLabel => 'Private profile';

  @override
  String privateProfileMessage(String name) {
    return 'This profile is private. Add $name as a friend to see their stats.';
  }

  @override
  String get books => 'Books';

  @override
  String get viewFullProfile => 'View full profile';

  @override
  String get followLabel => 'Add friend';

  @override
  String get pagesLabel => 'Pages';

  @override
  String get readingLabel => 'Reading';

  @override
  String get flowLabel => 'Flow';

  @override
  String get recentActivity => 'Recent activity';

  @override
  String get noRecentActivity => 'No recent activity';

  @override
  String get theirBadges => 'Their badges';

  @override
  String get theirBooks => 'Their books';

  @override
  String get finishedBooksSection => 'Finished';

  @override
  String get noBooksYet => 'No books yet';

  @override
  String get removeFriend => 'Remove friend';

  @override
  String get cancelRequest => 'Cancel request';

  @override
  String get addFriend => 'Add friend';

  @override
  String get removeFriendTitle => 'Remove this friend?';

  @override
  String removeFriendMessage(String name) {
    return 'Do you want to remove $name from your friends?';
  }

  @override
  String get requestSent => 'Request sent';

  @override
  String get requestCancelled => 'Request cancelled';

  @override
  String get friendRemoved => 'Friend removed';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String daysAgo(int days) {
    return '$days days ago';
  }

  @override
  String get myFriends => 'My friends';

  @override
  String get findFriends => 'Find friends';

  @override
  String get retry => 'Retry';

  @override
  String get noFriendFound => 'No friend found';

  @override
  String get addFriendsToSeeActivityMessage =>
      'Add friends to see their activity!';

  @override
  String get friendRemovedSnack => 'Friend removed';

  @override
  String cannotRemoveFriend(String error) {
    return 'Cannot remove this friend: $error';
  }

  @override
  String get searchLabel => 'Search';

  @override
  String get friends => 'Friends';

  @override
  String get groups => 'Groups';

  @override
  String get searchByName => 'Search by name';

  @override
  String get groupName => 'Group name';

  @override
  String get inviteToRead => 'Invite your friends to read';

  @override
  String get shareWhatYouRead => 'Share what you\'re reading right now';

  @override
  String get typeMin2Chars => 'Type at least 2 characters to search';

  @override
  String get invitationSentShort => 'Invitation sent';

  @override
  String get cannotAddFriend => 'Cannot add this friend';

  @override
  String get cannotCancelRequest => 'Cannot cancel request';

  @override
  String relationAlreadyExists(String status) {
    return 'Relation already $status';
  }

  @override
  String get invalidUser => 'Invalid user';

  @override
  String get connectToAddFriend => 'Sign in to add a friend';

  @override
  String get errorDuringSearch => 'Error during search';

  @override
  String get firstSessionBravo => 'Well done on your first\nreading session!';

  @override
  String get friendsReadToo =>
      'Your friends read too.\nAdd them to see their activity!';

  @override
  String get findMyFriends => 'Find my friends';

  @override
  String get searchingContacts => 'Searching for your friends...';

  @override
  String get noContactOnLexDay => 'None of your contacts use LexDay yet';

  @override
  String friendsFoundOnLexDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$count friend$_temp0 found on LexDay';
  }

  @override
  String get inviteFriendsToJoin => 'Invite your friends to join LexDay!';

  @override
  String get sent => 'Sent';

  @override
  String get contactsAccessDenied => 'Contacts access denied';

  @override
  String get cannotAccessContacts => 'Cannot access contacts';

  @override
  String get authorizeContactsSettings =>
      'To find your friends, allow access to contacts in Settings.';

  @override
  String get errorOccurredRetryLater => 'An error occurred. Try again later.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get findContactsFriends => 'Find friends';

  @override
  String get searchingYourContacts => 'Searching your contacts...';

  @override
  String get noContactFound => 'No contact found';

  @override
  String get contactsNotOnLexDay =>
      'Your contacts don\'t seem to use LexDay yet.';

  @override
  String get alreadyOnLexDay => 'Already on LexDay';

  @override
  String get inviteToLexDay => 'Invite to LexDay';

  @override
  String get invited => 'Invited';

  @override
  String get invite => 'Invite';

  @override
  String get authorizeContacts =>
      'To find your friends, allow access to your contacts.';

  @override
  String get cannotAccessContactsRetry =>
      'Cannot access your contacts. Try again later.';

  @override
  String get badgeUnlockedByFriend => 'unlocked a badge';

  @override
  String get timeAgoRecently => 'Recently';

  @override
  String get onboardingAddBookTitle => 'What book are you reading right now?';

  @override
  String get onboardingAddBookSubtitle =>
      'Scan its cover or search by title to get started';

  @override
  String get onboardingSearchHint => 'Title or author...';

  @override
  String get onboardingBooksAddedHeader => 'Books added';

  @override
  String onboardingBooksAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$count book$_temp0 added';
  }

  @override
  String get feedFindFriendsTitle => 'Read with your friends!';

  @override
  String get feedFindFriendsSubtitle =>
      'Add friends to discover what they read\nand share your sessions with them';

  @override
  String get feedEmptyTitle => 'Your feed is empty';

  @override
  String get feedEmptySubtitle => 'Invite friends to fill it!';

  @override
  String get feedOrSearchFriends => 'Or look for friends on LexDay';

  @override
  String get feedShareLink => 'Share the link';

  @override
  String get feedPeopleYouMayKnow => 'People you may know';

  @override
  String get feedRequestPending => 'Pending';

  @override
  String get feedReadersToDiscover => 'Readers to discover';

  @override
  String get feedTrendingBooksTitle => 'Top books right now';

  @override
  String get feedListsCuratedBy => 'Curated picks by lexday';

  @override
  String get feedSeeAllArrow => 'See all →';

  @override
  String get feedSeeAllListsArrow => 'See all\nlists →';

  @override
  String get feedDiscoverCommunity => 'Discover the community';

  @override
  String get feedActiveReadersTitle => 'Currently reading';

  @override
  String get feedLiveBadge => 'LIVE';

  @override
  String feedSinceMinutes(int minutes) {
    return 'For $minutes min';
  }

  @override
  String feedSinceHours(int hours) {
    return 'For ${hours}h';
  }

  @override
  String feedPageOfTotal(int current, int total) {
    return 'Page $current / $total';
  }

  @override
  String get feedBookFinishedShout => 'BOOK FINISHED';

  @override
  String get statsPeriodAllTime => 'All time';

  @override
  String get statsHeroWeekEyebrow => 'YOUR WEEK';

  @override
  String get statsHeroMonthEyebrow => 'YOUR MONTH';

  @override
  String get statsHeroYearEyebrow => 'YOUR YEAR IN READING';

  @override
  String get statsHeroAllTimeEyebrow => 'YOUR LIBRARY';

  @override
  String get statsHeroWeekSubtitle => 'pages this week';

  @override
  String get statsHeroMonthSubtitle => 'pages this month';

  @override
  String get statsHeroYearSubtitle => 'pages since January';

  @override
  String get statsHeroAllTimeSubtitle => 'pages since your first session';

  @override
  String get statsHeadlineDefault => 'Your reading, month after month';

  @override
  String statsHeadlinePeakMonth(String month) {
    return '$month is still your busiest month';
  }

  @override
  String get statsHeadlineLibrary => 'What makes up your library';

  @override
  String statsHeadlineTopGenre(String genre) {
    return '$genre is still your compass';
  }

  @override
  String get statsNoDataYet => 'No data yet';

  @override
  String get statsGenreOne => 'GENRE';

  @override
  String get statsGenreMany => 'GENRES';

  @override
  String get statsYourBadges => 'Your badges';

  @override
  String get statsNoBadgeUnlocked => 'No badges unlocked yet';

  @override
  String get statsPersonalRecords => 'Personal records';

  @override
  String get statsRecordLongestSession => 'Longest session';

  @override
  String get statsRecordBestFlow => 'Best flow';

  @override
  String get statsRecordPagesRead => 'Pages read';

  @override
  String get statsRecordBooksFinished => 'Books finished';

  @override
  String get statsRecordSessions => 'Sessions';

  @override
  String get statsRecordReadingHours => 'Reading hours';

  @override
  String statsDaysShort(int days) {
    return '${days}d';
  }

  @override
  String get statsSlotMorning => 'Morning';

  @override
  String get statsSlotNoon => 'Noon';

  @override
  String get statsSlotEvening => 'Evening';

  @override
  String get statsSlotNight => 'Night';

  @override
  String get purchasePending =>
      'Purchase not confirmed yet. If you were charged, your Premium access will activate once the store confirms it — you can also tap \"Restore purchases\".';

  @override
  String get purchaseFailed =>
      'The purchase could not be completed. Check your connection and payment method, then try again.';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get shareInviteToLexDay =>
      'Join me on LexDay to track our reading together! Download the app: https://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String get friendRequests => 'Friend requests';

  @override
  String get cannotGetRequests => 'Cannot get requests';

  @override
  String get friendAdded => 'Friend added';

  @override
  String get requestDeclined => 'Request declined';

  @override
  String get actionImpossible => 'Action impossible';

  @override
  String get noRequest => 'No requests';

  @override
  String get museGreeting =>
      'Hi, I\'m Muse, your reading advisor. What would you like to read?';

  @override
  String get museRecommendNovel => 'Recommend me a novel';

  @override
  String get museSimilarBook => 'A book similar to my last one';

  @override
  String get museClassic => 'A classic to discover';

  @override
  String get museGiftChip => '🎁 A book to gift';

  @override
  String get museFollowLessKnown => 'Less well-known picks';

  @override
  String get museFollowShorter => 'Shorter, under 250 pages';

  @override
  String get museAlreadyRead => 'Already read';

  @override
  String get museNotForMe => 'Not for me';

  @override
  String get museFeedbackNoted => 'Noted, I won\'t suggest it again.';

  @override
  String get museFollowSameAuthor => 'Another book by the same author';

  @override
  String museStarterAfterReading(String title) {
    return 'I\'m reading “$title”, what should I read next?';
  }

  @override
  String museStarterLikeFinished(String title) {
    return 'Something in the spirit of “$title”';
  }

  @override
  String get recoLimitedHint =>
      'Your free AI recommendations for this month are used up: here are the latest ones.';

  @override
  String get museGiftPrefill => 'Which book could I gift to ';

  @override
  String get museAssistantLabel => 'Literary assistant';

  @override
  String get museHeroSubtitle => 'A book, a question, a craving…';

  @override
  String get museComposerHint => 'What are you looking for today?';

  @override
  String get museComposerSubhint => 'Title, author, question…';

  @override
  String get museModeChat => 'Chat';

  @override
  String get museModeSearch => 'Find a book';

  @override
  String get museChipFavorite => 'Current favorite';

  @override
  String get museFavoritePrompt => 'What\'s your current favorite read?';

  @override
  String get museSectionRecent => 'Recent';

  @override
  String get museSectionConversations => 'Conversations';

  @override
  String get museSeeAll => 'See all';

  @override
  String get museContinueConversation => 'Continue conversation';

  @override
  String museSearchPrefix(String query) {
    return 'I\'m looking for a book: $query';
  }

  @override
  String freeMessagesUsed(int max) {
    return 'You\'ve used your $max free messages this month';
  }

  @override
  String get subscribeForUnlimited =>
      'Subscribe to chat with Muse without limits!';

  @override
  String get discoverSubscription => 'Discover subscription';

  @override
  String get askRecommendation => 'Ask for a recommendation...';

  @override
  String cannotLoadBook(String error) {
    return 'Cannot load book: $error';
  }

  @override
  String get inBookstore => 'In bookstore';

  @override
  String get findNearMe => 'Find near me';

  @override
  String get enableLocationSettings => 'Enable location in Settings';

  @override
  String get locationAccessRequired => 'Location access required';

  @override
  String get addToList => 'Add to a list';

  @override
  String get addToThisList => 'Add to the list';

  @override
  String get addToMyLibrary => 'Add to my library';

  @override
  String get seeAllAuthorBooks => 'See all their books';

  @override
  String get noPersonalList => 'No personal list.';

  @override
  String get createNewList => 'Create a new list';

  @override
  String addedToList(String title) {
    return 'Added to \"$title\"';
  }

  @override
  String get deleteConversation => 'Delete conversation';

  @override
  String get deleteConversationConfirm =>
      'Are you sure you want to delete this conversation?';

  @override
  String get unlimitedChatbot => 'Unlimited chatbot use, subscribe';

  @override
  String messagesUsedCount(int used, int max) {
    return '$used/$max messages used this month';
  }

  @override
  String get noConversation => 'No conversations';

  @override
  String get startConversationMuse =>
      'Start a conversation with Muse to get personalized book recommendations.';

  @override
  String get newConversation => 'New conversation';

  @override
  String get readingLists => 'Reading lists';

  @override
  String nBooks(int count) {
    return '$count books';
  }

  @override
  String nReaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$count reader$_temp0';
  }

  @override
  String nRead(int read, int total) {
    return '$read/$total read';
  }

  @override
  String get deleteListTitle => 'Delete this list?';

  @override
  String deleteListMessage(String title) {
    return 'The list \"$title\" will be permanently deleted.';
  }

  @override
  String get editButton => 'Edit';

  @override
  String get addBookToList => 'Add a book';

  @override
  String get noBooksInList => 'No books in this list';

  @override
  String get addBooksFromLibrary =>
      'Add books from your library or by searching for a title.';

  @override
  String get removeBookTitle => 'Remove this book?';

  @override
  String removeBookMessage(String title) {
    return 'Remove \"$title\" from this list?';
  }

  @override
  String get removeFromLibraryTitle => 'Remove from my library?';

  @override
  String removeFromLibraryMessage(String title) {
    return 'Permanently remove \"$title\" from your library?';
  }

  @override
  String get removeFromLibraryAction => 'Remove';

  @override
  String get bookRemovedFromLibrary => 'Book removed from your library';

  @override
  String get myListsSection => 'My lists';

  @override
  String get savedLists => 'Saved lists';

  @override
  String get noList => 'No lists';

  @override
  String get createListCta =>
      'Create your own reading list or discover our curated selections.';

  @override
  String get createList => 'Create a list';

  @override
  String listLimitMessage(int max) {
    return 'You\'ve reached the limit of $max reading lists. Upgrade to Premium to create as many as you want!';
  }

  @override
  String get ok => 'OK';

  @override
  String get goPremium => 'Go Premium';

  @override
  String get editList => 'Edit list';

  @override
  String get newList => 'New list';

  @override
  String get listName => 'List name';

  @override
  String get listNameHint => 'E.g.: Books to read this summer';

  @override
  String get iconLabel => 'Icon';

  @override
  String get colorLabel => 'Color';

  @override
  String get createListBtn => 'Create list';

  @override
  String get defaultListName => 'My list';

  @override
  String get publicList => 'Public list';

  @override
  String get privateList => 'Private list';

  @override
  String get publicListDescription => 'Visible to your friends on your profile';

  @override
  String get privateListDescription => 'Visible only to you';

  @override
  String get listShareMakePublicTitle => 'Make this list public?';

  @override
  String listShareMakePublicMessage(String title) {
    return 'To share \"$title\", the list must be public. Anyone with the link will be able to see it.';
  }

  @override
  String get makePublicButton => 'Make public';

  @override
  String get listShareLinkOption => 'Share the link';

  @override
  String get listShareLinkSubtitle => 'Web page viewable without the app';

  @override
  String get listShareImageOption => 'Share as an image';

  @override
  String get listShareImageSubtitle => 'A card for Instagram or TikTok';

  @override
  String listShareText(String title, String url) {
    return '📚 My list \"$title\" on LexDay:\n$url';
  }

  @override
  String listByOwner(String name) {
    return '$name\'s list';
  }

  @override
  String get addBooksTitle => 'Add books';

  @override
  String get myLibraryTab => 'My library';

  @override
  String get searchTab => 'Search';

  @override
  String get emptyLibrary => 'Empty library';

  @override
  String get useSearchTab => 'Use the Search tab to find and add books.';

  @override
  String get filterLibrary => 'Filter my library...';

  @override
  String get searchTitleAuthor => 'Search a title or author...';

  @override
  String get tryMoreSpecific => 'Try a more specific title';

  @override
  String get searchByTitleAuthor => 'Search a book by title or author';

  @override
  String get themePickerTitle => 'Color theme';

  @override
  String get themePickerSubtitle =>
      'Customize the app colors. Sage is the default theme, others are available with Premium.';

  @override
  String get themePickerSettingsLabel => 'Color theme';

  @override
  String get noReadingSession => 'No reading session';

  @override
  String get startSessionPrompt => 'Start a session to begin!';

  @override
  String get unknownBook => 'Unknown book';

  @override
  String get inProgressTag => 'In progress';

  @override
  String nPagesRead(int count) {
    return '$count pages';
  }

  @override
  String get thisWeek => 'This week';

  @override
  String get thisMonth => 'This month';

  @override
  String get sessionTag => 'SESSION';

  @override
  String get makeVisible => 'Make visible';

  @override
  String get hideSessionBtn => 'Hide session';

  @override
  String get sessionHiddenInfo => 'Session hidden from rankings and feed';

  @override
  String get bookProgression => 'Book progression';

  @override
  String get durationLabel => 'duration';

  @override
  String get pagesReadLabel => 'pages read';

  @override
  String get paceLabel => 'pace';

  @override
  String get sessionProgression => 'Session progression';

  @override
  String plusPages(int count) {
    return '+$count pages';
  }

  @override
  String get startLabel => 'Start';

  @override
  String get endLabel => 'End';

  @override
  String get timeline => 'Timeline';

  @override
  String get sessionStart => 'session start';

  @override
  String ofReadingDuration(String duration) {
    return '$duration of reading';
  }

  @override
  String get sessionEnd => 'session end';

  @override
  String get unlockInsights => '✨ Unlock your insights';

  @override
  String get deleteSessionTitle => 'Delete session';

  @override
  String get deleteSessionMessage =>
      'Do you really want to delete this reading session? This action is irreversible.';

  @override
  String get sessionVisible => 'Session visible in rankings';

  @override
  String get errorModifying => 'Error modifying';

  @override
  String get sessionTooLongBanner =>
      'This session is over 6h long: it won\'t count toward your streak or badges, but it stays on this book. Try wrapping up your sessions sooner next time.';

  @override
  String get sessionTooFastBanner =>
      'This session\'s pace looks too fast to count toward your stats. It stays on this book.';

  @override
  String get surpriseSessionBanner => 'Perfect session — today\'s little bonus';

  @override
  String get errorDeleting => 'Error deleting';

  @override
  String get endSessionError =>
      'Couldn\'t end the session right now. Please try again in a moment.';

  @override
  String get loadingError => 'Loading error';

  @override
  String get pagesReadByMonth => 'Pages read by month';

  @override
  String get genreDistribution => 'Genre distribution';

  @override
  String get whenDoYouRead => 'When do you read';

  @override
  String get favoriteSchedules => 'Your favorite reading times of the week';

  @override
  String get yourGoals => 'Your goals';

  @override
  String get noGoalDefined => 'No goal defined';

  @override
  String get defineGoals => 'Define your goals';

  @override
  String get notifications => 'Notifications';

  @override
  String get readingReminders => 'Reading reminders';

  @override
  String get remindersDescription =>
      'Stay motivated with daily reminders to maintain your reading flow.';

  @override
  String get enableNotifications => 'Enable notifications';

  @override
  String get receiveDailyReminders => 'Receive daily reminders';

  @override
  String get reminderDays => 'Reminder days';

  @override
  String get whichDays => 'Which days do you want to be notified?';

  @override
  String get reminderTime => 'Reminder time';

  @override
  String get whenReminder => 'When do you want to receive the reminder?';

  @override
  String get aboutNotifications => 'About notifications';

  @override
  String get notificationInfo =>
      'You will receive a notification on selected days to remind you to read and maintain your flow.';

  @override
  String get notificationCenter => 'Notification center';

  @override
  String get notificationCenterDescription =>
      'Manage your notification preferences.';

  @override
  String get friendRequestNotifications => 'Friend requests';

  @override
  String get friendRequestNotificationsDesc =>
      'Get notified of new friend requests';

  @override
  String get emailSection => 'Emails';

  @override
  String get emailSectionDescription =>
      'Choose which notifications you want to receive by email.';

  @override
  String get friendRequestEmail => 'Friend requests by email';

  @override
  String get friendRequestEmailDesc =>
      'Receive an email when someone sends you a friend request';

  @override
  String get commentEmail => 'Comments by email';

  @override
  String get commentEmailDesc =>
      'Receive an email when someone comments on one of your reading sessions';

  @override
  String get pushSection => 'Push notifications';

  @override
  String get pushSectionDescription => 'Notifications on your device.';

  @override
  String get settingsSaved => 'Preferences saved';

  @override
  String get myGoals => 'My goals';

  @override
  String get goalsDescription =>
      'Customize your goals to stay motivated and track your progress.';

  @override
  String get goalsSaved => 'Goals saved!';

  @override
  String get freeGoal => 'Free goal';

  @override
  String get selectedGoals => '💡 Selected goals';

  @override
  String get goalPrefix => 'Goal:';

  @override
  String get saveMyGoals => 'Save my goals';

  @override
  String get goalsModifiable => 'You can change your goals at any time';

  @override
  String get upgradeToLabel => 'Upgrade to';

  @override
  String get lexdayPremium => 'LexDay Premium';

  @override
  String get unlockPotential => 'Unlock the full potential of your reading';

  @override
  String get whatPremiumUnlocks => 'What Premium unlocks';

  @override
  String get seeLess => 'See less';

  @override
  String moreFeatures(int count) {
    return '+$count features';
  }

  @override
  String get choosePlan => 'Choose a plan';

  @override
  String get cannotLoadOffers => 'Cannot load offers';

  @override
  String get startFreeTrial => 'Start free trial';

  @override
  String get subscribe => 'Subscribe';

  @override
  String get freeTrialInfo =>
      '7-day free trial. No immediate payment.\nCancel anytime.';

  @override
  String get monthlyBillingInfo => 'Billed monthly. Cancel anytime.';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get termsOfUse => 'Terms of use';

  @override
  String get welcomePremium => 'Welcome to LexDay Premium!';

  @override
  String get subscriptionRestored => 'Subscription restored!';

  @override
  String get noSubscriptionFound => 'No subscription found';

  @override
  String get featureHeader => 'FEATURE';

  @override
  String get freeHeader => 'FREE';

  @override
  String get premiumHeader => 'PREMIUM';

  @override
  String get alreadyFree => 'ALREADY INCLUDED FOR FREE';

  @override
  String get annual => 'Annual';

  @override
  String get monthly => 'Monthly';

  @override
  String get yourReadingFlow => 'Your reading flow';

  @override
  String consecutiveDaysActive(int days) {
    return '$days consecutive days, active';
  }

  @override
  String get daysLabel => 'days';

  @override
  String get currentFlow => 'Current flow';

  @override
  String get totalDays => 'total days';

  @override
  String get recordDays => 'record days';

  @override
  String get flowFreeze => 'Flow Freeze';

  @override
  String get autoFreezeActive => 'Auto-freeze active';

  @override
  String get protect => 'Protect';

  @override
  String get unlimited => 'Unlimited';

  @override
  String freezesAvailable(int count) {
    return '$count/2 available';
  }

  @override
  String get exhausted => 'Exhausted';

  @override
  String get premiumAutoFreezes =>
      'Go Premium for unlimited auto-freezes and manual freeze.';

  @override
  String get useFreezeTitle => 'Use freeze?';

  @override
  String get useFreezeMessage =>
      'This will protect your flow for yesterday using a manual freeze.';

  @override
  String get flowHistory => 'Flow history';

  @override
  String get flowHistoryDescription =>
      'Browse your full reading history month by month';

  @override
  String get unlockWithPremium => 'Unlock with Premium';

  @override
  String beatPercentile(int percentile) {
    return 'You beat $percentile% of regular readers.';
  }

  @override
  String get bravoExcl => 'Bravo! ';

  @override
  String get keepReadingTomorrow =>
      'Keep reading tomorrow to maintain your flow!';

  @override
  String get iAcceptThe => 'I accept the ';

  @override
  String get termsOfUseLink => 'Terms of Use';

  @override
  String get ofLexDay => ' of LexDay';

  @override
  String readingNow(String label) {
    return 'Reading · $label';
  }

  @override
  String get amazon => 'Amazon';

  @override
  String get libraryTitle => 'Library';

  @override
  String get librarySubtitle => 'your collection';

  @override
  String get filterAll => 'All';

  @override
  String get filterReading => 'Reading';

  @override
  String get filterRead => 'Read';

  @override
  String get filterMyLists => 'My lists';

  @override
  String get seeAll => 'See all';

  @override
  String get currentlyReading => 'Currently reading';

  @override
  String get readBooks => 'Read';

  @override
  String get noCurrentlyReading => 'No books currently reading';

  @override
  String get noReadBooks => 'No books read';

  @override
  String get allReadingBooks => 'Currently reading';

  @override
  String get allFinishedBooks => 'Finished books';

  @override
  String get newSessionSubtitle => 'NEW SESSION';

  @override
  String get startSessionTitle => 'Start';

  @override
  String get startFromBeginning => 'Start from the beginning';

  @override
  String addBookManuallyCta(String query) {
    return 'Add \"$query\" manually';
  }

  @override
  String get titleAuthorRequired => 'Title and author are required';

  @override
  String get cameraPermissionDenied => 'Camera access denied';

  @override
  String get cameraPermissionHint =>
      'Allow camera access in Settings to scan, or search for the book by title.';

  @override
  String get searchByTitleButton => 'Search by title';

  @override
  String get scanBookCta => 'Scan a book';

  @override
  String get endActiveSessionCta => 'End the session in progress';

  @override
  String get referralSection => 'Referrals';

  @override
  String get referralInvite => 'Invite a friend · 14 days free';

  @override
  String get whatPageAreYouAt => 'WHAT PAGE ARE YOU AT?';

  @override
  String get scanPageBtn => 'Scan page';

  @override
  String get galleryPageBtn => 'Gallery';

  @override
  String get launchSessionBtn => 'Launch session';

  @override
  String continueFromPage(int page) {
    return 'Continue from page $page';
  }

  @override
  String lastSessionPage(int page) {
    return 'Last session — page $page';
  }

  @override
  String pagesProgress(int current, int total) {
    return '$current / $total pages';
  }

  @override
  String get noPreviousSession => 'First session';

  @override
  String sharedByUser(String name) {
    return 'Shared by $name';
  }

  @override
  String get sessionAnnotations => 'Session annotations';

  @override
  String get annotateButton => 'Annotate';

  @override
  String get comments => 'Comments';

  @override
  String get writeComment => 'Write a comment...';

  @override
  String get commentBeingValidated => 'Comment being validated...';

  @override
  String get commentPending => 'Pending';

  @override
  String get noCommentsYet => 'No comments yet';

  @override
  String get beFirstToComment => 'Be the first to comment!';

  @override
  String get replyAction => 'Reply';

  @override
  String replyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get send => 'Send';

  @override
  String get reactionPremiumOnly => 'Reaction reserved for Premium members';

  @override
  String get nearbyBookstores => 'Nearby Bookstores';

  @override
  String get noBookstoresFound => 'No bookstores found nearby';

  @override
  String get bookstoresLoadError =>
      'Couldn\'t load bookstores. Check your connection and try again.';

  @override
  String get openNow => 'Open';

  @override
  String get closed => 'Closed';

  @override
  String get navigate => 'Navigate';

  @override
  String get searchingBookstores => 'Searching for bookstores...';

  @override
  String get loadMoreBookstores => 'Show more bookstores';

  @override
  String get offlineBanner => 'Offline — sessions will sync automatically';

  @override
  String get updateAvailableBanner => 'A new version of LexDay is available';

  @override
  String get updateAvailableAction => 'Update';

  @override
  String get sessionSavedOffline =>
      'Session saved offline. It will sync when you reconnect.';

  @override
  String offlineSyncSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions synced',
      one: '1 session synced',
    );
    return '$_temp0';
  }

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get newNotifications => 'New';

  @override
  String get recentNotifications => 'Recent';

  @override
  String get noNotifications => 'No notifications';

  @override
  String get noNotificationsDesc =>
      'You\'ll be notified of likes, comments and friend requests';

  @override
  String get notifTypeFriends => 'Friends';

  @override
  String get notifTypeLike => 'Like';

  @override
  String get notifTypeComment => 'Comment';

  @override
  String get notifTypeClub => 'Club';

  @override
  String get accept => 'Accept';

  @override
  String get ignore => 'Ignore';

  @override
  String sentYouFriendRequest(String name) {
    return '$name sent you a friend request';
  }

  @override
  String sentGroupJoinRequest(String name, String groupName) {
    return '$name wants to join $groupName';
  }

  @override
  String likedYourReading(String name, String bookTitle) {
    return '$name liked your reading of $bookTitle';
  }

  @override
  String commentedYourReading(String name, String bookTitle) {
    return '$name commented on your reading of $bookTitle';
  }

  @override
  String repliedYourComment(String name, String bookTitle) {
    return '$name replied to your comment on $bookTitle';
  }

  @override
  String get prizeSelections => 'LexDay Selections';

  @override
  String get prizeSelectionsSubtitle => 'Official literary prizes';

  @override
  String get officialLexDay => 'Official LexDay';

  @override
  String get bookSummary => 'Book summary';

  @override
  String get noDescriptionAvailable => 'No summary available for this book.';

  @override
  String get buyOnAmazon => 'Buy on Amazon';

  @override
  String get amazonAffiliateDisclosure =>
      'As an Amazon Associate I earn from qualifying purchases.';

  @override
  String get requestToJoin => 'Request to join';

  @override
  String get joinRequestSent => 'Request sent!';

  @override
  String get joinRequestPending => 'Request pending…';

  @override
  String get joinRequestCancelled => 'Request cancelled';

  @override
  String joinRequestAccepted(String name) {
    return '$name has been accepted into the club';
  }

  @override
  String joinRequestRejected(String name) {
    return '$name\'s request rejected';
  }

  @override
  String pendingJoinRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending requests',
      one: '1 pending request',
    );
    return '$_temp0';
  }

  @override
  String get reject => 'Reject';

  @override
  String get readingForLabel => 'I\'M READING FOR';

  @override
  String get readingForJustMe => 'Myself';

  @override
  String get readingForDaughter => 'My daughter';

  @override
  String get readingForSon => 'My son';

  @override
  String get readingForFriend => 'A friend';

  @override
  String get readingForGrandmother => 'My grandmother';

  @override
  String get readingForGrandfather => 'My grandfather';

  @override
  String get readingForPartner => 'My partner';

  @override
  String get readingForFather => 'My father';

  @override
  String get readingForMother => 'My mother';

  @override
  String get readingForOther => 'Other';

  @override
  String get readingForAddPrompt => 'Read for someone?';

  @override
  String readingForDisplay(String person) {
    return 'Read for $person';
  }

  @override
  String readWithDisplay(String person) {
    return 'Read with $person';
  }

  @override
  String get readingForStatsTitle => 'Shared readings';

  @override
  String get readingForStatsSubtitle =>
      'Time spent reading for your loved ones';

  @override
  String readingForNoStats(String person) {
    return 'You don\'\'t have any reading sessions for $person yet';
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
  String get refreshCovers => 'Refresh book covers';

  @override
  String get refreshingCovers => 'Refreshing covers…';

  @override
  String coversRefreshed(int count) {
    return '$count cover(s) updated';
  }

  @override
  String get coversUpToDate => 'All covers are already up to date';

  @override
  String get friendsLabel => 'Friends';

  @override
  String get kindleLoginTitle => 'Kindle Connection';

  @override
  String get kindleTrustBanner =>
      'Direct connection to Amazon. Your credentials never pass through LexDay.';

  @override
  String kindleBooksFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'books found',
      one: 'book found',
    );
    return '$_temp0';
  }

  @override
  String get kindleStepLibrary => 'Books';

  @override
  String get kindleStepInsights => 'Stats';

  @override
  String get kindleStepImport => 'Import';

  @override
  String get kindlePhaseLoginTitle => 'Sign in to Amazon';

  @override
  String get kindlePhaseLoginSubtitle =>
      'Your credentials stay on Amazon.\nWe never have access to them.';

  @override
  String get kindlePhaseConnectingTitle => 'Connected!';

  @override
  String get kindlePhaseConnectingSubtitle => 'Redirecting to your library…';

  @override
  String get kindlePhaseLibraryTitle => 'Fetching your books…';

  @override
  String get kindlePhaseLibrarySubtitle => 'Browsing your Kindle library.';

  @override
  String get kindlePhaseInsightsTitle => 'Analyzing your reading…';

  @override
  String get kindlePhaseInsightsSubtitle =>
      'Retrieving your reading statistics.';

  @override
  String get kindlePhaseImportingTitle => 'Importing…';

  @override
  String get kindlePhaseImportingSubtitle =>
      'Your books are being added to your LexDay library.';

  @override
  String get kindlePhaseDoneTitle => 'All set!';

  @override
  String get kindlePhaseDoneSubtitle => 'Your Kindle library is synced.';

  @override
  String get kindleOnboardingTitle => 'Connect your Kindle';

  @override
  String get kindleOnboardingSubtitle =>
      'Automatically import your Kindle library.\nYour credentials stay on Amazon,\nwe never have access to them.';

  @override
  String get kindleOnboardingButton => 'Connect my Kindle';

  @override
  String get kindleOnboardingSkip => 'Skip this step';

  @override
  String get kindlePhaseErrorTitle => 'Sync took too long';

  @override
  String get kindlePhaseErrorSubtitle =>
      'Amazon didn\'t respond in time.\nYou can try again — it usually takes just a few seconds.';

  @override
  String get kindleRetryButton => 'Try again';

  @override
  String get kindleReviewTitle => 'Pick your books';

  @override
  String get kindleReviewSubtitle =>
      'Uncheck the ones you don\'t want in your LexDay library.';

  @override
  String get kindleReviewSelectAll => 'Select all';

  @override
  String get kindleReviewDeselectAll => 'Deselect all';

  @override
  String kindleReviewSelectedCount(int selected, int total) {
    return '$selected/$total selected';
  }

  @override
  String kindleReviewImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count books',
      one: 'Import 1 book',
      zero: 'No book to import',
    );
    return '$_temp0';
  }

  @override
  String get kindleReviewStatusReading => 'Reading';

  @override
  String get kindleReviewStatusFinished => 'Finished';

  @override
  String get kindleReviewStatusToRead => 'To read';

  @override
  String get premiumFeature => 'Premium Feature';

  @override
  String get unlockFeatureWith => 'Unlock with Premium';

  @override
  String get premiumUpsellCta => 'Discover Premium';

  @override
  String get billingIssueTitle => 'Billing issue';

  @override
  String get billingIssueSubtitle => 'Check your payment method to continue';

  @override
  String savingsPercent(int percent) {
    return 'Save $percent%';
  }

  @override
  String get trialBadge => '7 days free';

  @override
  String get perMonth => '/month';

  @override
  String thenPerYear(String price) {
    return 'then $price/year';
  }

  @override
  String get noCommitment => 'No commitment';

  @override
  String get recommended => '✦ Recommended';

  @override
  String get freeIncludedSessions => 'Unlimited sessions';

  @override
  String get freeIncludedLibrary => 'Unlimited library';

  @override
  String get freeIncludedStats => 'Full reading stats & insights';

  @override
  String get freeIncludedFeed => 'Social feed';

  @override
  String get freeIncludedGoals => 'Goals & basic badges';

  @override
  String get freeIncludedWrapped => 'Monthly & yearly wrapped';

  @override
  String get freeIncludedWidget => 'iOS Widget';

  @override
  String get fabTooltip => 'Start a reading session';

  @override
  String get shareMySession => 'Share my session';

  @override
  String get saveImage => 'Save image';

  @override
  String get imageSaved => 'Image saved';

  @override
  String get staleSessionModalTitle => 'Session in progress';

  @override
  String get staleSessionModalBody =>
      'You have an active reading session. Are you done reading?';

  @override
  String get staleSessionFinishButton => 'Finish';

  @override
  String get staleSessionContinueButton => 'Continue';

  @override
  String get staleSessionNotifTitle => 'Reading session in progress';

  @override
  String get staleSessionNotifBody =>
      'You left a reading session open. Are you done?';

  @override
  String wrappedBannerTitle(String month) {
    return 'Your $month Wrapped is here!';
  }

  @override
  String get wrappedBannerSubtitle => 'Dive into your month in numbers';

  @override
  String get wrappedBannerDismiss => 'Close';

  @override
  String get groupLibrary => 'Library';

  @override
  String get groupLibrarySubtitle => 'Club reading lists';

  @override
  String get groupLibraryEmpty => 'No lists yet';

  @override
  String get groupLibraryEmptyHint =>
      'Create a first list to share what the club is reading.';

  @override
  String get groupLibraryViewAll => 'View all';

  @override
  String get groupLibraryNewList => 'New list';

  @override
  String get groupLibraryListTitle => 'List name';

  @override
  String get groupLibraryListTitlePlaceholder => 'e.g. Summer reads';

  @override
  String get groupLibraryListDescription => 'Description (optional)';

  @override
  String get groupLibraryListDescriptionPlaceholder =>
      'What\'s this list about?';

  @override
  String get groupLibraryCreateList => 'Create list';

  @override
  String get groupLibraryDeleteList => 'Delete list';

  @override
  String groupLibraryDeleteListConfirm(String title) {
    return 'Delete \"$title\"? Books referenced will be removed from the list.';
  }

  @override
  String groupLibraryBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
      zero: 'No books',
    );
    return '$_temp0';
  }

  @override
  String get groupLibraryAddBook => 'Add a book';

  @override
  String get groupLibraryAddBookFromLibrary => 'From my library';

  @override
  String get groupLibraryAddBookFromSearch => 'Search a book';

  @override
  String get groupLibraryRemoveBook => 'Remove from list';

  @override
  String get groupLibraryListEmpty => 'No books in this list';

  @override
  String get groupLibraryListEmptyHint => 'Tap \"+\" to add a book.';

  @override
  String groupLibraryAddedBy(String name) {
    return 'Added by $name';
  }

  @override
  String groupLibraryCreatedBy(String name) {
    return 'Created by $name';
  }

  @override
  String get reportSheetTitle => 'Report';

  @override
  String get reportSheetSubtitle =>
      'Tell us what\'s wrong. Reports are confidential and reviewed by our team.';

  @override
  String get reportDetailsLabel => 'Additional details (optional)';

  @override
  String get reportDetailsHint => 'Add context to help us review faster…';

  @override
  String get reportSubmitButton => 'Submit report';

  @override
  String get reportSubmittedMessage =>
      'Report submitted. Thanks for helping keep the community safe.';

  @override
  String get reportAlreadySubmittedMessage => 'You\'ve already reported this.';

  @override
  String get reportNotAuthenticatedMessage =>
      'You need to be signed in to report content.';

  @override
  String get reportErrorMessage =>
      'Couldn\'t submit the report. Please try again.';

  @override
  String get reportReasonSpam => 'Spam or misleading';

  @override
  String get reportReasonHarassment => 'Harassment or bullying';

  @override
  String get reportReasonHateSpeech => 'Hate speech';

  @override
  String get reportReasonSexualContent => 'Sexual or explicit content';

  @override
  String get reportReasonViolence => 'Violence or dangerous behavior';

  @override
  String get reportReasonSelfHarm => 'Self-harm or suicide';

  @override
  String get reportReasonMisinformation => 'False information';

  @override
  String get reportReasonImpersonation => 'Impersonation';

  @override
  String get reportReasonIllegal => 'Illegal activity';

  @override
  String get reportReasonOther => 'Something else';

  @override
  String get reportUserAction => 'Report user';

  @override
  String get reportCommentAction => 'Report comment';

  @override
  String get reportActivityAction => 'Report this post';

  @override
  String get blockUserAction => 'Block user';

  @override
  String get unblockUserAction => 'Unblock user';

  @override
  String blockUserConfirmTitle(String name) {
    return 'Block $name?';
  }

  @override
  String get blockUserConfirmMessage =>
      'They won\'t be able to find or interact with you, and you won\'t see their content. If you were friends, the friendship will be removed.';

  @override
  String get blockUserConfirmCta => 'Block';

  @override
  String get userBlockedMessage => 'User blocked.';

  @override
  String get userUnblockedMessage => 'User unblocked.';

  @override
  String get blockUserErrorMessage =>
      'Couldn\'t block this user. Please try again.';

  @override
  String get blockedUsersTitle => 'Blocked users';

  @override
  String get blockedUsersEmpty => 'You haven\'t blocked anyone.';

  @override
  String get manualSearchTitle => 'Search a book';

  @override
  String get manualSearchHint => 'Title, author or ISBN';

  @override
  String get manualSearchClear => 'Clear';

  @override
  String get manualSearchRetry => 'Retry';

  @override
  String get manualSearchEmptyTitle => 'Find your book in a few keystrokes';

  @override
  String get manualSearchEmptyHint =>
      'Type a title, an author or an ISBN. Suggestions appear as you type.';

  @override
  String get manualSearchTipTitle => 'e.g. \"Harry Potter sorcerer\"';

  @override
  String get manualSearchTipAuthor => 'e.g. \"Harari Sapiens\"';

  @override
  String get manualSearchTipIsbn =>
      'You can also paste an ISBN (10 or 13 digits)';

  @override
  String get manualSearchTrendingTitle => 'Trending right now';

  @override
  String get manualSearchNoResults => 'No books found';

  @override
  String get manualSearchNoResultsHint =>
      'Try a different spelling, add the author name, or remove some words.';

  @override
  String get totalPagesUnknownLabel => 'Total page count';

  @override
  String get totalPagesUnknownHint =>
      'We don\'t have it for this book — set it to track your progress.';

  @override
  String get totalPagesPlaceholder => 'e.g. 320';

  @override
  String get totalPagesSaveBtn => 'Save';

  @override
  String get totalPagesSaved => 'Page count saved ✓';

  @override
  String get totalPagesSaveError => 'Couldn\'t save. Try again.';

  @override
  String get totalPagesInvalid => 'Enter a valid number (> 0).';

  @override
  String get statsPageTitle => 'Statistics';

  @override
  String get statsPageHeading => 'Reading statistics';

  @override
  String get statsPageComingSoon => 'Coming soon';

  @override
  String get allBadgesPageTitle => 'My badges';

  @override
  String get badgesFilterAll => 'All';

  @override
  String get badgeUnlockWhy => 'Why you earned it';

  @override
  String get peopleYouMayKnowPageTitle => 'Discover';

  @override
  String get addBookPageTitle => 'Add a book';

  @override
  String get addBookSearchHeading => 'Google Books search';

  @override
  String get addBookSearchHint => 'Title, author or ISBN';

  @override
  String get addBookSaveBtn => 'Save';

  @override
  String get startReadingPageTitle => 'Start reading';

  @override
  String get startReadingSelectedBook => 'Selected book';

  @override
  String get feedSectionListsForYou => 'Lists for you';

  @override
  String get feedSectionTrending => 'Trending';

  @override
  String get feedSectionPublicClubs => 'Discover public clubs';

  @override
  String get feedGuestCtaTitle => 'Join LexDay';

  @override
  String get feedGuestCtaSubtitle => 'Track your readings, friends and goals.';

  @override
  String get legalNoticeTitle => 'Legal notice';

  @override
  String get onboardingHabitQuestion => 'How do you\nread most often?';

  @override
  String get onboardingHabitEreaderLabel => 'E-reader';

  @override
  String get onboardingHabitEreaderSubtitle => 'Kindle, Kobo...';

  @override
  String get onboardingHabitPaperLabel => 'Paper';

  @override
  String get onboardingHabitPaperSubtitle => 'Physical books';

  @override
  String get onboardingHabitMixLabel => 'A mix';

  @override
  String get onboardingHabitMixSubtitle => 'Both!';

  @override
  String get autoFreezeUsedTitle => 'Your flow was protected!';

  @override
  String autoFreezeUsedBody(int days) {
    return 'An automatic freeze saved your $days-day streak. Read a few pages today to keep it going.';
  }

  @override
  String get autoFreezeUsedCta => 'Keep my streak going';

  @override
  String get feedGoalsCardTitle => 'My goals';

  @override
  String get feedGoalsCta => 'Set a reading goal';

  @override
  String get rateBookSheetTitle => 'Rate this book';

  @override
  String rateBookSheetTitleWithBook(String title) {
    return 'You finished \"$title\"!';
  }

  @override
  String get rateBookSheetSubtitle => 'What did you think of it?';

  @override
  String get bookRatingSaved => 'Rating saved!';

  @override
  String get bookRatingError => 'Couldn\'t save your rating';

  @override
  String get yourRating => 'My rating';

  @override
  String get rateThisBook => 'Rate this book';

  @override
  String get rateBookRefine => 'Add more details';

  @override
  String get criteriaWriting => 'Writing';

  @override
  String get criteriaStory => 'Story';

  @override
  String get criteriaPace => 'Pace';

  @override
  String get criteriaDifficulty => 'Difficulty';

  @override
  String get criteriaLevelWeak => 'Meh';

  @override
  String get criteriaLevelGood => 'Good';

  @override
  String get criteriaLevelExcellent => 'Excellent';

  @override
  String get paceSlow => 'Slow';

  @override
  String get paceBalanced => 'Balanced';

  @override
  String get paceFast => 'Gripping';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Demanding';

  @override
  String get emotionTagsLabel => 'This book was…';

  @override
  String get emotionMoving => 'Moving';

  @override
  String get emotionFunny => 'Funny';

  @override
  String get emotionInstructive => 'Instructive';

  @override
  String get emotionComforting => 'Comforting';

  @override
  String get emotionDisturbing => 'Disturbing';

  @override
  String get emotionGripping => 'Captivating';

  @override
  String get emotionInspiring => 'Inspiring';

  @override
  String get emotionDark => 'Dark';

  @override
  String get emotionPoetic => 'Poetic';

  @override
  String get emotionMindBlowing => 'Mind-blowing';

  @override
  String get reviewHint => 'Your thoughts in a few words…';

  @override
  String get wouldRecommendLabel => 'I\'d recommend it';

  @override
  String get wouldRereadLabel => 'I\'d reread it';

  @override
  String get shareWithFriends => 'Share with my friends';

  @override
  String get feedRatedBook => 'rated a book';

  @override
  String get feedRecommendedBadge => 'Recommended';

  @override
  String get filterAbandoned => 'Abandoned';

  @override
  String get abandonedBooks => 'Abandoned books';

  @override
  String get noAbandonedBooks => 'No abandoned books';

  @override
  String get abandonBookAction => 'Give up this book';

  @override
  String get abandonBookConfirmTitle => 'Give up this book?';

  @override
  String get abandonBookConfirmBody =>
      'You can pick it up again later from your library.';

  @override
  String get abandonBookConfirmYes => 'Yes, I\'m stopping';

  @override
  String get abandonSheetTitle => 'You\'re giving up this book';

  @override
  String get abandonSheetSubtitle => 'Rate it anyway? It\'s optional.';

  @override
  String get watchCatchupTitle => 'Reading from your Watch';

  @override
  String watchCatchupBody(int minutes) {
    return '$minutes min recorded from your Apple Watch. Fill in the pages to update your progress.';
  }

  @override
  String get watchCatchupStartPage => 'Start page';

  @override
  String get watchCatchupEndPage => 'End page';

  @override
  String get watchCatchupScan => 'Scan the page';

  @override
  String get watchCatchupSave => 'Save';

  @override
  String get watchCatchupSkip => 'Skip';

  @override
  String get watchCatchupEnterPages => 'Enter the start and end pages.';

  @override
  String get watchCatchupOcrFailed =>
      'Page number not detected, try again or type it in.';

  @override
  String get watchCatchupError => 'Couldn\'t save. Try again.';

  @override
  String get addPastSessionButton => 'Add a past reading';

  @override
  String get addPastSessionTitle => 'Past reading';

  @override
  String get addPastSessionDuration => 'How long did you read?';

  @override
  String get addPastSessionCustomDuration => 'Duration (minutes)';

  @override
  String get addPastSessionToday => 'Today';

  @override
  String get addPastSessionSave => 'Save reading';

  @override
  String get addPastSessionSaved => 'Reading saved!';

  @override
  String get addPastSessionEnterDuration => 'Enter how long you read.';

  @override
  String get addPastSessionBackdatedInfo =>
      'This reading will count in your stats but not toward your flame.';

  @override
  String get addPastSessionTooShortWarning =>
      'Under 2 min or no pages: this reading won\'t count toward your flame.';

  @override
  String get addPastSessionActiveSessionError =>
      'Finish your current session on this book first.';

  @override
  String scanIsbnDetected(String code) {
    return 'ISBN detected: $code';
  }

  @override
  String get scanNoBookForIsbn =>
      'No book found for this ISBN. Try the cover scan.';

  @override
  String scanSearchError(String error) {
    return 'Search error: $error';
  }

  @override
  String get scanNoTextDetected => 'No text detected on the cover.';

  @override
  String get scanNoBookFound => 'No book found. Try manual search.';

  @override
  String get scanIsbnTitle => 'Scan ISBN';

  @override
  String get scanCoverTitle => 'Scan cover';

  @override
  String get manualSearchTooltip => 'Manual search';

  @override
  String get coverLabel => 'Cover';

  @override
  String get scanPaused => 'Scanner paused';

  @override
  String get scanPointCamera => 'Point the camera at the ISBN barcode';

  @override
  String get scanBarcodeHint =>
      '(on the back of the book, starts with 978 or 979)';

  @override
  String get scanNoBarcodeHint => 'No barcode? Use the \"Cover\" tab';

  @override
  String get scanAnalyzingCover => 'Analyzing the cover...';

  @override
  String get scanScannedCover => 'Scanned cover:';

  @override
  String get scanDetectedText => 'Detected text';

  @override
  String get scanPhotographCover => 'Photograph the cover';

  @override
  String get scanCoverExplain => 'We detect the title and find the book';

  @override
  String get scanStepDetection => 'Detection';

  @override
  String get scanStepSearch => 'Search';

  @override
  String get scanIsbnAutoDetect =>
      'If the ISBN is visible, it will be detected automatically';

  @override
  String get scanResults => 'Results:';

  @override
  String bookAddedShort(String title) {
    return '$title added';
  }

  @override
  String get emptyLibraryUseSearch =>
      'Use the Search tab to find and add books.';

  @override
  String get searchBookByTitleAuthorHint =>
      'Search for a book by title or author';

  @override
  String get chooseCoverTitle => 'Choose a cover';

  @override
  String get noCoversAvailable => 'No covers available';

  @override
  String get coversComingSoon => 'More covers coming soon.';

  @override
  String get bookHiddenFromOthers => 'Book hidden from other users';

  @override
  String get bookVisibleToOthers => 'Book visible to other users';

  @override
  String get errorUpdating => 'Update error';

  @override
  String get markBookFinishedQuestion => 'Mark this book as finished?';

  @override
  String get bookMarkedFinished => 'Book marked as finished!';

  @override
  String get bookHiddenTooltip => 'Book hidden from others';

  @override
  String get hideBookTooltip => 'Hide this book';

  @override
  String get kindleBook => 'Kindle book';

  @override
  String get scannedBook => 'Scanned book';

  @override
  String get addGenre => 'Add a genre';

  @override
  String sessionStartedAtPage(int page) {
    return 'Started at page $page';
  }

  @override
  String sinceDuration(String duration) {
    return 'For $duration';
  }

  @override
  String get endThisReading => 'End this reading';

  @override
  String get progressPhotoHint =>
      'Track your progress by taking a photo or entering the page number.';

  @override
  String get markAsFinished => 'Mark as finished';

  @override
  String currentlyAtPage(String page) {
    return 'Currently at page $page';
  }

  @override
  String remainingAiSummaries(int count, int max) {
    return '$count/$max summaries left';
  }

  @override
  String get noAnnotationsForBook =>
      'No annotations for this book.\nAnnotate during your sessions!';

  @override
  String aiSheetExplain(int count) {
    return 'The AI analyzes your $count annotations to create a personalized reading sheet: key themes, standout quotes, progression and synthesis.';
  }

  @override
  String get generateMySheet => 'Generate my sheet';

  @override
  String get regenerate => 'Regenerate';

  @override
  String get sheetTakeaways => 'Key takeaways';

  @override
  String get sheetOpenQuestions => 'Open questions';

  @override
  String get sheetSentToNotion => 'Sheet sent to Notion!';

  @override
  String get aiSummaryLabel => 'AI summary';

  @override
  String get summarizing => 'Summarizing...';

  @override
  String get summarizeAction => 'Summarize';

  @override
  String usedMonthlySummaries(int count) {
    return 'You\'ve used your $count summaries this month';
  }

  @override
  String get premiumSummariesUpsell =>
      'Go Premium to summarize all your passages without limits';

  @override
  String get retryNextMonth => 'Try again next month';

  @override
  String addedToListNamed(String title) {
    return 'Added to \"$title\"';
  }

  @override
  String get barcodeLabel => 'Barcode';

  @override
  String get scanStepPhoto => 'Photo';

  @override
  String get chooseGenre => 'Choose the genre';

  @override
  String get profileCurrentSection => 'Right now';

  @override
  String profileCurrentSince(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'for $count days',
      one: 'for 1 day',
    );
    return '$_temp0';
  }

  @override
  String profilePageProgress(int current, int total) {
    return 'p. $current / $total';
  }

  @override
  String get profileFavoritesSection => 'Their favorites';

  @override
  String get profileCommonSection => 'You both read these';

  @override
  String get profileCommonSubtitle => 'Books found in both of your libraries';

  @override
  String get profileYouLabel => 'You';

  @override
  String get profileLibrarySection => 'Their library';

  @override
  String get profileToReadChip => 'Wishlist';

  @override
  String get profileSeeFullLibrary => 'See their full library';

  @override
  String memberSinceDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Member for $count days',
      one: 'Member for 1 day',
    );
    return '$_temp0';
  }

  @override
  String memberSinceWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Member for $count weeks',
      one: 'Member for 1 week',
    );
    return '$_temp0';
  }

  @override
  String memberSinceMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Member for $count months',
      one: 'Member for 1 month',
    );
    return '$_temp0';
  }

  @override
  String memberSinceYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Member for $count years',
      one: 'Member for 1 year',
    );
    return '$_temp0';
  }

  @override
  String get profileTheirRating => 'Their rating';

  @override
  String sessionPageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get chooseNameTitle => 'What name should we show?';

  @override
  String get chooseNameSubtitle =>
      'This is the name your friends and other readers will see on LexDay.';

  @override
  String get nameRejected =>
      'This name couldn\'t be accepted. Please try another one.';

  @override
  String get feedbackTooltip => 'Share feedback';

  @override
  String get feedbackSheetTitle => 'Share feedback';

  @override
  String get feedbackSheetSubtitle =>
      'A bug, an idea, something bothering you? Tell us everything — every bit of feedback helps us improve LexDay.';

  @override
  String get feedbackMessageLabel => 'Your message';

  @override
  String get feedbackMessageHint => 'Write your feedback here…';

  @override
  String get feedbackSubmitButton => 'Send';

  @override
  String get feedbackSentMessage => 'Thanks for your feedback!';

  @override
  String get feedbackErrorMessage =>
      'Couldn\'t send your feedback. Please try again.';

  @override
  String get fabLogPastRead => 'I just read';

  @override
  String get highlightTitle => 'Highlight the passage';

  @override
  String get highlightAnalyzing => 'Reading the photo…';

  @override
  String get highlightHint => 'Swipe your finger over the passage';

  @override
  String get highlightNoText =>
      'No text detected. Try a sharper photo, or let AI read the page.';

  @override
  String get highlightSelectAll => 'Select all';

  @override
  String get highlightClear => 'Clear';

  @override
  String get highlightUse => 'Use';

  @override
  String get highlightOneWord => '1 word highlighted';

  @override
  String highlightWordCount(int count) {
    return '$count words highlighted';
  }

  @override
  String get highlightEnhanceAi => 'Fix with AI';

  @override
  String get highlightExtractAi => 'Read with AI';

  @override
  String get highlightEnhancing => 'Reading…';

  @override
  String get highlightAiDone => 'Passage re-read by AI';

  @override
  String get highlightAiLabel => 'Text re-read by AI';

  @override
  String get highlightModeMove => 'Zoom / move';

  @override
  String get highlightModeSelect => 'Highlight';

  @override
  String get highlightImageError => 'This photo can\'t be opened.';

  @override
  String get highlightRetakePhoto => 'Retake photo';

  @override
  String get takePhotoAction => 'Take a photo';

  @override
  String get editHighlight => 'Edit highlight';

  @override
  String pageDetectedSuggestion(int page) {
    return 'Page $page detected';
  }

  @override
  String get capturePassageFab => 'Save a passage';

  @override
  String get capturePassageTitle => 'Save this passage';

  @override
  String get capturePassageSave => 'Save';

  @override
  String get capturePassageSaved => 'Passage saved';

  @override
  String get capturePassageNoBook => 'Choose a book';

  @override
  String get capturePassageNeedBook => 'Pick a book for this passage.';

  @override
  String get capturePassagePageLabel => 'Page';

  @override
  String get capturePassageChooseBook => 'Which book?';

  @override
  String get capturePassageScanCover => 'Scan a new book cover';

  @override
  String get capturePassageCameraError => 'Couldn\'t open the camera.';

  @override
  String get myPassages => 'My passages';

  @override
  String get myPassagesSearchHint => 'Search my passages…';

  @override
  String get myPassagesNoResult => 'No passage matches this search.';

  @override
  String get myPassagesEmptyTitle => 'Nothing saved yet';

  @override
  String get myPassagesEmptyBody =>
      'Take a photo of a page, highlight the passage with your finger — it\'ll be waiting here.';

  @override
  String myPassagesPage(int page) {
    return 'p. $page';
  }

  @override
  String get myPassagesCopy => 'Copy text';

  @override
  String get myPassagesCopied => 'Passage copied';

  @override
  String get myPassagesDeleteTitle => 'Delete this passage?';

  @override
  String get myPassagesDeleteBody =>
      'The text and the photo will be permanently deleted.';

  @override
  String get myPassagesDeleteConfirm => 'Delete';

  @override
  String get myPassagesSourceKindle => 'Kindle';

  @override
  String get myPassagesNoteLabel => 'My note';

  @override
  String get myPassagesUnknownBook => 'Unknown book';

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
  String get startPageOptionalLabel => 'START PAGE · OPTIONAL';

  @override
  String willResumeAtPage(int page) {
    return 'You\'ll pick up at page $page';
  }

  @override
  String get willStartAtBeginning => 'You\'ll start from the beginning';

  @override
  String abandonSessionElapsed(String duration) {
    return 'You\'ve been reading for $duration.';
  }

  @override
  String get abandonDeletesTime =>
      'Abandoning permanently deletes this reading time.';

  @override
  String get abandonKeepReading => 'Keep reading';

  @override
  String get abandonEndInstead => 'End the session instead';

  @override
  String get abandonDiscard => 'Delete anyway';

  @override
  String get focusModeSettingsEntry => 'Distraction-free mode';

  @override
  String get focusModeTitle => 'Distraction-free mode';

  @override
  String get focusModeIntroTitle => 'Silence notifications while you read';

  @override
  String get focusModeIntroBody =>
      'With two automations in Apple\'s Shortcuts app, your iPhone switches to Do Not Disturb whenever you open LexDay, and back to normal when you leave. One-time setup, 2 minutes.';

  @override
  String get focusModeAutomation1Title => 'When LexDay opens';

  @override
  String get focusModeAutomation1Subtitle =>
      'Turn on Do Not Disturb automatically';

  @override
  String get focusModeAutomation2Title => 'When LexDay closes';

  @override
  String get focusModeAutomation2Subtitle => 'Turn Do Not Disturb back off';

  @override
  String get focusModeStepOpenShortcuts =>
      'Open the Shortcuts app (preinstalled on your iPhone)';

  @override
  String get focusModeStepAutomationTab =>
      'Go to the “Automation” tab, then “New Automation”';

  @override
  String get focusModeStepChooseApp => 'Choose “App”, then select LexDay';

  @override
  String get focusModeStepIsOpened => 'Check “Is Opened” and “Run Immediately”';

  @override
  String get focusModeStepIsClosed => 'Check “Is Closed” and “Run Immediately”';

  @override
  String get focusModeStepActionOn =>
      'Add the “Set Focus” action → Do Not Disturb → On';

  @override
  String get focusModeStepActionOff =>
      'Add the “Set Focus” action → Do Not Disturb → Off';

  @override
  String get focusModeOpenShortcuts => 'Open Shortcuts';

  @override
  String get focusModeNote =>
      'This is a 100% iOS setting: LexDay gets no access to anything, and you can remove the automation anytime in Shortcuts.';

  @override
  String get focusModeShortcutsUnavailable =>
      'Couldn\'t open Shortcuts. Reinstall it from the App Store.';

  @override
  String get focusSuggestionTitle => 'Read without interruptions?';

  @override
  String get focusSuggestionBody =>
      'Your iPhone can switch to Do Not Disturb automatically for every session. One-time, 2-minute setup.';

  @override
  String get focusSuggestionCta => 'Show me how';

  @override
  String get onboardingFirstSessionReady => 'Ready to read?';

  @override
  String get onboardingFirstSessionHint =>
      '5 minutes is enough to get started. Stop whenever you want.';

  @override
  String get onboardingFirstSessionCta => 'Read 5 minutes now';

  @override
  String get onboardingFirstSessionLater => 'Not now';

  @override
  String get onboardingNoBookTitle => 'All set!';

  @override
  String get onboardingNoBookBody =>
      'Add a book whenever you like to start your first reading session.';

  @override
  String get onboardingNoBookCta => 'Let’s go';

  @override
  String get onboardingReminderTitle => 'Remind you tomorrow?';

  @override
  String onboardingReminderBody(String title) {
    return 'A single reminder to pick up “$title” — and nothing else until you’ve read.';
  }

  @override
  String get onboardingReminderYes => 'Yes, remind me';

  @override
  String get onboardingReminderNo => 'No thanks';

  @override
  String get onboardingReminderPick => 'Or pick when you’ll read:';

  @override
  String get onboardingReminderTonight => 'Tonight · 9pm';

  @override
  String get onboardingReminderTomorrowMorning => 'Tomorrow morning · 8am';

  @override
  String get onboardingReminderTomorrowEvening => 'Tomorrow evening · 9pm';

  @override
  String get onboardingReminderNone => 'No reminder';

  @override
  String get onboardingBookInHandQuestion => 'Got your book with you?';

  @override
  String get onboardingBookInHandHint =>
      '5 minutes is enough to get started. If not, we’ll remind you at the right time.';

  @override
  String get onboardingBookInHandYes => 'Yes, read 5 minutes';

  @override
  String onboardingBookInHandNo(String slot) {
    return 'No, remind me ($slot)';
  }

  @override
  String onboardingRemindMeAt(String slot) {
    return 'Remind me: $slot';
  }

  @override
  String get firstSessionRetryTitle => 'Don’t have your book with you?';

  @override
  String get firstSessionRetryBody =>
      'No problem. Pick when you’ll read and we’ll remind you.';

  @override
  String get firstSessionRetryNotifBody =>
      '5 minutes of reading? Your book is waiting.';

  @override
  String get onboardingReminderNotifTitle => 'Time to read 📖';

  @override
  String onboardingReminderNotifBody(String title) {
    return '5 minutes with “$title”? Your book is waiting.';
  }

  @override
  String get firstSessionGoalTitle => 'Set a small goal';

  @override
  String get firstSessionGoalBody =>
      'Pick one to keep your rhythm. You can change it anytime.';

  @override
  String get firstSessionGoalPresetMinutes => '10 min a day';

  @override
  String get firstSessionGoalPresetDays => '3 days a week';

  @override
  String get firstSessionGoalPresetBook => '1 book a month';

  @override
  String get firstSessionGoalLater => 'Later';

  @override
  String get firstSessionGoalSaved => 'Goal saved ✓';

  @override
  String get goalReminderTitle => 'Remind you about your goal?';

  @override
  String goalReminderBody(String goal) {
    return 'One reminder a day to help you stick to “$goal”, until you’ve read. You can turn it off anytime in settings.';
  }

  @override
  String get friendChallengeTitle => 'Read with a friend';

  @override
  String get friendChallengeBody =>
      'A challenge for two is easier to stick to: 10 minutes a day for 7 days. We\'ll write the message for you.';

  @override
  String get friendChallengeCta => 'Send the challenge';

  @override
  String friendChallengeShareText(String link) {
    return '📚 Challenge: shall we read 10 minutes a day for 7 days?\n\nI\'m using LexDay to track my reading, join me and let\'s keep each other going!\n$link';
  }

  @override
  String referralSmsText(String link) {
    return 'Join me on LexDay to track our reading together! We both get 14 days of premium: $link';
  }

  @override
  String referralProgressTitle(int target) {
    return 'Next milestone: $target friends';
  }

  @override
  String get referralReward3 => '+1 month of premium on us';

  @override
  String get referralReward5 => '+3 months of premium on us';

  @override
  String get referralProgressHint =>
      'A friend counts once they\'ve finished their first reading session.';

  @override
  String get referralProgressDone =>
      'All milestones reached. Thanks for helping LexDay grow 🎉';

  @override
  String get referralPageHeadline =>
      'Invite a friend, you both get 14 days of premium';

  @override
  String get referralPageSubtitle =>
      'Share your code. As soon as your friend starts reading, you each get 14 days of premium.';

  @override
  String get referralPageYourCode => 'Your code';

  @override
  String get referralPageCopy => 'Copy';

  @override
  String get referralPageCopied => 'Code copied!';

  @override
  String get referralPageShareButton => 'Share my link';

  @override
  String get referralPageShareSubject => 'Join me on LexDay';

  @override
  String get referralPageInvited => 'Friends invited';

  @override
  String get referralPageRewards => 'Rewards';

  @override
  String get referralPageHaveCode => 'Got a code?';

  @override
  String get referralPagePasteTooltip => 'Paste code';

  @override
  String get referralPageValidate => 'Apply';

  @override
  String get referralPageNoClipboardCode => 'No valid code in the clipboard';

  @override
  String get referralPageApplied =>
      'Code applied! Start reading to unlock your 14 days of premium.';

  @override
  String get referralPageInvalidCode => 'This code doesn\'t exist.';

  @override
  String get referralPageSelfReferral => 'You can\'t use your own code.';

  @override
  String get referralPageAlreadyReferred =>
      'You\'ve already used a referral code.';

  @override
  String get referralPageNotEligible => 'Referrals are only for new accounts.';

  @override
  String get referralPageError => 'Something went wrong. Please try again.';

  @override
  String get referralPromptBookTitle =>
      'How about reading the next one together?';

  @override
  String get referralPromptBookBody =>
      'Send a message to a friend who loves reading: you each get 14 days of premium as soon as they start reading.';

  @override
  String referralPromptStreakTitle(int days) {
    return '$days days of reading in a row 🔥';
  }

  @override
  String get referralPromptStreakBody =>
      'It\'s easier to keep going together. Invite a friend: you each get 14 days of premium as soon as they start reading.';

  @override
  String referralBookShareText(String title, String link) {
    return '📚 I just finished “$title”! Shall we read the next one together? I track my reading with LexDay: join me and we both get 14 days of premium when you start reading.\n$link';
  }

  @override
  String referralStreakShareText(int days, String link) {
    return '🔥 $days days of reading in a row! Can you keep up? I stay on track with LexDay: join me and we both get 14 days of premium when you start reading.\n$link';
  }

  @override
  String get referralPromptChallengeTitle => 'Challenge complete 🎉';

  @override
  String get referralPromptChallengeBody =>
      'Ready for the next one? Invite a friend to join you: you each get 14 days of premium as soon as they start reading.';

  @override
  String referralChallengeShareText(String link) {
    return '🎯 I just completed my reading challenge on LexDay! Want to do the next one with me? We both get 14 days of premium when you start reading.\n$link';
  }

  @override
  String referralShareCodeLine(String code) {
    return 'My referral code: $code';
  }

  @override
  String get referralPromptCta => 'Invite a friend';

  @override
  String referralPromptShareText(String link) {
    return '📚 I track my reading with LexDay. Join me: we both get 14 days of premium when you start reading!\n$link';
  }

  @override
  String get referralInviteTooltip => 'Invite a friend';

  @override
  String get ffTitleAdvancedReactions => 'Advanced reactions';

  @override
  String get ffTitleFlowManualFreeze => 'Manual freeze';

  @override
  String get ffTitleAdvancedStats => 'Advanced stats';

  @override
  String get ffTitleCustomThemes => 'Custom themes';

  @override
  String get ffTitlePremiumBadges => 'Premium badges';

  @override
  String get ffTitleFlowHistory => 'Streak history';

  @override
  String get ffTitleKindleAutoSync => 'Automatic Kindle sync';

  @override
  String get ffTitleCustomLists => 'Reading lists';

  @override
  String get ffTitleAiChat => 'Muse - Reading advisor';

  @override
  String get ffTitleAiSummary => 'AI summaries';

  @override
  String get ffTitleReadingSheet => 'AI reading sheet';

  @override
  String get ffDescAdvancedReactions =>
      'React to your friends\' activity with unique emojis';

  @override
  String get ffDescFlowManualFreeze =>
      'Manually protect your streak when you can\'t read';

  @override
  String get ffDescAdvancedStats =>
      'Get detailed statistics about your reading';

  @override
  String get ffDescCustomThemes => 'Customize the look of your app';

  @override
  String get ffDescPremiumBadges =>
      'Unlock 65+ exclusive, animated and secret badges';

  @override
  String get ffDescFlowHistory =>
      'Browse your whole reading history month by month';

  @override
  String get ffDescKindleAutoSync =>
      'Automatically sync your Kindle library every time you open the app';

  @override
  String get ffDescCustomLists => 'Create your own custom reading lists';

  @override
  String get ffDescAiChat =>
      'Chat with Muse to get personalized book recommendations';

  @override
  String get ffDescAiSummary =>
      'Summarize your annotated passages in one tap with AI';

  @override
  String get ffDescReadingSheet =>
      'A sheet for every finished book, from 3 questions or your passages';

  @override
  String get ffFreeBasic => 'Basic';

  @override
  String get ffFreeLocked => 'Locked';

  @override
  String get ffFreeAiChat => '3 msgs/month';

  @override
  String get ffFreeAiSummary => '3/month';

  @override
  String get ffFreeCustomLists => '5 max';

  @override
  String get ffFreeCustomThemes => 'Light / Dark';

  @override
  String get ffFreeManual => 'Manual';

  @override
  String get ffFreeSimpleCounter => 'Simple counter';

  @override
  String get ffFreeLikes => 'Likes';

  @override
  String get ffFreeUnavailable => 'Not available';

  @override
  String get ffPremAdvancedStats => 'Rings, heatmap, charts';

  @override
  String get ffPremPremiumBadges => 'Animated, secret, genres';

  @override
  String get ffPremUnlimited => 'Unlimited';

  @override
  String get ffPremUnlimitedPlural => 'Unlimited';

  @override
  String get ffPremCustomThemes => 'Extra themes';

  @override
  String get ffPremAutomatic => 'Automatic';

  @override
  String get ffPremFreezeHistory => 'Freeze + history';

  @override
  String get ffPremAdvancedReactions => 'Custom emojis';

  @override
  String get ffPremReadingSheet => 'Unlimited';

  @override
  String get ffTitleShelfScan => 'Bookshelf scan';

  @override
  String get ffDescShelfScan => 'Photograph your shelves to fill your library';

  @override
  String get ffFreeShelfScan => '2/month';

  @override
  String get ffPremShelfScan => '60/month';

  @override
  String get kindlePremiumOffer =>
      'Your Kindle is connected. With Premium, it syncs by itself every time you open the app.';

  @override
  String get shelfScanLastFree =>
      'That was your last free scan this month. With Premium, you can scan up to 60 shelves a month.';

  @override
  String priceSlashYear(String price) {
    return '$price/year';
  }

  @override
  String priceSlashMonth(String price) {
    return '$price/month';
  }

  @override
  String get listSuggestionSummer => 'To read this summer';

  @override
  String get listSuggestionFavorites => 'Favorites';

  @override
  String get listSuggestionClassics => 'My classics';

  @override
  String get listSuggestionGifts => 'Gift ideas';

  @override
  String get customizeList => 'Customize';

  @override
  String get createListAddBooks => 'Create and add books';

  @override
  String addSelectionCount(int count) {
    return 'Add ($count)';
  }

  @override
  String get firstSessionBannerTitle => 'Start your first session';

  @override
  String firstSessionBannerSubtitle(String title) {
    return 'Open “$title”: 5 minutes is enough, stop whenever you like.';
  }

  @override
  String get firstSessionBannerCta => 'Read now';

  @override
  String get shelfScanCta => 'Scan my bookshelf';

  @override
  String get shelfScanTitle => 'Scan my bookshelf';

  @override
  String get shelfScanIntroTitle => 'Build your library with one photo';

  @override
  String get shelfScanIntroBody =>
      'Photograph a shelf: we spot the books, you review them, and they join your library under “Read”.';

  @override
  String get shelfScanTip1 => 'One shelf at a time';

  @override
  String get shelfScanTip2 => 'Straight on, with good light';

  @override
  String get shelfScanTip3 => 'Spines must be readable';

  @override
  String get shelfScanTakePhoto => 'Take a photo';

  @override
  String get shelfScanFromGallery => 'Choose from gallery';

  @override
  String get shelfScanAnalyzing => 'Reading the spines…';

  @override
  String shelfScanResolving(int done, int total) {
    return 'Finding the books ($done/$total)';
  }

  @override
  String get shelfScanNothingFound =>
      'No book recognised in this photo. Get closer, avoid glare and try again.';

  @override
  String shelfScanFoundSummary(int found, int selected) {
    return '$found books spotted · $selected selected';
  }

  @override
  String get shelfScanReviewHint => 'Tap a cover to remove it.';

  @override
  String get shelfScanAlreadyInLibrary => 'Already in your library';

  @override
  String get shelfScanNotFound => 'Not found — search for it';

  @override
  String get shelfScanUncertain => 'Uncertain reading';

  @override
  String get shelfScanWrongBook => 'Wrong book?';

  @override
  String shelfScanAddCount(int count) {
    return 'Add $count books';
  }

  @override
  String shelfScanAdding(int done, int total) {
    return 'Adding ($done/$total)';
  }

  @override
  String shelfScanAddedTitle(int count) {
    return '$count books added';
  }

  @override
  String shelfScanAddedFailed(int count) {
    return '$count could not be added.';
  }

  @override
  String get shelfScanStartTonight => 'Which one are you starting tonight?';

  @override
  String get shelfScanDone => 'Done';

  @override
  String get shelfScanAnother => 'Scan another shelf';

  @override
  String get shelfScanLimitReached =>
      'You\'ve reached your monthly shelf-scan limit.';

  @override
  String get shelfScanSeePremium => 'See Premium';

  @override
  String get shelfScanError => 'The scan failed. Please try again shortly.';

  @override
  String get quickCommentGreatRead => 'Great read! 📚';

  @override
  String get quickCommentOnMyList => 'On my list 🔖';

  @override
  String get quickCommentDidYouLikeIt => 'Did you like it?';

  @override
  String get quickCommentBravo => 'Well done 👏';

  @override
  String get buddyReadTitle => 'Read together';

  @override
  String get buddyReadInviteCta => 'Read together';

  @override
  String get buddyReadInvited => 'Invitation sent';

  @override
  String buddyReadInviteSent(String name) {
    return 'Invitation sent to $name';
  }

  @override
  String get buddyReadInviteError => 'Couldn\'t send the invitation.';

  @override
  String get buddyReadActionError =>
      'Something went wrong. Please try again in a moment.';

  @override
  String buddyReadInvitedYou(String name, String title) {
    return '$name invites you to read \"$title\" together';
  }

  @override
  String get buddyReadAccept => 'Accept';

  @override
  String get buddyReadDecline => 'Decline';

  @override
  String buddyReadWaiting(String name, String title) {
    return 'Waiting for $name to read \"$title\" together';
  }

  @override
  String get buddyReadCancelInvite => 'Cancel invitation';

  @override
  String get buddyReadStop => 'Stop reading together';

  @override
  String get buddyReadYou => 'You';

  @override
  String get buddyReadNotStarted => 'Not started yet';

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
    return '$minutes min this week';
  }

  @override
  String get challengeDuoTitle => 'Duo challenge';

  @override
  String challengeDuoRules(int minutes, int days) {
    return '$minutes min a day for $days days';
  }

  @override
  String challengeDuoCta(String name) {
    return 'Challenge $name';
  }

  @override
  String challengeDuoInviteSent(String name) {
    return 'Challenge sent to $name';
  }

  @override
  String get challengeDuoInviteError => 'Couldn\'t send the challenge.';

  @override
  String get challengeDuoActionError =>
      'Something went wrong. Please try again in a moment.';

  @override
  String challengeDuoInvitedYou(String name, int minutes, int days) {
    return '$name challenges you: $minutes min of reading a day for $days days';
  }

  @override
  String get challengeDuoAccept => 'Accept the challenge';

  @override
  String get challengeDuoDecline => 'Decline';

  @override
  String challengeDuoWaiting(String name) {
    return 'Waiting for $name';
  }

  @override
  String get challengeDuoCancelInvite => 'Cancel the challenge';

  @override
  String get challengeDuoStop => 'Quit the challenge';

  @override
  String get challengeDuoYou => 'You';

  @override
  String challengeDuoDayOf(int current, int total) {
    return 'Day $current of $total';
  }

  @override
  String challengeDuoDaysProgress(int done, int total) {
    return '$done / $total days';
  }

  @override
  String challengeDuoTodayLeft(int minutes) {
    return '$minutes more min today';
  }

  @override
  String get challengeDuoTodayDone => 'Today\'s goal reached ✓';

  @override
  String get challengeDuoFinished => 'Challenge over';

  @override
  String get challengeDuoSuccess => 'Challenge completed 🎉';

  @override
  String get challengeDuoProfilePending =>
      'Challenge sent · waiting for a reply';

  @override
  String challengeDuoProfileActive(int done, int total) {
    return 'Challenge in progress · $done / $total days';
  }

  @override
  String get importPastReadsTitle => 'Already read books elsewhere?';

  @override
  String get importPastReadsBody =>
      'Import your Goodreads or StoryGraph export: your books join your library and stats, without showing up in your friends\' feed.';

  @override
  String get importPastReadsCta => 'Import my past reads';

  @override
  String get importPastReadsSettingsLabel =>
      'Import from Goodreads / StoryGraph';

  @override
  String get dataSection => 'My data';

  @override
  String get bookSeriesTitle => 'Series';

  @override
  String get bookSeriesEmptyTitle => 'No series yet';

  @override
  String get bookSeriesEmptyBody =>
      'Group the volumes of a saga to track your progress and know which book to read next. Open a book in your library and choose “Add to a series”.';

  @override
  String bookSeriesProgress(int read, int total) {
    return '$read/$total read';
  }

  @override
  String bookSeriesVolume(String n) {
    return 'Book $n';
  }

  @override
  String get bookSeriesNextVolume => 'Next book';

  @override
  String bookSeriesStartVolume(String n) {
    return 'Start book $n';
  }

  @override
  String bookSeriesMissingVolume(String n) {
    return 'Book $n · not in your library';
  }

  @override
  String bookSeriesNextMissing(String n) {
    return 'Book $n isn\'t in your library';
  }

  @override
  String get bookSeriesSuggestTitle => 'Add to a series?';

  @override
  String bookSeriesSuggestBody(String name, String n) {
    return '“$name”: looks like book $n.';
  }

  @override
  String bookSeriesSuggestBodyNoName(String n) {
    return 'Looks like book $n of a series.';
  }

  @override
  String get bookSeriesAddCta => 'Add to a series';

  @override
  String bookSeriesInSeries(String name, String n) {
    return '$name · Book $n';
  }

  @override
  String get bookSeriesEdit => 'Edit series';

  @override
  String get bookSeriesSheetTitle => 'Put in a series';

  @override
  String get bookSeriesNameLabel => 'Series name';

  @override
  String get bookSeriesAuthorLabel => 'Author';

  @override
  String get bookSeriesVolumeLabel => 'Book number';

  @override
  String get bookSeriesTotalLabel => 'Number of books (optional)';

  @override
  String get bookSeriesYourSeries => 'Your series';

  @override
  String get bookSeriesNew => 'New series';

  @override
  String get bookSeriesSave => 'Save';

  @override
  String get bookSeriesRemoveBook => 'Remove from series';

  @override
  String get bookSeriesDelete => 'Delete series';

  @override
  String get bookSeriesDeleteConfirm =>
      'Your books stay in your library; only the grouping is deleted.';

  @override
  String get bookSeriesCompleted => 'Series completed';

  @override
  String get bookSeriesReminderTitle => 'Keep the story going?';

  @override
  String bookSeriesReminderBody(String n, String name) {
    return 'Ready for book $n of $name?';
  }

  @override
  String get bookSeriesInvalidVolume => 'Invalid book number';

  @override
  String get bookSeriesNameRequired => 'Give the series a name';

  @override
  String get readingCalendarTitle => 'Reading calendar';

  @override
  String get readingCalendarEntrySubtitle => 'Your month in covers';

  @override
  String get readingCalendarToday => 'Today';

  @override
  String readingCalendarDaysRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days read',
      one: '1 day read',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarBooksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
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
  String get readingCalendarShelfTitle => 'This month\'s shelf';

  @override
  String get readingCalendarEmptyMonth => 'No reading this month';

  @override
  String get readingCalendarLoadError => 'Couldn\'t load the calendar';

  @override
  String get soloMode => '🧘 Solo mode';

  @override
  String get soloModeOn => 'You read for yourself: nothing is published';

  @override
  String get soloModeOff => 'Your reading can show up in your friends\' feed';

  @override
  String get soloModeInfo =>
      'Your profile stays private, you don\'t appear in search or suggestions, and your reading is no longer published to the feed. Your streak and stats are untouched. Your current friends keep access to your stats.';

  @override
  String get soloModeEnabledSnack => 'Solo mode on.';

  @override
  String get soloModeDisabledSnack =>
      'Solo mode off. Your profile stays private – you can change this in settings.';

  @override
  String get badgeCatReadingTime => 'Reading time';

  @override
  String get badgeCatHabit => 'Reading habit';

  @override
  String get badgeCatGoals => 'Goals';

  @override
  String get badgeCatSocial => 'Social';

  @override
  String get badgeCatGenres => 'Exploration & genres';

  @override
  String get badgeCatEngagement => 'Engagement';

  @override
  String get badgeCatAnimated => 'Animated badges';

  @override
  String get badgeCatSecret => 'Secret badges';

  @override
  String get badgeCatStyle => 'Style & personality';

  @override
  String get badgeCatMonthly => 'Monthly challenges';

  @override
  String get badgeCatYearly => 'Year & recap';

  @override
  String get badgeCatAnniversary => 'Anniversary';

  @override
  String get badgeCatAnnualBooks => 'Yearly books';

  @override
  String get badgeCatOccasion => 'Special occasions';

  @override
  String get badgesHelpTitle => 'How does it work?';

  @override
  String get badgesHelpRead =>
      'Read books and complete sessions to unlock badges';

  @override
  String get badgesHelpLocked => 'Locked badges show your progress';

  @override
  String get badgesHelpPremium => 'Premium badges are exclusive to subscribers';

  @override
  String get badgesHelpSecret => 'Secret badges have hidden conditions';

  @override
  String badgesUnlockedCount(int count) {
    return '$count badges unlocked';
  }

  @override
  String badgesOutOfTotal(int total) {
    return ' of $total';
  }

  @override
  String get badgesPremiumTeaserTitle => 'Unlock exclusive badges';

  @override
  String get badgesPremiumTeaserSubtitle =>
      'Premium badges + secret challenges';

  @override
  String get seePremium => 'See Premium';

  @override
  String get badgesFilterUnlocked => 'Unlocked';

  @override
  String get badgesEmptyUnlocked =>
      'No badges unlocked yet.\nKeep reading to unlock some!';

  @override
  String get badgesEmptyAllUnlocked => 'All badges unlocked.\nCongratulations!';

  @override
  String get badgesEmptyNone => 'No badges available.';

  @override
  String get badgeSecretHint =>
      'Hidden condition... Keep reading to discover it!';

  @override
  String get badgeUnlockedLabel => 'Unlocked';

  @override
  String badgeUnlockedOn(String date) {
    return 'On $date';
  }

  @override
  String get badgeUpgradeToUnlock => 'Upgrade to Premium to unlock';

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
    return '$weeks wk ago';
  }

  @override
  String get activityBookFinished => 'finished a book';

  @override
  String get activityPreviousBookAdded => 'added a book already read';

  @override
  String get activityReadOnePage => 'read 1 page';

  @override
  String activityReadPages(int count) {
    return 'read $count pages';
  }

  @override
  String get activitySessionFinished => 'finished a reading session';

  @override
  String get shareDefaultBook => 'a book';

  @override
  String shareByAuthor(String author) {
    return ' by $author';
  }

  @override
  String shareFinishedText(String title, String author, String url) {
    return 'I just finished \"$title\"$author! 📚✨\n\n#Reading #LexDay\n$url';
  }

  @override
  String shareReadPagesPrefix(int count) {
    return '$count pages of ';
  }

  @override
  String shareReadText(String pages, String title, String author, String url) {
    return 'I just read $pages\"$title\"$author 📖\n\n#Reading #LexDay\n$url';
  }

  @override
  String get friendDefaultName => 'A friend';

  @override
  String get previousReadTitle => 'Previous read';

  @override
  String get previousReadAddedToLibrary => '· added to library';

  @override
  String get sessionDetailsTitle => 'Session details';

  @override
  String get shareAchievement => 'Share this achievement';

  @override
  String dateAtTime(String date, String time) {
    return '$date at $time';
  }

  @override
  String get moreRewardsOne =>
      '+1 more reward unlocked — find it in your profile';

  @override
  String moreRewardsMany(int count) {
    return '+$count more rewards unlocked — find them in your profile';
  }

  @override
  String get thisBookFallback => 'this book';

  @override
  String museFinishedPrompt(String title, String author) {
    return 'I just finished \"$title\"$author. What would you recommend I read next?';
  }

  @override
  String startedAtPageDuration(String page, String duration) {
    return 'Started at page $page · $duration';
  }

  @override
  String get iFinishedTheBook => 'I finished the book';

  @override
  String get congratsExclaim => 'Congratulations!';

  @override
  String consecutiveDaysOne(int days) {
    return '$days day in a row!';
  }

  @override
  String consecutiveDaysMany(int days) {
    return '$days days in a row!';
  }

  @override
  String get statsKpiStreak => 'STREAK';

  @override
  String get statsKpiFinished => 'FINISHED';

  @override
  String get statsKpiReading => 'READING';

  @override
  String get statsKpiPace => 'PACE';

  @override
  String get statsUnitDay => 'd';

  @override
  String get statsUnitBook => 'book';

  @override
  String get statsUnitBooks => 'books';

  @override
  String get statsUnitPagesPerSession => 'p./session';

  @override
  String get statsAuthorsHeadlineOne => 'One author keeps you company';

  @override
  String get statsAuthorsHeadlineTwo => 'Two authors keep you company';

  @override
  String get statsAuthorsHeadlineThree => 'Three authors keep you company';

  @override
  String get statsEyebrowPagesPerMonth => 'PAGES PER MONTH';

  @override
  String get statsEyebrowCurrentRhythm => 'PACE — CURRENT BOOK';

  @override
  String get statsEyebrowGenres => 'GENRE BREAKDOWN';

  @override
  String get statsEyebrowWhen => 'WHEN DO YOU READ?';

  @override
  String get statsHeadlineWeeklySlots =>
      'Your favorite reading slots of the week';

  @override
  String get statsEyebrowAuthors => 'YOUR AUTHORS';

  @override
  String statsBooksReadOne(int count) {
    return '$count book read';
  }

  @override
  String statsBooksReadMany(int count) {
    return '$count books read';
  }

  @override
  String get detailsTitle => 'Details';

  @override
  String get goalsQtyTitle => 'Quantity goal';

  @override
  String get goalsQtySubtitle =>
      'How many books do you want to read this year?';

  @override
  String get goalsRegTitle => 'Consistency goals';

  @override
  String get goalsRegSubtitle =>
      'Consistency is key. Choose what motivates you.';

  @override
  String get goalsQualTitle => 'Quality goals';

  @override
  String get goalsQualSubtitle => 'Give your reading a purpose.';

  @override
  String get goalsPreset6 => '6 books a year';

  @override
  String get goalsPresetSoft => 'Easy / beginner';

  @override
  String goalsBooksPerYear(int count) {
    return '$count books/year';
  }

  @override
  String get goalsPresetMonthly1 => '1 book a month';

  @override
  String get goalsPresetMonthly2 => '2 books a month';

  @override
  String get goalsPresetWeekly => '1 book a week';

  @override
  String goalsTimeMinPerDay(int minutes) {
    return '~$minutes min/day';
  }

  @override
  String get goalsTimeHourPerDay => '~1h/day';

  @override
  String get goalsDaysPerWeekHeader => 'Reading days per week';

  @override
  String goalsDaysCount(int count) {
    return '$count days';
  }

  @override
  String get goalsFlowHeader => 'Keep a streak of';

  @override
  String get goalsMinutesHeader => 'Reading minutes per day';

  @override
  String goalsMinutesCount(int count) {
    return '$count min';
  }

  @override
  String goalsSummaryDaysPerWeek(int count) {
    return 'Read $count days/week';
  }

  @override
  String goalsSummaryFlow(int count) {
    return '$count-day streak';
  }

  @override
  String goalsSummaryMinutes(int count) {
    return '$count min/day';
  }

  @override
  String get goalNonfiction => 'Non-fiction books';

  @override
  String get goalFiction => 'Novels';

  @override
  String get goalFinishStarted => 'Finish the books you started';

  @override
  String get goalDifferentGenres => 'Explore different genres';

  @override
  String get readingSessionTitle => 'Reading session';

  @override
  String get readingInProgressEllipsis => 'Reading in progress...';

  @override
  String get startAReading => 'Start reading';

  @override
  String get myReadingSheet => 'My reading sheet';

  @override
  String aiAnalyzingAnnotations(int count) {
    return 'AI is analyzing your $count annotations...';
  }

  @override
  String get sheetMainThemes => 'Main themes';

  @override
  String get sheetThoughtProgression => 'Progression of thought';

  @override
  String get sheetPersonalSynthesis => 'Personal synthesis';

  @override
  String get deleteAnnotationQuestion => 'Delete this annotation?';

  @override
  String fasterThanAverage(int percent) {
    return '+$percent% faster';
  }

  @override
  String slowerThanAverage(int percent) {
    return '$percent% slower';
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
    return 'I just read $pages pages of \"$title\"$author in $duration! 📚\n\n#LexDay #Reading\n$url';
  }

  @override
  String get groupCommentFallback => 'left a comment';

  @override
  String get flowAutoProtectPremium =>
      'Your streak will be protected automatically, or use the manual freeze.';

  @override
  String get flowAutoProtectFree =>
      'Your streak will be protected automatically if you don\'t read today.';

  @override
  String get flowLimitReachedPremium =>
      'Consecutive-day limit reached. Read today to protect your streak!';

  @override
  String get flowLimitReachedFree =>
      'Auto-freezes used up this month. Read today to protect your streak!';

  @override
  String flowFreezeInfoPremium(int max) {
    return 'Your streak is protected automatically if you don\'t read. Max $max consecutive days without reading.';
  }

  @override
  String flowFreezeInfoFree(int max) {
    return '2 auto-freezes/month. Max $max consecutive day(s) without reading.';
  }

  @override
  String get notifChannelMonthly => 'Monthly recap';

  @override
  String get notifChannelMonthlyDesc =>
      'Monthly notification to check your reading recap';

  @override
  String get notifChannelChallenge => 'Challenge start';

  @override
  String get notifChannelChallengeDesc =>
      'Notification when a club challenge starts';

  @override
  String get notifChannelStale => 'Session in progress';

  @override
  String get notifChannelStaleDesc =>
      'Reminder when a reading session is left running in the background';

  @override
  String get notifChannelReading => 'Reading reminders';

  @override
  String get notifChannelReadingDesc => 'Daily reminders to read';

  @override
  String monthlyReadyTitle(String month) {
    return 'Your $month recap is ready!';
  }

  @override
  String get monthlyReadyBody => 'Discover your reading stats from last month';

  @override
  String get readingReminderTitle => '📚 Time to read!';

  @override
  String get readingReminderBody =>
      'Take a few minutes to get ahead in your book';

  @override
  String get goalLabelBooksPerYear => 'Books per year';

  @override
  String get goalLabelDaysPerWeek => 'Reading days / week';

  @override
  String get goalLabelStreakTarget => 'Target streak';

  @override
  String get goalLabelMinutesPerDay => 'Reading minutes / day';

  @override
  String get goalLabelDifferentGenres => 'Different genres';

  @override
  String goalUnitBooks(int count) {
    return '$count books';
  }

  @override
  String goalUnitDaysPerWeek(int count) {
    return '$count days/wk';
  }

  @override
  String goalUnitNovels(int count) {
    return '$count novels';
  }

  @override
  String goalUnitGenres(int count) {
    return '$count genres';
  }

  @override
  String get goalUnitAll => 'All';

  @override
  String suggReasonFriendReads(String name) {
    return '$name is reading this book';
  }

  @override
  String suggReasonFriendsReading(int count) {
    return '$count of your friends are reading this book';
  }

  @override
  String get suggReasonPopularFriends => 'Popular with your friends';

  @override
  String get suggReasonSameAuthor => 'By the same author as your last book';

  @override
  String suggReasonLiked(String title) {
    return 'Suggested because you liked \"$title\"';
  }

  @override
  String suggReasonUsersAdded(int count) {
    return '$count readers added this book';
  }

  @override
  String suggReasonGenre(String genre) {
    return 'Because you like the $genre genre';
  }

  @override
  String get suggReasonAI => 'Recommended by AI';

  @override
  String wrpFinalSummary(int books, int hours, int sessions) {
    return 'An exceptional year.\n$books books. $hours hours. $sessions sessions.';
  }

  @override
  String get wrpLabelFlow => 'streak';

  @override
  String wrpShareMyWrapped(int year) {
    return 'Share my $year Wrapped';
  }

  @override
  String wrpShareText(int year, String time, int books, int flow, int rank) {
    return 'My $year Wrapped on LexDay:\n$time of reading\n$books books finished\n$flow-day streak!\nTop $rank% of readers';
  }

  @override
  String get wrpCopied => 'Copied to clipboard!';

  @override
  String wrpBravo(String name) {
    return 'Well done, $name';
  }

  @override
  String get wrpReaderProfile => 'Your reader profile';

  @override
  String wrpNightPeak(int percent, String hour) {
    return '$percent% of your sessions after 9 pm\nYour peak hour: $hour';
  }

  @override
  String get wrpActiveDays => 'Active days';

  @override
  String get wrpOutOf365 => 'out of 365';

  @override
  String get wrpBestFlow => 'Best streak';

  @override
  String get wrpSessionRecord => 'Session record';

  @override
  String get wrpSessionsLabel => 'Sessions';

  @override
  String wrpAvgMinutes(int minutes) {
    return '$minutes min on average';
  }

  @override
  String get wrpAmongCommunity => 'Among the LexDay community';

  @override
  String get wrpMostDevoted => 'of the most dedicated readers';

  @override
  String get wrpMetricReadingTime => 'Reading time';

  @override
  String get wrpMetricBooksFinished => 'Books finished';

  @override
  String get wrpMetricLongestFlow => 'Longest streak';

  @override
  String get wrpMetricNightSessions => 'Night sessions';

  @override
  String wrpHumanizedHours(int hours) {
    return 'That is $hours hours of pure reading';
  }

  @override
  String wrpHumanizedDays(int days, int hours) {
    return 'That is $days days and $hours hours of pure reading';
  }

  @override
  String get annivNewBadge => 'You have a new badge!';

  @override
  String get annivTapToDiscover => 'Tap to discover it';

  @override
  String get annivDiscover => 'Discover ✨';

  @override
  String get annivBookRead => 'book read';

  @override
  String get annivBooksRead => 'books read';

  @override
  String get annivHoursReading => 'h of reading';

  @override
  String get annivConsecutiveDay => 'consecutive day';

  @override
  String get annivConsecutiveDaysMax => 'max consecutive days';

  @override
  String get annivComment => 'comment';

  @override
  String get annivComments => 'comments';

  @override
  String annivYearsOneShare(String icon, String url) {
    return '1 year on LexDay! $icon #LexDay\n$url';
  }

  @override
  String annivYearsManyShare(int years, String icon, String url) {
    return '$years years on LexDay! $icon #LexDay\n$url';
  }

  @override
  String wrpShareMonthly(String month) {
    return 'Share my $month Wrapped';
  }

  @override
  String wrpMonthWas(String month) {
    return '$month was\n';
  }

  @override
  String get wrpGreatMonth => 'a great month';

  @override
  String get wrpQuietMonth => 'a quiet month';

  @override
  String get notifYourReading => 'your reading';

  @override
  String get notifYourClub => 'your club';

  @override
  String notifLiked(String name, String title) {
    return '$name liked your reading of $title';
  }

  @override
  String notifCommented(String name, String title) {
    return '$name commented on your reading of $title';
  }

  @override
  String notifReplied(String name, String title) {
    return '$name replied to your comment on $title';
  }

  @override
  String notifFriendRequest(String name) {
    return '$name sent you a friend request';
  }

  @override
  String notifGroupJoin(String name, String group) {
    return '$name wants to join $group';
  }

  @override
  String wrpPeriodSameMonth(int start, int end, String month) {
    return 'From $month $start to $end';
  }

  @override
  String wrpPeriodTwoMonths(
    int startDay,
    String startMonth,
    int endDay,
    String endMonth,
  ) {
    return 'From $startMonth $startDay to $endMonth $endDay';
  }

  @override
  String wrpMilestoneFlow(int days) {
    return '$days-day streak';
  }

  @override
  String wrpMilestoneMarathon(String duration) {
    return 'Marathon session of $duration';
  }

  @override
  String wrpMilestoneBestMonth(int count) {
    return 'Most productive month — $count books';
  }

  @override
  String get unstableConnectionRetry =>
      'Unstable connection, try again in a moment.';

  @override
  String loadingErrorWithMessage(String message) {
    return 'Error while loading: $message';
  }

  @override
  String get pymkEmptyTitle => 'No suggestions for now';

  @override
  String get pymkEmptyBody =>
      'Read a few books, join a club or add friends so we can suggest readers you have things in common with.';

  @override
  String get pymkMutualFriendsOne => '1 mutual friend';

  @override
  String pymkMutualFriendsMany(int count) {
    return '$count mutual friends';
  }

  @override
  String get pymkCommonBooksOne => '1 book in common';

  @override
  String pymkCommonBooksMany(int count) {
    return '$count books in common';
  }

  @override
  String get pymkSameClub => 'Member of the same club';

  @override
  String pymkCommonClubs(int count) {
    return '$count clubs in common';
  }

  @override
  String get pymkSameGenre => 'Same favorite genre';

  @override
  String pymkCommonGenres(int count) {
    return '$count genres in common';
  }

  @override
  String get splashTagline => 'ONE PAGE. EVERY DAY.';

  @override
  String get motivatedReader => 'Motivated reader';

  @override
  String motivatedSince(String duration) {
    return 'Motivated reader for $duration';
  }

  @override
  String get durDaysOne => '1 day';

  @override
  String durDaysMany(int count) {
    return '$count days';
  }

  @override
  String get durWeeksOne => '1 week';

  @override
  String durWeeksMany(int count) {
    return '$count weeks';
  }

  @override
  String durMonths(int count) {
    return '$count months';
  }

  @override
  String get durYearsOne => '1 year';

  @override
  String durYearsMany(int count) {
    return '$count years';
  }

  @override
  String durAnd(String a, String b) {
    return '$a and $b';
  }

  @override
  String get flowStatusUnlimited => 'Unlimited auto-freeze';

  @override
  String flowStatusLimitDays(int max) {
    return 'Limit of $max consecutive days reached';
  }

  @override
  String flowStatusRemaining(int count) {
    return '$count auto-freeze(s) left this month';
  }

  @override
  String flowStatusExhausted(int days) {
    return 'Auto-freezes used up (renews in $days d)';
  }

  @override
  String get flowStatusLimitReached => 'Consecutive-day limit reached';

  @override
  String get suggTypeSameAuthor => 'By the same author';

  @override
  String get suggTypeSimilarGenre => 'Similar genre';

  @override
  String get suggTypeRecommended => 'Recommended';

  @override
  String get suggTypeTrending => 'Trending';

  @override
  String get oneDay => '1 day';

  @override
  String sharePagesMinutes(int pages, String minutes) {
    return '$pages pages · $minutes min';
  }

  @override
  String get communityCatFlow => 'Reading streak';

  @override
  String get badgeShareFollow => 'Follow my reading on lexday.app';

  @override
  String get badgeUnlockedBanner => 'BADGE UNLOCKED';

  @override
  String badgeRemainingOne(String unit) {
    return 'Just 1 $unit left';
  }

  @override
  String badgeRemainingMany(int count, String unit) {
    return 'Only $count $unit left';
  }

  @override
  String badgeNearHoursMinutes(int hours, String minutes) {
    return '${hours}h$minutes to go';
  }

  @override
  String badgeNearHours(int hours) {
    return '${hours}h to go';
  }

  @override
  String badgeNearMinutes(int minutes) {
    return '$minutes min to go';
  }

  @override
  String badgeShareText(String name, String url) {
    return 'I just unlocked the \"$name\" badge 🏆 #LexDay\n$url';
  }

  @override
  String get shareOn => 'Share on';

  @override
  String get flowCannotFreezeFuture => 'Cannot freeze a future date';

  @override
  String genericErrorOccurred(String message) {
    return 'An error occurred: $message';
  }

  @override
  String get reminderChannelFirstSession => 'First reading reminder';

  @override
  String get reminderChannelFirstSessionDesc =>
      'A single reminder to start your first reading session';

  @override
  String get reminderChannelNextVolume => 'Next volume';

  @override
  String get reminderChannelNextVolumeDesc =>
      'Reminder to continue with the next volume of a series';

  @override
  String pageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get saveError => 'Error while saving';

  @override
  String get anniv1Name => 'First Candle 🌱';

  @override
  String get anniv2Name => 'Loyal Reader 📖';

  @override
  String get anniv3Name => 'Page Sage 🦉';

  @override
  String get anniv4Name => 'Literary Star ✨';

  @override
  String get anniv5Name => 'Living Legend 👑';

  @override
  String get anniv1Desc =>
      'You planted the seed. One year of shared reads, inspiring sessions and discoveries.';

  @override
  String get anniv2Desc =>
      'Two years already! Your passion for reading isn\'t fading. You\'re one of the pillars of the community.';

  @override
  String get anniv3Desc =>
      'Three years of literary wisdom. Your journey inspires new readers joining the adventure.';

  @override
  String get anniv4Desc =>
      'Four years of stars in your eyes. Your consistency is remarkable, you shine in the LexDay galaxy.';

  @override
  String get anniv5Desc =>
      'Five years. You\'re a legend. Books transformed you and you transformed this community.';

  @override
  String get anniversaryYearSingular => 'YEAR';

  @override
  String get anniversaryYearPlural => 'YEARS';

  @override
  String get themeSageName => 'Sage';

  @override
  String get themeInkName => 'Ink';

  @override
  String get themeTerraName => 'Terra';

  @override
  String get themeLavenderName => 'Lavender';

  @override
  String get themeForestName => 'Forest';

  @override
  String get themeDawnName => 'Dawn';

  @override
  String get themeSageDesc => 'Cosy reading, LexDay default';

  @override
  String get themeInkDesc => 'Classic library';

  @override
  String get themeTerraDesc => 'Coffee-shop reading, autumnal';

  @override
  String get themeLavenderDesc => 'Soft, romantic';

  @override
  String get themeForestDesc => 'Nature, contemplative';

  @override
  String get themeDawnDesc => 'Vibrant, modern';

  @override
  String rsTitleByAuthor(String title, String author) {
    return '$title by $author';
  }

  @override
  String rsShareHeader(String book) {
    return '📖 My reading sheet for $book';
  }

  @override
  String rsAnnotationsAnalyzed(int count) {
    return '$count annotations analyzed by AI';
  }

  @override
  String rsThemesLine(String themes) {
    return 'Themes: $themes';
  }

  @override
  String rsSheetHeading(String book) {
    return 'READING SHEET — $book';
  }

  @override
  String get rsTakeaways => 'KEY TAKEAWAYS';

  @override
  String get rsMainThemes => 'MAIN THEMES';

  @override
  String get rsQuotes => 'NOTABLE QUOTES';

  @override
  String get rsQuestions => 'OPEN QUESTIONS';

  @override
  String get rsProgression => 'EVOLUTION OF THOUGHT';

  @override
  String get rsSynthesis => 'PERSONAL SYNTHESIS';

  @override
  String rsGeneratedBy(String url) {
    return 'Generated by LexDay — $url';
  }

  @override
  String get rsCopied => 'Sheet copied to clipboard';

  @override
  String get recapCardTitle => 'Keep a trace of this book';

  @override
  String get recapCardBody =>
      'Answer 3 questions, typed or spoken. Muse turns them into your reading sheet and reminds you of the essentials later.';

  @override
  String get recapFirstFree => 'First sheet free';

  @override
  String get recapStart => 'Create my sheet';

  @override
  String get recapView => 'View my sheet';

  @override
  String get recapQuestion1 =>
      'If you told a friend about this book, what would you say?';

  @override
  String get recapQuestion2 => 'Which moment or idea struck you the most?';

  @override
  String get recapQuestion3 => 'What would you like not to forget?';

  @override
  String get recapAnswerHint => 'A few sentences are enough';

  @override
  String get recapDictate => 'Answer by voice';

  @override
  String get recapStopDictation => 'Stop';

  @override
  String get recapNext => 'Next';

  @override
  String get recapSkip => 'Skip';

  @override
  String get recapBack => 'Back';

  @override
  String get recapGenerating => 'Muse is writing your sheet…';

  @override
  String get recapTooShort =>
      'Tell me a little more: a sentence or two is enough.';

  @override
  String get recapError =>
      'The sheet could not be created. Your answers are saved, please try again.';

  @override
  String get recapVoiceError =>
      'Dictation did not work. Try again or type your answer.';

  @override
  String get recapEditAnswers => 'Edit my answers';

  @override
  String get recapReminderToggle => 'Remind me of the essentials';

  @override
  String get recapReminderDetail => 'In a week, then in a month';

  @override
  String get recapReminderDenied =>
      'Allow LexDay notifications in your phone settings.';

  @override
  String recapReminderTitle(String title) {
    return 'Remember “$title”?';
  }

  @override
  String get reminderChannelBookRecap => 'Reading sheet reminders';

  @override
  String get reminderChannelBookRecapDesc =>
      'The essentials of a finished book, a week and a month later';

  @override
  String get sheetQuotes => 'Standout quotes';

  @override
  String get ffFreeReadingSheet => '1 free';

  @override
  String get storyRecallCardTitle => 'Where was I?';

  @override
  String get storyRecallCardBody =>
      'Muse reminds you of the story and characters up to your page, spoiler-free.';

  @override
  String storyRecallFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free recaps',
      one: '1 free recap',
    );
    return '$_temp0';
  }

  @override
  String get storyRecallStart => 'Refresh my memory';

  @override
  String get storyRecallPageLabel => 'What page are you on?';

  @override
  String get storyRecallTotalLabel => 'Number of pages in the book';

  @override
  String get storyRecallPageInvalid => 'Check the page number.';

  @override
  String get storyRecallLoading =>
      'Muse is going over the story up to your page…';

  @override
  String get storyRecallLoadingDetail =>
      'The first time for a book can take up to a minute.';

  @override
  String get storyRecallLatest => 'Most recently';

  @override
  String get storyRecallEarlier => 'Before that';

  @override
  String get storyRecallCharacters => 'Who was that again?';

  @override
  String get storyRecallSearch => 'Search for a character';

  @override
  String get storyRecallNoCharacter =>
      'I don\'t have that name in what you\'ve read so far.';

  @override
  String get storyRecallUnknownTitle => 'I don\'t know this book well enough';

  @override
  String get storyRecallUnknownBody =>
      'Rather than make things up or spoil what\'s next, I\'d rather say nothing. This recap doesn\'t count.';

  @override
  String get storyRecallEarlyTitle => 'You\'re still at the very beginning';

  @override
  String get storyRecallEarlyBody =>
      'Come back after a few chapters and I\'ll have something to refresh your memory. This recap doesn\'t count.';

  @override
  String get storyRecallError =>
      'The recap couldn\'t be prepared. Try again in a moment.';

  @override
  String get storyRecallLimit =>
      'You\'ve asked about many new books today. Try again tomorrow.';

  @override
  String get storyRecallDisclaimer =>
      'Muse relies on summaries found online and can make mistakes. She stops a little before your page.';

  @override
  String get storyRecallChangePage => 'Change page';

  @override
  String storyRecallUpToPage(int page) {
    return 'Up to page $page';
  }

  @override
  String get ffTitleStoryRecall => 'Where was I?';

  @override
  String get ffDescStoryRecall =>
      'Pick a book back up with a spoiler-free recap up to your page';

  @override
  String get ffFreeStoryRecall => '2 free';

  @override
  String get ffPremStoryRecall => 'Unlimited';

  @override
  String get ambienceTitle => 'Reading soundscape';

  @override
  String get ambienceNone => 'No sound';

  @override
  String get ambienceRain => 'Rain';

  @override
  String get ambienceFireplace => 'Fireplace';

  @override
  String get ambienceCafe => 'Café';

  @override
  String get ambienceStream => 'Stream';

  @override
  String get ambienceSummerNight => 'Summer night';

  @override
  String get ambiencePreviewHint => '20-second preview';

  @override
  String get ambienceUnlock => 'Unlock';

  @override
  String get ambienceSleepTitle => 'Fades out';

  @override
  String get ambienceSleepSession => 'End of session';

  @override
  String ambienceSleepMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get ambienceCredit =>
      'Rain: “rain ambience” by alex36917 (freesound.org), CC BY 4.0, edited.';

  @override
  String get ffTitleAmbience => 'Reading soundscapes';

  @override
  String get ffDescAmbience =>
      'Read with a fireplace, a café, a stream or a summer night in the background';

  @override
  String get ffFreeAmbience => 'Rain';

  @override
  String get ffPremAmbience => '5 soundscapes';

  @override
  String badgeUnlockedBy(String name) {
    return 'Unlocked by $name';
  }

  @override
  String get badgeReactPrompt => 'React to this badge';

  @override
  String badgeReactedNotif(String name, String badge) {
    return '$name reacted to your “$badge” badge';
  }

  @override
  String get badgeDescriptionError => 'The description could not be loaded.';

  @override
  String get onboardingSearchByTitleOrAuthor => 'Or search by title or author';

  @override
  String get onboardingNoResultHint =>
      'Check the spelling, or try the book title.';

  @override
  String get bookNotFoundAddManually => 'Can\'t find it? Add it manually';

  @override
  String get googleSignInInterrupted =>
      'Google sign-in didn\'t complete. Try again, or create your account with your email.';

  @override
  String get googleSignInFailed =>
      'Couldn\'t sign in with Google. Try again, or use your email.';

  @override
  String get googleSignInNetworkError =>
      'No internet connection. Check your network and try again.';

  @override
  String get orSignUpWithEmail => 'or with your email';

  @override
  String get clubDiscussions => 'Discussions';

  @override
  String get clubDiscussBook => 'Discuss';

  @override
  String get clubNewDiscussion => 'Talk about a book';

  @override
  String get clubDiscussionsEmpty =>
      'Start the first discussion: pick a book and say what you think of it.';

  @override
  String get clubChooseCurrentBook => 'Choose a book';

  @override
  String get clubChangeCurrentBook => 'Change';

  @override
  String get clubRemoveCurrentBook => 'Remove';

  @override
  String clubMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '1 message',
      zero: 'No messages',
    );
    return '$_temp0';
  }

  @override
  String get clubMessageHint => 'Your thoughts, a question…';

  @override
  String get clubNoMessagesTitle => 'No one has talked about this book yet';

  @override
  String get clubNoMessagesHint =>
      'A question or a first impression is enough to get started.';

  @override
  String get clubSpoilerMark => 'Contains a spoiler';

  @override
  String clubSpoilerUpTo(int page) {
    return 'Spoiler up to page $page';
  }

  @override
  String clubSpoilerHidden(int page) {
    return 'Spoiler: about page $page. Tap to read anyway.';
  }

  @override
  String get clubSpoilerMaskedShort => 'Hidden message (spoiler)';

  @override
  String get clubSpoilerPageTitle => 'Up to which page?';

  @override
  String get clubSpoilerPageHelp =>
      'Your message will be hidden from anyone who hasn\'t reached this page yet.';

  @override
  String get clubPageLabel => 'Page';

  @override
  String get clubMessageNotPublished => 'Not published';

  @override
  String get clubMessageError => 'Couldn\'t send the message. Try again.';

  @override
  String get clubMessageDelete => 'Delete message';

  @override
  String get clubMessageReport => 'Report message';

  @override
  String get clubJoinToTalk => 'Join the club to take part in the discussion.';

  @override
  String get clubPublicNotice =>
      'Public club: any reader can read this discussion.';

  @override
  String get clubLoadOlder => 'See older messages';

  @override
  String get clubDiscussionLoadError => 'Couldn\'t load the discussion.';

  @override
  String get clubRetry => 'Try again';

  @override
  String clubInvitedYou(String club, String name) {
    return '$name invited you to join “$club”';
  }

  @override
  String get clubInvitationDecline => 'Decline';

  @override
  String clubTalkedAbout(String club, String name, String title) {
    return '$name is talking about “$title” in $club';
  }

  @override
  String clubRepliedToYou(String name, String title) {
    return '$name replied to you about “$title”';
  }
}
