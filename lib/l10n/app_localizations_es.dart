// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navFeed => 'Feed';

  @override
  String get navLibrary => 'Biblio';

  @override
  String get navMuse => 'Muse';

  @override
  String get navClub => 'Club';

  @override
  String get navProfile => 'Mi espacio';

  @override
  String get tutorialDashboardTitle => 'Tu resumen del día';

  @override
  String get tutorialDashboardDescription =>
      'Tu racha, los minutos de hoy y las páginas de la semana — un vistazo para seguir tu progreso.';

  @override
  String get tutorialFeedTitle => 'Tu feed';

  @override
  String get tutorialFeedDescription =>
      'Aquí encuentras la actividad de tus amigos, las tendencias y tus lecturas en curso.';

  @override
  String get tutorialMuseTitle => 'Muse, tu coach IA';

  @override
  String get tutorialMuseDescription =>
      'Chatea con Muse para recibir recomendaciones, resúmenes o hablar de tus lecturas.';

  @override
  String get tutorialFabTitle => 'Empieza a leer';

  @override
  String get tutorialFabDescription =>
      'Pulsa aquí para iniciar una sesión de lectura — cronometramos por ti.';

  @override
  String get tutorialProfileTitle => 'Tu espacio';

  @override
  String get tutorialProfileDescription =>
      'Tus estadísticas, insignias, objetivos y ajustes están aquí.';

  @override
  String get tutorialNext => 'Siguiente';

  @override
  String get tutorialDone => 'Hecho';

  @override
  String get tutorialSkip => 'Omitir';

  @override
  String get kindleSyncedAutomatically => 'Kindle sincronizado automáticamente';

  @override
  String get kindleSessionExpired =>
      'Tu sesión de Kindle ha caducado, vuelve a conectarte para seguir sincronizando';

  @override
  String get kindleReconnect => 'Reconectar';

  @override
  String get kindleStopSyncing => 'Dejar de sincronizar';

  @override
  String get kindleSyncDisabled =>
      'Sincronización de Kindle desactivada. Puedes reactivarla en los ajustes.';

  @override
  String get sessionSourceKindle => 'Leído en Kindle · tiempo estimado';

  @override
  String kindleSessionsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lecturas Kindle añadidas',
      one: 'Tu lectura Kindle se ha añadido',
    );
    return '$_temp0';
  }

  @override
  String get enterEmailToReset => 'Introduce tu email para restablecer';

  @override
  String get emailSentCheckInbox =>
      'Email enviado, revisa tu bandeja de entrada.';

  @override
  String get errorSendingEmail => 'Error al enviar el email';

  @override
  String tooManyAttemptsRetryIn(int seconds) {
    return 'Demasiados intentos. Reintenta en ${seconds}s';
  }

  @override
  String get emailAndPasswordRequired => 'Email y contraseña requeridos';

  @override
  String get loginFailed => 'Inicio de sesión fallido';

  @override
  String get unknownError => 'Error desconocido';

  @override
  String get errorSignInApple => 'Error al iniciar sesión con Apple';

  @override
  String get errorSignInGoogle => 'Error al iniciar sesión con Google';

  @override
  String get welcomeBack => 'Bienvenido de nuevo,';

  @override
  String get reader => 'lector.';

  @override
  String get email => 'EMAIL';

  @override
  String get emailLower => 'Email';

  @override
  String get password => 'CONTRASEÑA';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get continueReading => 'Continuar leyendo';

  @override
  String get or => 'o';

  @override
  String get newToLexDay => '¿Nuevo en LexDay? ';

  @override
  String get createAnAccount => 'Crear una cuenta';

  @override
  String get continueWithoutAccount => 'Continuar sin cuenta';

  @override
  String get guestModeBannerTitle => 'Modo invitado';

  @override
  String get guestModeBannerSubtitle =>
      'Crea una cuenta para disfrutar de todas las funciones.';

  @override
  String get guestRequireAccountTitle => 'Crea una cuenta gratis';

  @override
  String get sessionExpiredReconnect =>
      'Tu sesión ha caducado, vuelve a iniciar sesión.';

  @override
  String get guestRequireAccountSubtitle =>
      'Esta acción requiere una cuenta LexDay. Crea la tuya en segundos para continuar.';

  @override
  String get guestSignUpCta => 'Crear cuenta';

  @override
  String get guestSignInCta => 'Ya tengo una cuenta';

  @override
  String get guestCancelCta => 'Más tarde';

  @override
  String get emailAlreadyUsed => 'Email ya en uso';

  @override
  String get emailAlreadyUsedMessage =>
      'Este email ya está asociado a una cuenta existente. ¿Deseas restablecer tu contraseña?';

  @override
  String get back => 'Volver';

  @override
  String get reset => 'Restablecer';

  @override
  String get resetEmailSent =>
      'Email de restablecimiento enviado. Revisa tu bandeja.';

  @override
  String get passwordMin8Chars =>
      'La contraseña debe tener al menos 8 caracteres';

  @override
  String get passwordRequirements =>
      'La contraseña debe contener mayúscula, minúscula y número';

  @override
  String get resetNewPasswordTitle => 'Nueva contraseña';

  @override
  String get resetNewPasswordHeading => 'Elige una nueva contraseña';

  @override
  String get resetNewPasswordSubtitle =>
      'Introduce tu nueva contraseña a continuación.';

  @override
  String get newPasswordLabel => 'Nueva contraseña';

  @override
  String get confirmPasswordLabel => 'Confirma la contraseña';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get updatePasswordButton => 'Actualizar la contraseña';

  @override
  String get passwordUpdatedSuccess => 'Contraseña actualizada.';

  @override
  String get mustAcceptTerms => 'Debes aceptar las condiciones de uso';

  @override
  String get accountCreatedCheckEmail => 'Cuenta creada, revisa tus emails.';

  @override
  String get createAccountTitle => 'Crear una cuenta';

  @override
  String get joinLexDay => 'Únete a LexDay';

  @override
  String get enterInfoToStart => 'Introduce tus datos para empezar a leer';

  @override
  String get name => 'Nombre';

  @override
  String get yourName => 'Tu nombre';

  @override
  String get yourEmail => 'tu.email@mail.com';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get createAccount => 'Crear una cuenta';

  @override
  String get alreadyHaveAccount => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get legalNotices => 'Avisos legales';

  @override
  String get emailSent => 'Email enviado';

  @override
  String get checkYourEmail => 'Revisa tu email';

  @override
  String get confirmEmailSent =>
      'Te hemos enviado un enlace para confirmar tu dirección de email.';

  @override
  String confirmEmailSentTo(String email) {
    return 'Hemos enviado un enlace a $email. Pulsa para activar tu cuenta.';
  }

  @override
  String get iConfirmedMyEmail => 'He confirmado mi email';

  @override
  String get resendConfirmationEmail => 'Reenviar el email de confirmación';

  @override
  String resendConfirmationCooldown(int seconds) {
    return 'Reintenta en ${seconds}s';
  }

  @override
  String get resendConfirmationSent =>
      'Email de confirmación reenviado. Revisa tu bandeja.';

  @override
  String resendConfirmationError(String message) {
    return 'No se ha podido reenviar el email: $message';
  }

  @override
  String get emailNotConfirmedTitle => 'Email no confirmado';

  @override
  String get emailNotConfirmedMessage =>
      'Tu cuenta aún no está activada. Pulsa el enlace recibido o solicita uno nuevo.';

  @override
  String get suggestionsForYou => 'Sugerencias para ti';

  @override
  String bookAddedToLibrary(String title) {
    return '$title añadido a tu biblioteca';
  }

  @override
  String get errorAddingBook => 'Error al añadir el libro';

  @override
  String get recentSessions => 'Sesiones recientes';

  @override
  String get recentBadges => 'Insignias recientes';

  @override
  String get friendsActivity => 'Actividad de tus amigos';

  @override
  String get refresh => 'Actualizar';

  @override
  String get friendsNotReadToday => 'Tus amigos aún no han leído hoy';

  @override
  String get noActivityYet => 'Sin actividad aún';

  @override
  String get addFriendsToSeeActivity => '¡Añade amigos para ver sus lecturas!';

  @override
  String get shareInviteText =>
      '📖 ¡Únete a mí en LexDay!\n\n¿Qué estás leyendo? 👀\nhttps://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String errorGeneric(String message) {
    return 'Error: $message';
  }

  @override
  String get myLibrary => 'Mi Biblioteca';

  @override
  String get refreshTooltip => 'Actualizar';

  @override
  String get searchBook => 'Buscar un libro...';

  @override
  String get statusLabel => 'Estado';

  @override
  String get genreLabel => 'Género';

  @override
  String get noBooksInLibrary => 'No hay libros en tu biblioteca';

  @override
  String get scanOrSyncBooks =>
      'Escanea una portada o sincroniza tus libros Kindle';

  @override
  String authorFoundForBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return 'Autor encontrado para $count libro$_temp0';
  }

  @override
  String get noAuthorFound => 'Ningún autor encontrado';

  @override
  String get errorSearchingAuthors => 'Error al buscar autores';

  @override
  String get searchingInProgress => 'Buscando...';

  @override
  String get searchMissingAuthors => 'Buscar autores faltantes';

  @override
  String get settings => 'Ajustes';

  @override
  String get profileSection => 'Perfil';

  @override
  String get editName => '✏️ Editar nombre';

  @override
  String get uploadingPhoto => '📸 Subiendo...';

  @override
  String get changeProfilePicture => '📸 Cambiar foto de perfil';

  @override
  String get subscriptionSection => 'Suscripción';

  @override
  String get upgradeToPremium => 'Pasar a Premium';

  @override
  String get freeTrial => 'Prueba gratuita';

  @override
  String freeTrialUntil(String date) {
    return 'Prueba gratuita (hasta el $date)';
  }

  @override
  String get premiumActive => 'Premium activo';

  @override
  String premiumActiveUntil(String date) {
    return 'Premium activo (hasta el $date)';
  }

  @override
  String get manageSubscriptionTitle => 'Gestionar mi suscripción';

  @override
  String manageSubscriptionButton(String store) {
    return 'Gestionar en $store';
  }

  @override
  String manageSubscriptionHint(String store) {
    return 'Para modificar o cancelar tu suscripción, abre el gestor de suscripciones de $store. La cancelación surtirá efecto al final del período en curso.';
  }

  @override
  String get subPlanLabel => 'Plan';

  @override
  String get subPriceLabel => 'Precio';

  @override
  String get subStartDateLabel => 'Suscrito desde';

  @override
  String get subNextRenewalLabel => 'Próxima renovación';

  @override
  String get subEndsOnLabel => 'Finaliza el';

  @override
  String get subAutoRenewLabel => 'Renovación automática';

  @override
  String get enabled => 'Activada';

  @override
  String get disabled => 'Desactivada';

  @override
  String get noActiveSubscription => 'Sin suscripción activa';

  @override
  String get noActiveSubscriptionHint =>
      'Estás usando LexDay en su versión gratuita. Pásate a Premium para desbloquear todas las funciones.';

  @override
  String get purchasesRestored => 'Compras restauradas con éxito';

  @override
  String get noPurchasesToRestore => 'No hay compras para restaurar';

  @override
  String get privacySection => 'Privacidad';

  @override
  String get privateProfile => '🔒 Perfil privado';

  @override
  String get statsHidden => 'Tus estadísticas están ocultas';

  @override
  String get statsPublic => 'Tus estadísticas son públicas';

  @override
  String get privateProfileInfoOn =>
      'Los demás usuarios solo verán tu nombre y foto de perfil.';

  @override
  String get privateProfileInfoOff =>
      'Los demás usuarios podrán ver tus insignias, libros, flow y estadísticas.';

  @override
  String get hideReadingHours => '⏱️ Ocultar horas de lectura';

  @override
  String get readingHoursHidden => 'Tus horas de lectura están ocultas';

  @override
  String get readingHoursVisible => 'Tus horas de lectura son visibles';

  @override
  String get readingHoursInfo =>
      'Los demás usuarios no verán tu tiempo total de lectura.';

  @override
  String get profilePrivateEnabled =>
      'Perfil privado activado. Solo tus amigos verán tus estadísticas.';

  @override
  String get profilePublicEnabled =>
      'Perfil público activado. Todos pueden ver tus estadísticas.';

  @override
  String get readingHoursHiddenSnack => 'Horas de lectura ocultas.';

  @override
  String get readingHoursVisibleSnack => 'Horas de lectura visibles.';

  @override
  String get readingSection => 'Lectura';

  @override
  String get editReadingGoal => '🎯 Editar objetivo de lectura';

  @override
  String get flowNotifications => '🔔 Notificaciones de flow';

  @override
  String get kindleSection => 'Kindle';

  @override
  String get resyncKindle => '📚 Resincronizar Kindle';

  @override
  String get connectKindle => '📚 Conectar Kindle';

  @override
  String lastSync(String date) {
    return '✅ Última sync: $date';
  }

  @override
  String get autoSync => 'Sync automática';

  @override
  String get kindleAutoSyncDescription =>
      'Sincroniza tus libros Kindle al abrir la app';

  @override
  String get kindleSyncedSuccess => '¡Kindle sincronizado con éxito!';

  @override
  String get kindleDisconnect => 'Desconectar mi Kindle';

  @override
  String get kindleDisconnectConfirmTitle => '¿Desconectar cuenta Kindle?';

  @override
  String get kindleDisconnectConfirmMessage =>
      'Los libros ya importados se conservarán en tu biblioteca LexDay. Se borrarán las cookies de sesión, la caché local y tus estadísticas Kindle.';

  @override
  String get kindleDisconnectedSuccess => 'Cuenta Kindle desconectada';

  @override
  String get notionSection => 'Notion';

  @override
  String connectedTo(String name) {
    return 'Conectado a $name';
  }

  @override
  String get notionSheetsDescription =>
      'Tus fichas de lectura se pueden enviar a Notion';

  @override
  String get reconnect => 'Reconectar';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get connectNotion => '📝 Conectar Notion';

  @override
  String get notionSyncDescription =>
      'Sincroniza tus fichas de lectura IA con una base de Notion';

  @override
  String get disconnectNotionTitle => '¿Desconectar Notion?';

  @override
  String get disconnectNotionMessage =>
      'Tus fichas ya sincronizadas se mantendrán en Notion.';

  @override
  String get notionDisconnected => 'Notion desconectado';

  @override
  String get appearanceSection => 'Apariencia';

  @override
  String get lightTheme => '🌞 Tema claro';

  @override
  String get lightThemeActive => '🌞 Tema claro (activo)';

  @override
  String get darkTheme => '🌙 Tema oscuro';

  @override
  String get darkThemeActive => '🌙 Tema oscuro (activo)';

  @override
  String get systemTheme => '📱 Automático';

  @override
  String get systemThemeActive => '📱 Automático (activo)';

  @override
  String get languageSection => 'Idioma';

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
  String get accountSection => 'Cuenta';

  @override
  String get manageConnections => '🖥️ Gestionar conexiones y dispositivos';

  @override
  String get legalSection => 'Legal';

  @override
  String get termsOfService => '📜 Condiciones de uso';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get legalNoticesItem => '⚖️ Avisos legales';

  @override
  String get logoutTitle => '¿Cerrar sesión?';

  @override
  String get logoutMessage => 'Se cerrará tu sesión. ¿Continuar?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get logout => '❌ Cerrar sesión';

  @override
  String get dangerZone => 'Zona de peligro';

  @override
  String get deleteAccountWarning =>
      'La eliminación de la cuenta es irreversible.';

  @override
  String get deleteMyAccount => 'Eliminar mi cuenta';

  @override
  String get deleteAccountTitle => '¿Eliminar tu cuenta?';

  @override
  String get deleteAccountMessage =>
      'Esta acción es irreversible. Todos tus datos (libros, sesiones de lectura, insignias, amigos, grupos) serán eliminados permanentemente.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get confirmDeletion => 'Confirmar eliminación';

  @override
  String get typeDeleteToConfirm =>
      'Para confirmar, escribe ELIMINAR a continuación:';

  @override
  String get deleteKeyword => 'ELIMINAR';

  @override
  String get deleteForever => 'Eliminar definitivamente';

  @override
  String errorDeletingAccount(String error) {
    return 'Error al eliminar la cuenta: $error';
  }

  @override
  String get editNameTitle => 'Editar nombre';

  @override
  String get displayName => 'Nombre visible';

  @override
  String get save => 'Guardar';

  @override
  String get nameMinLength => 'El nombre debe tener al menos 2 caracteres';

  @override
  String get nameMaxLength => 'El nombre no debe superar los 50 caracteres';

  @override
  String get nameUpdated => '¡Nombre actualizado!';

  @override
  String get takePhoto => 'Tomar una foto';

  @override
  String get chooseFromGallery => 'Elegir de la galería';

  @override
  String get imageTooLarge => 'Imagen demasiado grande. Tamaño máximo: 5MB';

  @override
  String get unsupportedFormat => 'Formato no soportado. Usa JPG, PNG o WebP';

  @override
  String get notConnected => 'No conectado';

  @override
  String get profilePictureUpdated => '✅ ¡Foto de perfil actualizada!';

  @override
  String timeAgoMinutes(int minutes) {
    return 'hace $minutes min';
  }

  @override
  String timeAgoHours(int hours) {
    return 'hace ${hours}h';
  }

  @override
  String timeAgoDays(int days) {
    return 'hace ${days}d';
  }

  @override
  String get libraryEmpty => 'Tu biblioteca está vacía';

  @override
  String get sessionAbandoned => 'Sesión abandonada';

  @override
  String get muse => '💡 Muse';

  @override
  String get newBook => 'Nuevo libro';

  @override
  String get myLibraryFab => 'Mi biblioteca';

  @override
  String get searchEllipsis => 'Buscar...';

  @override
  String get noBookFound => 'Ningún libro encontrado';

  @override
  String get abandonSessionTitle => 'Abandonar la sesión';

  @override
  String get abandonSessionMessage =>
      '¿Realmente quieres abandonar esta sesión de lectura?';

  @override
  String get no => 'No';

  @override
  String get yes => 'Sí';

  @override
  String get leaveSessionTitle => 'Salir de la sesión';

  @override
  String get leaveSessionMessage =>
      'La sesión sigue activa. Podrás terminarla más tarde.';

  @override
  String get stay => 'Quedarse';

  @override
  String get leave => 'Salir';

  @override
  String get sessionInProgress => 'SESIÓN EN CURSO';

  @override
  String get cancelSessionTitle => 'Cancelar la sesión';

  @override
  String get cancelSessionMessage =>
      '¿Estás seguro de que quieres cancelar esta sesión de lectura?';

  @override
  String errorCapture(String error) {
    return 'Error durante la captura: $error';
  }

  @override
  String get errorGoogleBooks => 'Error en la búsqueda de Google Books';

  @override
  String get termsOfServiceTitle => 'Términos del servicio';

  @override
  String get privacyPolicyTitle => 'Política de privacidad';

  @override
  String get legalNoticesTitle => 'Avisos legales';

  @override
  String get iAcceptTerms => 'Acepto las condiciones';

  @override
  String get sessionDuration => 'DURACIÓN DE SESIÓN';

  @override
  String get startPage => 'Página de inicio';

  @override
  String get streakLabel => 'Racha';

  @override
  String streakDays(int days) {
    return '$days días';
  }

  @override
  String get endSessionSlide => 'Terminar la sesión';

  @override
  String get abandonButton => 'Abandonar';

  @override
  String quickStartBanner(String title, int page) {
    return 'Leyendo $title, p. $page';
  }

  @override
  String get quickStartChange => 'Cambiar';

  @override
  String get newAnnotation => 'Nueva anotación';

  @override
  String get annotationText => 'Texto';

  @override
  String get annotationPhoto => 'Foto';

  @override
  String get annotationVoice => 'Voz';

  @override
  String get retakePhoto => 'Repetir la foto';

  @override
  String get extractingText => 'Extrayendo texto...';

  @override
  String get micPermissionRequired => 'Permiso de micrófono requerido';

  @override
  String get tapToRecord => 'Toca para grabar';

  @override
  String get recordingInProgress => 'Grabación en curso...';

  @override
  String get retakeRecording => 'Repetir';

  @override
  String get transcriptionInProgress => 'Transcripción en curso...';

  @override
  String get hintExtractedText => 'Texto extraído (editable)...';

  @override
  String get hintTranscription => 'Transcripción (editable)...';

  @override
  String get hintAnnotation => 'Anota tu pensamiento, una cita...';

  @override
  String get voiceAnnotationSaved => '¡Anotación de voz guardada!';

  @override
  String get annotationSaved => '¡Anotación guardada!';

  @override
  String get transcribing => 'Transcribiendo...';

  @override
  String get pageHint => 'Página';

  @override
  String errorSelection(String error) {
    return 'Error durante la selección: $error';
  }

  @override
  String get pageNotDetected =>
      'Número de página no detectado. Introdúcelo manualmente.';

  @override
  String get pageNotDetectedManual =>
      'Número de página no detectado. Puedes introducirlo manualmente a continuación.';

  @override
  String endPageBeforeStartDetailed(int endPage, int startPage) {
    return 'La página final ($endPage) no puede ser anterior a la página de inicio ($startPage).';
  }

  @override
  String ocrError(String error) {
    return 'Error OCR: $error';
  }

  @override
  String get invalidPageNumber =>
      'Por favor, introduce un número de página válido.';

  @override
  String get captureOrEnterPage =>
      'Por favor, toma una foto o introduce un número de página.';

  @override
  String get endPageBeforeStart =>
      'La página final no puede ser anterior a la página de inicio.';

  @override
  String get finishBookTitle => 'Terminar el libro';

  @override
  String get finishBookConfirm => '¡Felicidades! ¿Has terminado este libro?';

  @override
  String get yesFinished => '¡Sí, terminado!';

  @override
  String get endReading => 'Terminar la lectura';

  @override
  String get currentSession => 'Sesión en curso';

  @override
  String startedAtPage(int page) {
    return 'Comenzada en la página $page';
  }

  @override
  String durationValue(String duration) {
    return 'Duración: $duration';
  }

  @override
  String get instructions => 'Instrucciones';

  @override
  String get instructionEndPhoto => '1. Fotografía tu última página leída';

  @override
  String get instructionEndVisible =>
      '2. Asegúrate de que el número sea visible';

  @override
  String get instructionEndValidate => '3. Confirma para guardar tu progreso';

  @override
  String get instructionStartPhoto => '1. Fotografía la página donde empiezas';

  @override
  String get instructionStartVisible =>
      '2. Asegúrate de que el número de página sea visible';

  @override
  String get instructionStartOcr =>
      '3. El OCR detectará automáticamente el número';

  @override
  String get takePhotoBtn => 'Tomar Foto';

  @override
  String get galleryBtn => 'Galería';

  @override
  String get analyzing => 'Analizando...';

  @override
  String get photoCaptured => 'Foto capturada:';

  @override
  String get pageCorrected => 'Página corregida:';

  @override
  String get pageDetected => 'Página detectada:';

  @override
  String pagesReadCount(int count) {
    return 'Páginas leídas: $count';
  }

  @override
  String get correctNumber => 'Corregir el número';

  @override
  String get pageNumberLabel => 'Número de página';

  @override
  String startPagePrefix(int page) {
    return 'Página de inicio: $page';
  }

  @override
  String get validate => 'Validar';

  @override
  String get orEnterManually => 'O introduce el número directamente:';

  @override
  String get startReadingTitle => 'Iniciar una lectura';

  @override
  String get sessionAlreadyActive => 'Ya hay una sesión en curso';

  @override
  String get resumeSession => 'Reanudar la sesión';

  @override
  String get startReadingSession => 'Iniciar la sesión de lectura';

  @override
  String get congratulations => '¡Felicidades!';

  @override
  String get bookFinishedExcl => '¡Libro terminado!';

  @override
  String get continueExcl => '¡Continuar!';

  @override
  String get flowBadgeTitle => '¡Insignia Flow!';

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
    return '¡$days día$_temp0 consecutivo$_temp1!';
  }

  @override
  String museBookFinished(String title) {
    return '¡Bravo por $title! ¿Quieres que Muse te sugiera tu próxima lectura?';
  }

  @override
  String get later => 'Más tarde';

  @override
  String get chatWithMuse => 'Hablar con Muse';

  @override
  String get defaultUser => 'Usuario';

  @override
  String get mySessions => 'Mis Sesiones';

  @override
  String get myStatistics => 'Estadísticas';

  @override
  String get myLists => 'Mis Listas';

  @override
  String get statistics => 'Estadísticas';

  @override
  String get readingStatistics => 'Estadísticas de lectura';

  @override
  String get featureComingSoon => 'Funcionalidad próximamente';

  @override
  String get cannotAddBook => 'No se puede añadir este libro';

  @override
  String get titleAuthorPagesRequired => 'Título, autor y páginas requeridos';

  @override
  String get bookAdded => 'Libro añadido';

  @override
  String get errorAdding => 'Error al añadir';

  @override
  String get addBookTitle => 'Añadir un libro';

  @override
  String get googleBooksSearchTitle => 'Búsqueda en Google Books';

  @override
  String get titleAuthorIsbn => 'Título, autor o ISBN';

  @override
  String get noTitleDefault => 'Sin título';

  @override
  String get addButton => 'Añadir';

  @override
  String get manualAdd => 'Añadir manualmente';

  @override
  String get titleHint => 'Título';

  @override
  String get authorHint => 'Autor';

  @override
  String get totalPages => 'Páginas totales';

  @override
  String get activeSessionDialogTitle => 'Sesión en curso';

  @override
  String get activeSessionDialogMessage =>
      'Ya hay una sesión de lectura en curso para este libro.';

  @override
  String pageAtNumber(int page) {
    return 'Página $page';
  }

  @override
  String get whatDoYouWant => '¿Qué deseas hacer?';

  @override
  String get resume => 'Reanudar';

  @override
  String get sessionCompleted => 'SESIÓN COMPLETADA';

  @override
  String get sessionCompletedTitle => '¡Sesión completada!';

  @override
  String get myReadingDefault => 'Mi lectura';

  @override
  String get durationStatLabel => 'duración';

  @override
  String get pagesReadStatLabel => 'páginas leídas';

  @override
  String get streakStatLabel => 'racha';

  @override
  String streakDaysShort(int days) {
    return '$days d.';
  }

  @override
  String get readingPace => 'Ritmo de lectura';

  @override
  String get avgTimePerPage => 'Tiempo medio por página';

  @override
  String get estimatedBookEnd => 'Fin estimado del libro';

  @override
  String get vsYourAverage => 'vs. tu media';

  @override
  String fasterPercent(int percent) {
    return '+$percent% más rápido';
  }

  @override
  String slowerPercent(int percent) {
    return '$percent% más lento';
  }

  @override
  String get withinAverage => 'Dentro de tu media';

  @override
  String get sessionInsights => 'Insights de la sesión';

  @override
  String get viewFullReport => '✨ Ver informe completo';

  @override
  String get paceAndTrends => 'Ritmo, tendencias, fin estimado y más';

  @override
  String get tryPremium => 'Probar';

  @override
  String get shareSession => 'Compartir la sesión';

  @override
  String get hideSession => 'Ocultar esta sesión';

  @override
  String get sessionHiddenFromRankings => 'Sesión oculta de los rankings';

  @override
  String get errorHidingSession => 'Error al ocultar';

  @override
  String get skip => 'Saltar';

  @override
  String nPages(int count) {
    return '$count páginas';
  }

  @override
  String get bookCompletedHeader => 'LIBRO COMPLETADO';

  @override
  String get bookCompletedTitle => '¡Libro completado!';

  @override
  String get congratsFinished => 'Felicidades, has terminado';

  @override
  String get completed => 'Completado';

  @override
  String get ofReading => 'de lectura';

  @override
  String get sessions => 'sesiones';

  @override
  String readingDaysCount(int count) {
    return '$count días de lectura';
  }

  @override
  String get bookReport => 'Informe del libro';

  @override
  String get avgPace => 'Ritmo medio';

  @override
  String get preferredSlot => 'Horario preferido';

  @override
  String get bestSession => 'Mejor sesión';

  @override
  String get readingRegularity => 'Regularidad de lectura';

  @override
  String get morningSlot => 'Mañana (6h–12h)';

  @override
  String get afternoonSlot => 'Tarde (12h–18h)';

  @override
  String get eveningSlot => 'Noche (18h–22h)';

  @override
  String get nightSlot => 'Noche (22h–6h)';

  @override
  String get unknownSlot => 'Desconocido';

  @override
  String pagesInDuration(int pages, String duration) {
    return '$pages páginas en $duration';
  }

  @override
  String daysPerWeek(String count) {
    return '$count d/sem';
  }

  @override
  String get unlockedBadges => 'Insignias desbloqueadas';

  @override
  String get share => 'Compartir';

  @override
  String get backToHome => 'Volver al inicio';

  @override
  String get paceAndSlots => 'Ritmo, horarios, regularidad y más';

  @override
  String get clubSubtitle => 'comunidad';

  @override
  String get readingClubs => 'Clubs de lectura';

  @override
  String get readingClub => 'Club de lectura';

  @override
  String get myClubs => 'Mis clubs';

  @override
  String get myGroups => 'Mis grupos';

  @override
  String get discover => 'Descubrir';

  @override
  String get discoverReadersTitle => 'Descubrir lectores';

  @override
  String get discoverReadersSubtitle => 'Encuentra perfiles que te se parezcan';

  @override
  String get createClub => 'Crear un Club';

  @override
  String get noGroups => 'Ningún grupo';

  @override
  String get createOrJoinGroup => 'Crea o únete a un grupo de lectura';

  @override
  String get noPublicGroups => 'Ningún grupo público';

  @override
  String get beFirstToCreate => '¡Sé el primero en crear un grupo público!';

  @override
  String get privateTag => 'Privado';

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
    return '$count miembro$_temp0';
  }

  @override
  String byCreator(String name) {
    return 'por $name';
  }

  @override
  String get limitReached => 'Límite alcanzado';

  @override
  String groupLimitMessage(int max) {
    return 'Has alcanzado el límite de $max clubs de lectura. ¡Pasa a Premium para unirte a los que quieras!';
  }

  @override
  String get becomePremium => 'Ser Premium';

  @override
  String get leaveGroupTitle => '¿Salir del grupo?';

  @override
  String get leaveGroupMessage => '¿Realmente quieres salir de este grupo?';

  @override
  String get leftGroup => 'Has salido del grupo';

  @override
  String get groupNotFound => 'Grupo no encontrado';

  @override
  String get members => 'Miembros';

  @override
  String get activities => 'Actividades';

  @override
  String get activeChallenges => 'Retos activos';

  @override
  String get createChallenge => 'Crear un reto';

  @override
  String get noChallengeActive => 'Ningún reto activo';

  @override
  String get groupActivities => 'Actividades del grupo';

  @override
  String get noActivity => 'Sin actividad';

  @override
  String get activitiesWillAppear =>
      'Las actividades de los miembros aparecerán aquí';

  @override
  String readPagesOf(int pages, String title) {
    return 'ha leído $pages páginas de \"$title\"';
  }

  @override
  String finishedBook(String title) {
    return 'ha terminado \"$title\" 🎉';
  }

  @override
  String get joinedGroup => 'se ha unido al grupo';

  @override
  String recommendsBook(String title) {
    return 'recomienda \"$title\"';
  }

  @override
  String get unknownActivity => 'actividad desconocida';

  @override
  String get justNow => 'Ahora mismo';

  @override
  String get createGroupTitle => 'Crear un grupo';

  @override
  String get addPhoto => 'Añadir una foto';

  @override
  String get groupNameRequired => 'Nombre del grupo *';

  @override
  String get groupNameHint => 'Ej: Club de lectores de ciencia ficción';

  @override
  String get nameRequired => 'El nombre es obligatorio';

  @override
  String get descriptionOptional => 'Descripción (opcional)';

  @override
  String get describeGroup => 'Describe tu grupo de lectura...';

  @override
  String get privateGroup => 'Grupo privado';

  @override
  String get inviteOnly => 'Accesible solo por invitación';

  @override
  String get visibleToAll => 'Visible para todos los usuarios';

  @override
  String get creatorAdminInfo =>
      'Como creador, serás automáticamente administrador del grupo y podrás invitar a otros miembros.';

  @override
  String get createGroup => 'Crear el grupo';

  @override
  String get groupCreated => '¡Grupo creado con éxito!';

  @override
  String get allFriendsInGroup => 'Todos tus amigos ya son miembros del grupo';

  @override
  String get inviteFriend => 'Invitar a un amigo';

  @override
  String invitationSent(String name) {
    return '✅ Invitación enviada a $name';
  }

  @override
  String roleUpdated(String name) {
    return 'Rol de $name actualizado';
  }

  @override
  String get removeFromGroupTitle => '¿Eliminar del grupo?';

  @override
  String removeFromGroupMessage(String name) {
    return '¿Quieres eliminar a $name del grupo?';
  }

  @override
  String get removeButton => 'Eliminar';

  @override
  String memberRemoved(String name) {
    return '$name ha sido eliminado del grupo';
  }

  @override
  String get demoteToMember => 'Degradar a miembro';

  @override
  String get promoteAdmin => 'Promover a admin';

  @override
  String get removeFromGroup => 'Eliminar del grupo';

  @override
  String membersCount(int count) {
    return 'Miembros ($count)';
  }

  @override
  String get noMembers => 'Ningún miembro';

  @override
  String get youTag => 'Tú';

  @override
  String get administrator => 'Administrador';

  @override
  String get memberRole => 'Miembro';

  @override
  String get photoUpdated => 'Foto actualizada';

  @override
  String get changesSaved => 'Cambios guardados';

  @override
  String get deleteGroupTitle => '¿Eliminar el grupo?';

  @override
  String get deleteGroupMessage =>
      'Esta acción es irreversible. Todos los miembros serán eliminados y los datos del grupo se perderán.';

  @override
  String get deleteButton => 'Eliminar';

  @override
  String get confirmDeleteGroupTitle => 'Confirmar eliminación';

  @override
  String confirmDeleteGroupMessage(String name) {
    return '¿Realmente quieres eliminar \"$name\" definitivamente?';
  }

  @override
  String get groupDeleted => 'Grupo eliminado';

  @override
  String get currentReading => 'Lectura actual';

  @override
  String get noCurrentReading => 'Ningún libro en curso';

  @override
  String get setCurrentReading => 'Definir la lectura del grupo';

  @override
  String get inviteMembers => 'Invitar miembros';

  @override
  String get changeImage => 'Cambiar imagen';

  @override
  String get groupSettings => 'Ajustes del grupo';

  @override
  String get groupPhoto => 'Foto del grupo';

  @override
  String get information => 'Información';

  @override
  String get description => 'Descripción';

  @override
  String get visibility => 'Visibilidad';

  @override
  String get publicGroup => 'Grupo público';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get manageMembers => 'Gestionar miembros';

  @override
  String get manageMembersSubtitle => 'Ver, invitar y gestionar roles';

  @override
  String get deleteChallengeTitle => '¿Eliminar el reto?';

  @override
  String get deleteChallengeMessage => 'Esta acción es irreversible.';

  @override
  String get challengeDeleted => 'Reto eliminado';

  @override
  String get expired => 'Expirado';

  @override
  String daysRemaining(int days) {
    return '${days}d restantes';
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
  String get readABook => 'Leer un libro';

  @override
  String pagesToRead(int count) {
    return '$count páginas por leer';
  }

  @override
  String dailyChallenge(int minutes, int days) {
    return '$minutes min/día durante $days días';
  }

  @override
  String get challengeDetail => 'Detalle del reto';

  @override
  String get leaveChallenge => 'Dejar el reto';

  @override
  String get joinChallenge => 'Unirse al reto';

  @override
  String get leftChallenge => 'Has dejado el reto';

  @override
  String get joinedChallenge => '¡Participas en el reto!';

  @override
  String participantsCount(int count) {
    return 'Participantes ($count)';
  }

  @override
  String get noParticipants => 'Sin participantes';

  @override
  String get challengeCompleted => '¡Completado!';

  @override
  String get challengeInProgress => 'En curso...';

  @override
  String progressPages(int progress, int target) {
    return '$progress / $target páginas';
  }

  @override
  String progressDays(int progress, int target) {
    return '$progress / $target días';
  }

  @override
  String get myProgress => 'Mi progreso';

  @override
  String get completedTag => 'Completado';

  @override
  String get newChallenge => 'Nuevo reto';

  @override
  String get challengeType => 'Tipo de reto';

  @override
  String get challengeTitleRequired => 'Título del reto *';

  @override
  String get challengeTitleHint => 'Ej: Maratón de lectura';

  @override
  String get titleRequired => 'El título es obligatorio';

  @override
  String get startDate => 'Fecha de inicio';

  @override
  String get startsOn => 'Empieza el';

  @override
  String get startsToday => 'Hoy';

  @override
  String get upcoming => 'Próximamente';

  @override
  String daysUntilStart(int days) {
    return 'En $days d';
  }

  @override
  String get challengeStartNotifTitle => '¡El reto empieza hoy!';

  @override
  String get deadline => 'Fecha límite';

  @override
  String get createChallengeBtn => 'Crear el reto';

  @override
  String get challengeCreated => '¡Reto creado!';

  @override
  String get pagesType => 'Páginas';

  @override
  String get bookType => 'Libro';

  @override
  String get dailyType => 'Diario';

  @override
  String get bookToRead => 'Libro a leer';

  @override
  String get goalLabel => 'Objetivo';

  @override
  String get pagesCountRequired => 'Número de páginas *';

  @override
  String get pagesCountHint => 'Ej: 200';

  @override
  String get pagesUnit => 'páginas';

  @override
  String get required => 'Obligatorio';

  @override
  String get invalidNumber => 'Número inválido';

  @override
  String get dailyGoal => 'Objetivo diario';

  @override
  String get dailyMinutesRequired => 'Minutos de lectura por día *';

  @override
  String get dailyMinutesHint => 'Ej: 30';

  @override
  String get minPerDay => 'min/día';

  @override
  String get daysCountRequired => 'Número de días *';

  @override
  String get daysCountHint => 'Ej: 7';

  @override
  String get daysUnit => 'días';

  @override
  String get oneWeek => '1 sem.';

  @override
  String get twoWeeks => '2 sem.';

  @override
  String get oneMonth => '1 mes';

  @override
  String get expiresOn => 'Expira el';

  @override
  String get chooseBook => 'Elegir un libro';

  @override
  String get searchBookHint => 'Buscar un libro...';

  @override
  String get noResult => 'Sin resultados';

  @override
  String get selectBookPrompt => 'Por favor, selecciona un libro';

  @override
  String readBookTitle(String title) {
    return 'Leer \"$title\"';
  }

  @override
  String get privateProfileLabel => 'Perfil privado';

  @override
  String privateProfileMessage(String name) {
    return 'Este perfil es privado. Añade a $name como amigo para ver sus estadísticas.';
  }

  @override
  String get books => 'Libros';

  @override
  String get viewFullProfile => 'Ver perfil completo';

  @override
  String get followLabel => 'Seguir';

  @override
  String get pagesLabel => 'Páginas';

  @override
  String get readingLabel => 'Lectura';

  @override
  String get flowLabel => 'Flow';

  @override
  String get recentActivity => 'Actividad reciente';

  @override
  String get noRecentActivity => 'Sin actividad reciente';

  @override
  String get theirBadges => 'Sus insignias';

  @override
  String get theirBooks => 'Sus lecturas';

  @override
  String get finishedBooksSection => 'Terminados';

  @override
  String get noBooksYet => 'Ningún libro por ahora';

  @override
  String get removeFriend => 'Eliminar de amigos';

  @override
  String get cancelRequest => 'Cancelar solicitud';

  @override
  String get addFriend => 'Añadir como amigo';

  @override
  String get removeFriendTitle => '¿Eliminar este amigo?';

  @override
  String removeFriendMessage(String name) {
    return '¿Quieres eliminar a $name de tus amigos?';
  }

  @override
  String get requestSent => 'Solicitud enviada';

  @override
  String get requestCancelled => 'Solicitud cancelada';

  @override
  String get friendRemoved => 'Amigo eliminado';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String daysAgo(int days) {
    return 'Hace $days días';
  }

  @override
  String get myFriends => 'Mis amigos';

  @override
  String get findFriends => 'Buscar amigos';

  @override
  String get retry => 'Reintentar';

  @override
  String get noFriendFound => 'Ningún amigo encontrado';

  @override
  String get addFriendsToSeeActivityMessage =>
      '¡Añade amigos para ver su actividad!';

  @override
  String get friendRemovedSnack => 'Amigo eliminado';

  @override
  String cannotRemoveFriend(String error) {
    return 'No se puede eliminar este amigo: $error';
  }

  @override
  String get searchLabel => 'Buscar';

  @override
  String get friends => 'Amigos';

  @override
  String get groups => 'Grupos';

  @override
  String get searchByName => 'Buscar por nombre';

  @override
  String get groupName => 'Nombre del grupo';

  @override
  String get inviteToRead => 'Invita a tus amigos a leer';

  @override
  String get shareWhatYouRead => 'Comparte lo que estás leyendo ahora';

  @override
  String get typeMin2Chars => 'Escribe al menos 2 caracteres para buscar';

  @override
  String get invitationSentShort => 'Invitación enviada';

  @override
  String get cannotAddFriend => 'No se puede añadir este amigo';

  @override
  String get cannotCancelRequest => 'No se puede cancelar la solicitud';

  @override
  String relationAlreadyExists(String status) {
    return 'Relación ya $status';
  }

  @override
  String get invalidUser => 'Usuario inválido';

  @override
  String get connectToAddFriend => 'Inicia sesión para añadir un amigo';

  @override
  String get errorDuringSearch => 'Error durante la búsqueda';

  @override
  String get firstSessionBravo => '¡Bravo por tu primera\nsesión de lectura!';

  @override
  String get friendsReadToo =>
      'Tus amigos también leen.\n¡Añádelos para ver su actividad!';

  @override
  String get findMyFriends => 'Buscar mis amigos';

  @override
  String get searchingContacts => 'Buscando a tus amigos...';

  @override
  String get noContactOnLexDay => 'Ninguno de tus contactos usa LexDay aún';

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
    return '$count amigo$_temp0 encontrado$_temp1 en LexDay';
  }

  @override
  String get inviteFriendsToJoin => '¡Invita a tus amigos a unirse a LexDay!';

  @override
  String get sent => 'Enviado';

  @override
  String get contactsAccessDenied => 'Acceso a contactos denegado';

  @override
  String get cannotAccessContacts => 'No se puede acceder a los contactos';

  @override
  String get authorizeContactsSettings =>
      'Para encontrar a tus amigos, permite el acceso a contactos en Ajustes.';

  @override
  String get errorOccurredRetryLater =>
      'Ha ocurrido un error. Inténtalo más tarde.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get findContactsFriends => 'Buscar amigos';

  @override
  String get searchingYourContacts => 'Buscando en tus contactos...';

  @override
  String get noContactFound => 'Ningún contacto encontrado';

  @override
  String get contactsNotOnLexDay => 'Tus contactos no parecen usar LexDay aún.';

  @override
  String get alreadyOnLexDay => 'Ya en LexDay';

  @override
  String get inviteToLexDay => 'Invitar a LexDay';

  @override
  String get invited => 'Invitado';

  @override
  String get invite => 'Invitar';

  @override
  String get authorizeContacts =>
      'Para encontrar a tus amigos, permite el acceso a tus contactos.';

  @override
  String get cannotAccessContactsRetry =>
      'No se puede acceder a tus contactos. Inténtalo más tarde.';

  @override
  String get badgeUnlockedByFriend => 'ha desbloqueado una insignia';

  @override
  String get timeAgoRecently => 'Recientemente';

  @override
  String get onboardingAddBookTitle => '¿Qué libro estás leyendo ahora mismo?';

  @override
  String get onboardingAddBookSubtitle =>
      'Escanea la portada o búscalo por título para empezar';

  @override
  String get onboardingSearchHint => 'Título o autor...';

  @override
  String get onboardingBooksAddedHeader => 'Libros añadidos';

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
    return '$count libro$_temp0 añadido$_temp1';
  }

  @override
  String get feedFindFriendsTitle => '¡Lee con tus amigos!';

  @override
  String get feedFindFriendsSubtitle =>
      'Añade amigos para descubrir sus lecturas\ny compartir tus sesiones con ellos';

  @override
  String get feedEmptyTitle => 'Tu feed está vacío';

  @override
  String get feedEmptySubtitle => '¡Invita a amigos para llenarlo!';

  @override
  String get feedOrSearchFriends => 'O busca amigos en LexDay';

  @override
  String get feedShareLink => 'Compartir el enlace';

  @override
  String get feedPeopleYouMayKnow => 'Quizá conozcas a';

  @override
  String get feedRequestPending => 'Pendiente';

  @override
  String get feedReadersToDiscover => 'Lectores por descubrir';

  @override
  String get feedTrendingBooksTitle => 'Libros del momento';

  @override
  String get feedListsCuratedBy => 'Selecciones curadas por lexday';

  @override
  String get feedSeeAllArrow => 'Ver todo →';

  @override
  String get feedSeeAllListsArrow => 'Ver todas\nlas listas →';

  @override
  String get feedDiscoverCommunity => 'Descubre la comunidad';

  @override
  String get feedActiveReadersTitle => 'Leyendo ahora';

  @override
  String get feedLiveBadge => 'EN DIRECTO';

  @override
  String feedSinceMinutes(int minutes) {
    return 'Desde hace $minutes min';
  }

  @override
  String feedSinceHours(int hours) {
    return 'Desde hace $hours h';
  }

  @override
  String feedPageOfTotal(int current, int total) {
    return 'Página $current / $total';
  }

  @override
  String get feedBookFinishedShout => 'LIBRO TERMINADO';

  @override
  String get statsPeriodAllTime => 'Siempre';

  @override
  String get statsHeroWeekEyebrow => 'TU SEMANA';

  @override
  String get statsHeroMonthEyebrow => 'TU MES';

  @override
  String get statsHeroYearEyebrow => 'TU AÑO DE LECTURA';

  @override
  String get statsHeroAllTimeEyebrow => 'TU BIBLIOTECA';

  @override
  String get statsHeroWeekSubtitle => 'páginas esta semana';

  @override
  String get statsHeroMonthSubtitle => 'páginas este mes';

  @override
  String get statsHeroYearSubtitle => 'páginas desde enero';

  @override
  String get statsHeroAllTimeSubtitle => 'páginas desde tu primera sesión';

  @override
  String get statsHeadlineDefault => 'Tus lecturas, mes a mes';

  @override
  String statsHeadlinePeakMonth(String month) {
    return '$month sigue siendo tu mes más intenso';
  }

  @override
  String get statsHeadlineLibrary => 'Lo que compone tu biblioteca';

  @override
  String statsHeadlineTopGenre(String genre) {
    return '$genre sigue siendo tu brújula';
  }

  @override
  String get statsNoDataYet => 'Aún no hay datos';

  @override
  String get statsGenreOne => 'GÉNERO';

  @override
  String get statsGenreMany => 'GÉNEROS';

  @override
  String get statsYourBadges => 'Tus insignias';

  @override
  String get statsNoBadgeUnlocked => 'Aún no has desbloqueado insignias';

  @override
  String get statsPersonalRecords => 'Récords personales';

  @override
  String get statsRecordLongestSession => 'Sesión más larga';

  @override
  String get statsRecordBestFlow => 'Mejor flow';

  @override
  String get statsRecordPagesRead => 'Páginas leídas';

  @override
  String get statsRecordBooksFinished => 'Libros terminados';

  @override
  String get statsRecordSessions => 'Sesiones';

  @override
  String get statsRecordReadingHours => 'Horas de lectura';

  @override
  String statsDaysShort(int days) {
    return '$days d';
  }

  @override
  String get statsSlotMorning => 'Mañana';

  @override
  String get statsSlotNoon => 'Mediodía';

  @override
  String get statsSlotEvening => 'Tarde';

  @override
  String get statsSlotNight => 'Noche';

  @override
  String get purchasePending =>
      'Compra aún sin confirmar. Si se te ha cobrado, tu acceso Premium se activará cuando la tienda lo confirme; también puedes pulsar «Restaurar compras».';

  @override
  String get purchaseFailed =>
      'No se pudo completar la compra. Comprueba tu conexión y tu método de pago e inténtalo de nuevo.';

  @override
  String get errorOccurred => 'Ha ocurrido un error';

  @override
  String get shareInviteToLexDay =>
      '¡Únete a mí en LexDay para seguir nuestras lecturas juntos! Descarga la app: https://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String get friendRequests => 'Solicitudes de amistad';

  @override
  String get cannotGetRequests => 'No se pueden obtener las solicitudes';

  @override
  String get friendAdded => 'Amigo añadido';

  @override
  String get requestDeclined => 'Solicitud rechazada';

  @override
  String get actionImpossible => 'Acción imposible';

  @override
  String get noRequest => 'Sin solicitudes';

  @override
  String get museGreeting =>
      'Hola, soy Muse, tu consejera de lectura. ¿Qué te gustaría leer?';

  @override
  String get museRecommendNovel => 'Recomiéndame una novela';

  @override
  String get museSimilarBook => 'Un libro similar al último';

  @override
  String get museClassic => 'Un clásico por descubrir';

  @override
  String get museGiftChip => '🎁 Un libro para regalar';

  @override
  String get museFollowLessKnown => 'Opciones menos conocidas';

  @override
  String get museFollowShorter => 'Más corto, menos de 250 páginas';

  @override
  String get museAlreadyRead => 'Ya lo leí';

  @override
  String get museNotForMe => 'No es para mí';

  @override
  String get museFeedbackNoted => 'Anotado, no te lo volveré a proponer.';

  @override
  String get museFollowSameAuthor => 'Otro libro del mismo autor';

  @override
  String museStarterAfterReading(String title) {
    return 'Estoy leyendo «$title», ¿qué leo después?';
  }

  @override
  String museStarterLikeFinished(String title) {
    return 'Algo en el espíritu de «$title»';
  }

  @override
  String get recoLimitedHint =>
      'Tus recomendaciones de IA gratuitas de este mes se han agotado: estas son las últimas.';

  @override
  String get museGiftPrefill => '¿Qué libro podría regalarle a ';

  @override
  String get museAssistantLabel => 'Asistente literario';

  @override
  String get museHeroSubtitle => 'Un libro, una pregunta, un deseo…';

  @override
  String get museComposerHint => '¿Qué buscas hoy?';

  @override
  String get museComposerSubhint => 'Título, autor, pregunta…';

  @override
  String get museModeChat => 'Conversar';

  @override
  String get museModeSearch => 'Buscar un libro';

  @override
  String get museChipFavorite => 'Favorito del momento';

  @override
  String get museFavoritePrompt => '¿Cuál es tu favorito del momento?';

  @override
  String get museSectionRecent => 'Reciente';

  @override
  String get museSectionConversations => 'Conversaciones';

  @override
  String get museSeeAll => 'Ver todo';

  @override
  String get museContinueConversation => 'Continuar la conversación';

  @override
  String museSearchPrefix(String query) {
    return 'Busco un libro: $query';
  }

  @override
  String freeMessagesUsed(int max) {
    return 'Has usado tus $max mensajes gratuitos este mes';
  }

  @override
  String get subscribeForUnlimited =>
      '¡Suscríbete para chatear con Muse sin límites!';

  @override
  String get discoverSubscription => 'Descubrir la suscripción';

  @override
  String get askRecommendation => 'Pide una recomendación...';

  @override
  String cannotLoadBook(String error) {
    return 'No se puede cargar el libro: $error';
  }

  @override
  String get inBookstore => 'En librería';

  @override
  String get findNearMe => 'Buscar cerca de mí';

  @override
  String get enableLocationSettings => 'Activa la ubicación en Ajustes';

  @override
  String get locationAccessRequired => 'Acceso a la ubicación requerido';

  @override
  String get addToList => 'Añadir a una lista';

  @override
  String get addToThisList => 'Añadir a la lista';

  @override
  String get addToMyLibrary => 'Añadir a mi biblioteca';

  @override
  String get seeAllAuthorBooks => 'Ver todos sus libros';

  @override
  String get noPersonalList => 'Ninguna lista personal.';

  @override
  String get createNewList => 'Crear una nueva lista';

  @override
  String addedToList(String title) {
    return 'Añadido a \"$title\"';
  }

  @override
  String get deleteConversation => 'Eliminar la conversación';

  @override
  String get deleteConversationConfirm =>
      '¿Estás seguro de que quieres eliminar esta conversación?';

  @override
  String get unlimitedChatbot => 'Uso ilimitado del chatbot, suscríbete';

  @override
  String messagesUsedCount(int used, int max) {
    return '$used/$max mensajes usados este mes';
  }

  @override
  String get noConversation => 'Sin conversaciones';

  @override
  String get startConversationMuse =>
      'Inicia una conversación con Muse para obtener recomendaciones de libros personalizadas.';

  @override
  String get newConversation => 'Nueva conversación';

  @override
  String get readingLists => 'Listas de lectura';

  @override
  String nBooks(int count) {
    return '$count libros';
  }

  @override
  String nReaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'es',
      one: '',
    );
    return '$count lector$_temp0';
  }

  @override
  String nRead(int read, int total) {
    return '$read/$total leídos';
  }

  @override
  String get deleteListTitle => '¿Eliminar esta lista?';

  @override
  String deleteListMessage(String title) {
    return 'La lista \"$title\" será eliminada permanentemente.';
  }

  @override
  String get editButton => 'Editar';

  @override
  String get addBookToList => 'Añadir un libro';

  @override
  String get noBooksInList => 'No hay libros en esta lista';

  @override
  String get addBooksFromLibrary =>
      'Añade libros desde tu biblioteca o buscando un título.';

  @override
  String get removeBookTitle => '¿Eliminar este libro?';

  @override
  String removeBookMessage(String title) {
    return '¿Eliminar \"$title\" de esta lista?';
  }

  @override
  String get removeFromLibraryTitle => '¿Eliminar de mi biblioteca?';

  @override
  String removeFromLibraryMessage(String title) {
    return '¿Eliminar \"$title\" definitivamente de tu biblioteca?';
  }

  @override
  String get removeFromLibraryAction => 'Eliminar';

  @override
  String get bookRemovedFromLibrary => 'Libro eliminado de tu biblioteca';

  @override
  String get myListsSection => 'Mis listas';

  @override
  String get savedLists => 'Listas guardadas';

  @override
  String get noList => 'Sin listas';

  @override
  String get createListCta =>
      'Crea tu propia lista de lectura o descubre nuestras selecciones.';

  @override
  String get createList => 'Crear una lista';

  @override
  String listLimitMessage(int max) {
    return 'Has alcanzado el límite de $max listas de lectura. ¡Pasa a Premium para crear las que quieras!';
  }

  @override
  String get ok => 'OK';

  @override
  String get goPremium => 'Pasar a Premium';

  @override
  String get editList => 'Editar la lista';

  @override
  String get newList => 'Nueva lista';

  @override
  String get listName => 'Nombre de la lista';

  @override
  String get listNameHint => 'Ej: Libros para leer este verano';

  @override
  String get iconLabel => 'Icono';

  @override
  String get colorLabel => 'Color';

  @override
  String get createListBtn => 'Crear la lista';

  @override
  String get defaultListName => 'Mi lista';

  @override
  String get publicList => 'Lista pública';

  @override
  String get privateList => 'Lista privada';

  @override
  String get publicListDescription => 'Visible para tus amigos en tu perfil';

  @override
  String get privateListDescription => 'Visible solo para ti';

  @override
  String get listShareMakePublicTitle => '¿Hacer pública la lista?';

  @override
  String listShareMakePublicMessage(String title) {
    return 'Para compartir «$title», la lista debe ser pública. Cualquiera con el enlace podrá verla.';
  }

  @override
  String get makePublicButton => 'Hacer pública';

  @override
  String get listShareLinkOption => 'Compartir el enlace';

  @override
  String get listShareLinkSubtitle => 'Página web visible sin la app';

  @override
  String get listShareImageOption => 'Compartir como imagen';

  @override
  String get listShareImageSubtitle => 'Una tarjeta para Instagram o TikTok';

  @override
  String listShareText(String title, String url) {
    return '📚 Mi lista «$title» en LexDay:\n$url';
  }

  @override
  String listByOwner(String name) {
    return 'Lista de $name';
  }

  @override
  String get addBooksTitle => 'Añadir libros';

  @override
  String get myLibraryTab => 'Mi biblioteca';

  @override
  String get searchTab => 'Buscar';

  @override
  String get emptyLibrary => 'Biblioteca vacía';

  @override
  String get useSearchTab =>
      'Usa la pestaña Buscar para encontrar y añadir libros.';

  @override
  String get filterLibrary => 'Filtrar mi biblioteca...';

  @override
  String get searchTitleAuthor => 'Buscar un título o autor...';

  @override
  String get tryMoreSpecific => 'Intenta con un título más específico';

  @override
  String get searchByTitleAuthor => 'Busca un libro por título o autor';

  @override
  String get themePickerTitle => 'Tema de colores';

  @override
  String get themePickerSubtitle =>
      'Personaliza los colores de la app. Sage es el tema por defecto, los demás están disponibles con Premium.';

  @override
  String get themePickerSettingsLabel => 'Tema de colores';

  @override
  String get noReadingSession => 'Sin sesión de lectura';

  @override
  String get startSessionPrompt => '¡Inicia una sesión para empezar!';

  @override
  String get unknownBook => 'Libro desconocido';

  @override
  String get inProgressTag => 'En curso';

  @override
  String nPagesRead(int count) {
    return '$count páginas';
  }

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get thisMonth => 'Este mes';

  @override
  String get sessionTag => 'SESIÓN';

  @override
  String get makeVisible => 'Hacer visible';

  @override
  String get hideSessionBtn => 'Ocultar la sesión';

  @override
  String get sessionHiddenInfo => 'Sesión oculta de los rankings y del feed';

  @override
  String get bookProgression => 'Progreso del libro';

  @override
  String get durationLabel => 'duración';

  @override
  String get pagesReadLabel => 'páginas leídas';

  @override
  String get paceLabel => 'ritmo';

  @override
  String get sessionProgression => 'Progreso de la sesión';

  @override
  String plusPages(int count) {
    return '+$count páginas';
  }

  @override
  String get startLabel => 'Inicio';

  @override
  String get endLabel => 'Fin';

  @override
  String get timeline => 'Cronología';

  @override
  String get sessionStart => 'inicio de sesión';

  @override
  String ofReadingDuration(String duration) {
    return '$duration de lectura';
  }

  @override
  String get sessionEnd => 'fin de sesión';

  @override
  String get unlockInsights => '✨ Desbloquear tus insights';

  @override
  String get deleteSessionTitle => 'Eliminar la sesión';

  @override
  String get deleteSessionMessage =>
      '¿Realmente quieres eliminar esta sesión de lectura? Esta acción es irreversible.';

  @override
  String get sessionVisible => 'Sesión visible en los rankings';

  @override
  String get errorModifying => 'Error al modificar';

  @override
  String get sessionTooLongBanner =>
      'Esta sesión dura más de 6h: no cuenta para tu racha ni tus insignias, pero queda registrada en este libro. Intenta terminar tus sesiones antes la próxima vez.';

  @override
  String get sessionTooFastBanner =>
      'El ritmo de esta sesión parece demasiado rápido para contar en tus estadísticas. Queda registrada en este libro.';

  @override
  String get surpriseSessionBanner => 'Sesión perfecta — pequeño bono del día';

  @override
  String get errorDeleting => 'Error al eliminar';

  @override
  String get endSessionError =>
      'No se pudo terminar la sesión. Inténtalo de nuevo en un momento.';

  @override
  String get loadingError => 'Error de carga';

  @override
  String get pagesReadByMonth => 'Páginas leídas por mes';

  @override
  String get genreDistribution => 'Distribución de géneros';

  @override
  String get whenDoYouRead => 'Cuándo lees';

  @override
  String get favoriteSchedules => 'Tus horarios favoritos de la semana';

  @override
  String get yourGoals => 'Tus objetivos';

  @override
  String get noGoalDefined => 'Ningún objetivo definido';

  @override
  String get defineGoals => 'Definir tus objetivos';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get readingReminders => 'Recordatorios de lectura';

  @override
  String get remindersDescription =>
      'Mantente motivado con recordatorios diarios para mantener tu flow de lectura.';

  @override
  String get enableNotifications => 'Activar notificaciones';

  @override
  String get receiveDailyReminders => 'Recibe recordatorios diarios';

  @override
  String get reminderDays => 'Días de recordatorio';

  @override
  String get whichDays => '¿Qué días quieres recibir notificaciones?';

  @override
  String get reminderTime => 'Hora del recordatorio';

  @override
  String get whenReminder => '¿Cuándo quieres recibir el recordatorio?';

  @override
  String get aboutNotifications => 'Sobre las notificaciones';

  @override
  String get notificationInfo =>
      'Recibirás una notificación los días seleccionados para recordarte leer y mantener tu flow.';

  @override
  String get notificationCenter => 'Centro de notificaciones';

  @override
  String get notificationCenterDescription =>
      'Gestiona tus preferencias de notificaciones.';

  @override
  String get friendRequestNotifications => 'Solicitudes de amistad';

  @override
  String get friendRequestNotificationsDesc =>
      'Recibir notificaciones de nuevas solicitudes de amistad';

  @override
  String get emailSection => 'Correos electrónicos';

  @override
  String get emailSectionDescription =>
      'Elige las notificaciones que quieres recibir por email.';

  @override
  String get friendRequestEmail => 'Solicitudes de amistad por email';

  @override
  String get friendRequestEmailDesc =>
      'Recibir un email cuando alguien te envíe una solicitud de amistad';

  @override
  String get commentEmail => 'Comentarios por email';

  @override
  String get commentEmailDesc =>
      'Recibir un email cuando alguien comente una de tus lecturas';

  @override
  String get pushSection => 'Notificaciones push';

  @override
  String get pushSectionDescription => 'Notificaciones en tu dispositivo.';

  @override
  String get settingsSaved => 'Preferencias guardadas';

  @override
  String get myGoals => 'Mis objetivos';

  @override
  String get goalsDescription =>
      'Personaliza tus objetivos para mantenerte motivado y seguir tu progreso.';

  @override
  String get goalsSaved => '¡Objetivos guardados!';

  @override
  String get freeGoal => 'Objetivo libre';

  @override
  String get selectedGoals => '💡 Objetivos seleccionados';

  @override
  String get goalPrefix => 'Objetivo:';

  @override
  String get saveMyGoals => 'Guardar mis objetivos';

  @override
  String get goalsModifiable =>
      'Podrás modificar tus objetivos en cualquier momento';

  @override
  String get upgradeToLabel => 'Pasa a';

  @override
  String get lexdayPremium => 'LexDay Premium';

  @override
  String get unlockPotential => 'Desbloquea todo el potencial de tu lectura';

  @override
  String get whatPremiumUnlocks => 'Lo que Premium desbloquea';

  @override
  String get seeLess => 'Ver menos';

  @override
  String moreFeatures(int count) {
    return '+$count funcionalidades';
  }

  @override
  String get choosePlan => 'Elegir un plan';

  @override
  String get cannotLoadOffers => 'No se pueden cargar las ofertas';

  @override
  String get startFreeTrial => 'Comenzar prueba gratuita';

  @override
  String get subscribe => 'Suscribirse';

  @override
  String get freeTrialInfo =>
      'Prueba gratuita de 7 días. Sin pago inmediato.\nCancelable en cualquier momento.';

  @override
  String get monthlyBillingInfo =>
      'Facturado mensualmente. Cancelable en cualquier momento.';

  @override
  String get restorePurchases => 'Restaurar mis compras';

  @override
  String get termsOfUse => 'Condiciones de uso';

  @override
  String get welcomePremium => '¡Bienvenido a LexDay Premium!';

  @override
  String get subscriptionRestored => '¡Suscripción restaurada!';

  @override
  String get noSubscriptionFound => 'Ninguna suscripción encontrada';

  @override
  String get featureHeader => 'FUNCIONALIDAD';

  @override
  String get freeHeader => 'GRATIS';

  @override
  String get premiumHeader => 'PREMIUM';

  @override
  String get alreadyFree => 'YA INCLUIDO GRATIS';

  @override
  String get annual => 'Anual';

  @override
  String get monthly => 'Mensual';

  @override
  String get yourReadingFlow => 'Tu flow de lectura';

  @override
  String consecutiveDaysActive(int days) {
    return '$days días consecutivos, activo';
  }

  @override
  String get daysLabel => 'días';

  @override
  String get currentFlow => 'Flow actual';

  @override
  String get totalDays => 'días en total';

  @override
  String get recordDays => 'días récord';

  @override
  String get flowFreeze => 'Flow Freeze';

  @override
  String get autoFreezeActive => 'Auto-freeze activo';

  @override
  String get protect => 'Proteger';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String freezesAvailable(int count) {
    return '$count/2 disponibles';
  }

  @override
  String get exhausted => 'Agotado';

  @override
  String get premiumAutoFreezes =>
      'Pasa a Premium para auto-freezes ilimitados y freeze manual.';

  @override
  String get useFreezeTitle => '¿Usar el freeze?';

  @override
  String get useFreezeMessage =>
      'Esto protegerá tu flow de ayer usando un freeze manual.';

  @override
  String get flowHistory => 'Historial del flow';

  @override
  String get flowHistoryDescription =>
      'Navega por todo tu historial de lectura mes a mes';

  @override
  String get unlockWithPremium => 'Desbloquear con Premium';

  @override
  String beatPercentile(int percentile) {
    return 'Has superado al $percentile% de los lectores regulares.';
  }

  @override
  String get bravoExcl => '¡Bravo! ';

  @override
  String get keepReadingTomorrow =>
      '¡Sigue leyendo mañana para mantener tu flow!';

  @override
  String get iAcceptThe => 'Acepto las ';

  @override
  String get termsOfUseLink => 'Condiciones Generales de Uso';

  @override
  String get ofLexDay => ' de LexDay';

  @override
  String readingNow(String label) {
    return 'Leyendo · $label';
  }

  @override
  String get amazon => 'Amazon';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get librarySubtitle => 'tu colección';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterReading => 'En curso';

  @override
  String get filterRead => 'Leído';

  @override
  String get filterMyLists => 'Mis listas';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get currentlyReading => 'En curso';

  @override
  String get readBooks => 'Leído';

  @override
  String get noCurrentlyReading => 'Ningún libro en curso';

  @override
  String get noReadBooks => 'Ningún libro leído';

  @override
  String get allReadingBooks => 'Libros en curso';

  @override
  String get allFinishedBooks => 'Libros leídos';

  @override
  String get newSessionSubtitle => 'NUEVA SESIÓN';

  @override
  String get startSessionTitle => 'Iniciar';

  @override
  String get startFromBeginning => 'Empezar desde el principio';

  @override
  String addBookManuallyCta(String query) {
    return 'Añadir «$query» manualmente';
  }

  @override
  String get titleAuthorRequired => 'Título y autor obligatorios';

  @override
  String get cameraPermissionDenied => 'Acceso a la cámara denegado';

  @override
  String get cameraPermissionHint =>
      'Permite el acceso a la cámara en Ajustes para escanear, o busca el libro por título.';

  @override
  String get searchByTitleButton => 'Buscar por título';

  @override
  String get scanBookCta => 'Escanear un libro';

  @override
  String get endActiveSessionCta => 'Terminar la sesión en curso';

  @override
  String get referralSection => 'Invitaciones';

  @override
  String get referralInvite => 'Invitar a un amigo · 14 días gratis';

  @override
  String get whatPageAreYouAt => '¿EN QUÉ PÁGINA ESTÁS?';

  @override
  String get scanPageBtn => 'Escanear página';

  @override
  String get galleryPageBtn => 'Galería';

  @override
  String get launchSessionBtn => 'Iniciar sesión';

  @override
  String continueFromPage(int page) {
    return 'Continuar desde la página $page';
  }

  @override
  String lastSessionPage(int page) {
    return 'Última sesión — página $page';
  }

  @override
  String pagesProgress(int current, int total) {
    return '$current / $total páginas';
  }

  @override
  String get noPreviousSession => 'Primera sesión';

  @override
  String sharedByUser(String name) {
    return 'Compartido por $name';
  }

  @override
  String get sessionAnnotations => 'Anotaciones de la sesión';

  @override
  String get annotateButton => 'Anotar';

  @override
  String get comments => 'Comentarios';

  @override
  String get writeComment => 'Escribe un comentario...';

  @override
  String get commentBeingValidated => 'Comentario en validación...';

  @override
  String get commentPending => 'Pendiente';

  @override
  String get noCommentsYet => 'Aún no hay comentarios';

  @override
  String get beFirstToComment => '¡Sé el primero en comentar!';

  @override
  String get replyAction => 'Responder';

  @override
  String replyingTo(String name) {
    return 'Respondiendo a $name';
  }

  @override
  String get send => 'Enviar';

  @override
  String get reactionPremiumOnly => 'Reacción reservada para miembros Premium';

  @override
  String get nearbyBookstores => 'Librerías cercanas';

  @override
  String get noBookstoresFound => 'No se encontraron librerías cercanas';

  @override
  String get bookstoresLoadError =>
      'No se pudieron cargar las librerías. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get openNow => 'Abierto';

  @override
  String get closed => 'Cerrado';

  @override
  String get navigate => 'Navegar';

  @override
  String get searchingBookstores => 'Buscando librerías...';

  @override
  String get loadMoreBookstores => 'Ver más librerías';

  @override
  String get offlineBanner =>
      'Sin conexión — las sesiones se sincronizarán automáticamente';

  @override
  String get updateAvailableBanner =>
      'Hay una nueva versión de LexDay disponible';

  @override
  String get updateAvailableAction => 'Actualizar';

  @override
  String get sessionSavedOffline =>
      'Sesión guardada sin conexión. Se sincronizará al reconectarse.';

  @override
  String offlineSyncSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones sincronizadas',
      one: '1 sesión sincronizada',
    );
    return '$_temp0';
  }

  @override
  String get markAllRead => 'Marcar todo leído';

  @override
  String get newNotifications => 'Nuevas';

  @override
  String get recentNotifications => 'Recientes';

  @override
  String get noNotifications => 'Sin notificaciones';

  @override
  String get noNotificationsDesc =>
      'Serás notificado de likes, comentarios y solicitudes de amistad';

  @override
  String get notifTypeFriends => 'Amigos';

  @override
  String get notifTypeLike => 'Like';

  @override
  String get notifTypeComment => 'Comentario';

  @override
  String get notifTypeClub => 'Club';

  @override
  String get accept => 'Aceptar';

  @override
  String get ignore => 'Ignorar';

  @override
  String sentYouFriendRequest(String name) {
    return '$name te envió una solicitud de amistad';
  }

  @override
  String sentGroupJoinRequest(String name, String groupName) {
    return '$name quiere unirse a $groupName';
  }

  @override
  String likedYourReading(String name, String bookTitle) {
    return '$name le gustó tu lectura de $bookTitle';
  }

  @override
  String commentedYourReading(String name, String bookTitle) {
    return '$name comentó tu lectura de $bookTitle';
  }

  @override
  String repliedYourComment(String name, String bookTitle) {
    return '$name respondió a tu comentario sobre $bookTitle';
  }

  @override
  String get prizeSelections => 'Selecciones LexDay';

  @override
  String get prizeSelectionsSubtitle => 'Premios literarios oficiales';

  @override
  String get officialLexDay => 'Oficial LexDay';

  @override
  String get bookSummary => 'Resumen del libro';

  @override
  String get noDescriptionAvailable =>
      'No hay resumen disponible para este libro.';

  @override
  String get buyOnAmazon => 'Comprar en Amazon';

  @override
  String get amazonAffiliateDisclosure =>
      'En calidad de Afiliado de Amazon, obtengo ingresos por las compras adscritas que cumplen los requisitos aplicables.';

  @override
  String get requestToJoin => 'Solicitar unirse';

  @override
  String get joinRequestSent => 'Solicitud enviada!';

  @override
  String get joinRequestPending => 'Solicitud pendiente…';

  @override
  String get joinRequestCancelled => 'Solicitud cancelada';

  @override
  String joinRequestAccepted(String name) {
    return '$name ha sido aceptado/a en el club';
  }

  @override
  String joinRequestRejected(String name) {
    return 'Solicitud de $name rechazada';
  }

  @override
  String pendingJoinRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes pendientes',
      one: '1 solicitud pendiente',
    );
    return '$_temp0';
  }

  @override
  String get reject => 'Rechazar';

  @override
  String get readingForLabel => 'LEO PARA';

  @override
  String get readingForJustMe => 'Yo';

  @override
  String get readingForDaughter => 'Mi hija';

  @override
  String get readingForSon => 'Mi hijo';

  @override
  String get readingForFriend => 'Un(a) amigo(a)';

  @override
  String get readingForGrandmother => 'Mi abuela';

  @override
  String get readingForGrandfather => 'Mi abuelo';

  @override
  String get readingForPartner => 'Mi pareja';

  @override
  String get readingForFather => 'Mi padre';

  @override
  String get readingForMother => 'Mi madre';

  @override
  String get readingForOther => 'Otro';

  @override
  String get readingForAddPrompt => '¿Leíste para alguien?';

  @override
  String readingForDisplay(String person) {
    return 'Leído para $person';
  }

  @override
  String readWithDisplay(String person) {
    return 'Leído con $person';
  }

  @override
  String get readingForStatsTitle => 'Lecturas compartidas';

  @override
  String get readingForStatsSubtitle =>
      'Tiempo dedicado a leer para tus seres queridos';

  @override
  String readingForNoStats(String person) {
    return 'Aún no tienes sesiones de lectura para $person';
  }

  @override
  String readingForSessions(int count) {
    return '$count sesiones';
  }

  @override
  String readingForMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String readingForPages(int pages) {
    return '$pages páginas';
  }

  @override
  String get refreshCovers => 'Actualizar portadas';

  @override
  String get refreshingCovers => 'Actualizando portadas…';

  @override
  String coversRefreshed(int count) {
    return '$count portada(s) actualizada(s)';
  }

  @override
  String get coversUpToDate => 'Todas las portadas están actualizadas';

  @override
  String get friendsLabel => 'Amigos';

  @override
  String get kindleLoginTitle => 'Conexión Kindle';

  @override
  String get kindleTrustBanner =>
      'Conexión directa con Amazon. Tus credenciales nunca pasan por LexDay.';

  @override
  String kindleBooksFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'libros encontrados',
      one: 'libro encontrado',
    );
    return '$_temp0';
  }

  @override
  String get kindleStepLibrary => 'Libros';

  @override
  String get kindleStepInsights => 'Stats';

  @override
  String get kindleStepImport => 'Importar';

  @override
  String get kindlePhaseLoginTitle => 'Inicia sesión en Amazon';

  @override
  String get kindlePhaseLoginSubtitle =>
      'Tus credenciales se quedan en Amazon.\nNunca tenemos acceso a ellas.';

  @override
  String get kindlePhaseConnectingTitle => '¡Conectado!';

  @override
  String get kindlePhaseConnectingSubtitle => 'Redirigiendo a tu biblioteca…';

  @override
  String get kindlePhaseLibraryTitle => 'Recuperando tus libros…';

  @override
  String get kindlePhaseLibrarySubtitle => 'Recorriendo tu biblioteca Kindle.';

  @override
  String get kindlePhaseInsightsTitle => 'Analizando tu lectura…';

  @override
  String get kindlePhaseInsightsSubtitle =>
      'Recuperando tus estadísticas de lectura.';

  @override
  String get kindlePhaseImportingTitle => 'Importando…';

  @override
  String get kindlePhaseImportingSubtitle =>
      'Tus libros se están añadiendo a tu biblioteca LexDay.';

  @override
  String get kindlePhaseDoneTitle => '¡Todo listo!';

  @override
  String get kindlePhaseDoneSubtitle =>
      'Tu biblioteca Kindle está sincronizada.';

  @override
  String get kindleOnboardingTitle => 'Conecta tu Kindle';

  @override
  String get kindleOnboardingSubtitle =>
      'Importa automáticamente tu biblioteca Kindle.\nTus credenciales se quedan en Amazon,\nnunca tenemos acceso a ellas.';

  @override
  String get kindleOnboardingButton => 'Conectar mi Kindle';

  @override
  String get kindleOnboardingSkip => 'Saltar este paso';

  @override
  String get kindlePhaseErrorTitle => 'La sincronización tardó demasiado';

  @override
  String get kindlePhaseErrorSubtitle =>
      'Amazon no respondió a tiempo.\nPuedes intentar de nuevo, normalmente tarda unos segundos.';

  @override
  String get kindleRetryButton => 'Reintentar';

  @override
  String get kindleReviewTitle => 'Elige tus libros';

  @override
  String get kindleReviewSubtitle =>
      'Desmarca los que no quieras ver en tu biblioteca LexDay.';

  @override
  String get kindleReviewSelectAll => 'Seleccionar todo';

  @override
  String get kindleReviewDeselectAll => 'Deseleccionar todo';

  @override
  String kindleReviewSelectedCount(int selected, int total) {
    return '$selected/$total seleccionados';
  }

  @override
  String kindleReviewImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importar $count libros',
      one: 'Importar 1 libro',
      zero: 'Ningún libro para importar',
    );
    return '$_temp0';
  }

  @override
  String get kindleReviewStatusReading => 'Leyendo';

  @override
  String get kindleReviewStatusFinished => 'Terminado';

  @override
  String get kindleReviewStatusToRead => 'Por leer';

  @override
  String get premiumFeature => 'Función Premium';

  @override
  String get unlockFeatureWith => 'Desbloquear con Premium';

  @override
  String get premiumUpsellCta => 'Descubrir Premium';

  @override
  String get billingIssueTitle => 'Problema de pago';

  @override
  String get billingIssueSubtitle =>
      'Verifica tu método de pago para continuar';

  @override
  String savingsPercent(int percent) {
    return 'Ahorra $percent%';
  }

  @override
  String get trialBadge => '7 días gratis';

  @override
  String get perMonth => '/mes';

  @override
  String thenPerYear(String price) {
    return 'luego $price/año';
  }

  @override
  String get noCommitment => 'Sin compromiso';

  @override
  String get recommended => '✦ Recomendado';

  @override
  String get freeIncludedSessions => 'Sesiones ilimitadas';

  @override
  String get freeIncludedLibrary => 'Biblioteca ilimitada';

  @override
  String get freeIncludedStats => 'Estadísticas y seguimiento completos';

  @override
  String get freeIncludedFeed => 'Feed social';

  @override
  String get freeIncludedGoals => 'Objetivos e insignias básicas';

  @override
  String get freeIncludedWrapped => 'Wrapped mensual y anual';

  @override
  String get freeIncludedWidget => 'Widget iOS';

  @override
  String get fabTooltip => 'Empezar una lectura';

  @override
  String get shareMySession => 'Compartir mi sesión';

  @override
  String get saveImage => 'Guardar la imagen';

  @override
  String get imageSaved => 'Imagen guardada';

  @override
  String get staleSessionModalTitle => 'Sesión en curso';

  @override
  String get staleSessionModalBody =>
      'Tienes una sesión de lectura activa. ¿Has terminado de leer?';

  @override
  String get staleSessionFinishButton => 'Terminar';

  @override
  String get staleSessionContinueButton => 'Continuar';

  @override
  String get staleSessionNotifTitle => 'Sesión de lectura en curso';

  @override
  String get staleSessionNotifBody =>
      'Dejaste una sesión de lectura abierta. ¿Has terminado?';

  @override
  String wrappedBannerTitle(String month) {
    return '¡Tu Wrapped $month ya está aquí!';
  }

  @override
  String get wrappedBannerSubtitle => 'Sumérgete en tu mes en cifras';

  @override
  String get wrappedBannerDismiss => 'Cerrar';

  @override
  String get groupLibrary => 'Biblioteca';

  @override
  String get groupLibrarySubtitle => 'Listas de lectura del club';

  @override
  String get groupLibraryEmpty => 'Aún no hay listas';

  @override
  String get groupLibraryEmptyHint =>
      'Crea una primera lista para compartir lecturas con el club.';

  @override
  String get groupLibraryViewAll => 'Ver todo';

  @override
  String get groupLibraryNewList => 'Nueva lista';

  @override
  String get groupLibraryListTitle => 'Nombre de la lista';

  @override
  String get groupLibraryListTitlePlaceholder => 'Ej. Lecturas de verano';

  @override
  String get groupLibraryListDescription => 'Descripción (opcional)';

  @override
  String get groupLibraryListDescriptionPlaceholder =>
      '¿De qué trata esta lista?';

  @override
  String get groupLibraryCreateList => 'Crear lista';

  @override
  String get groupLibraryDeleteList => 'Eliminar lista';

  @override
  String groupLibraryDeleteListConfirm(String title) {
    return '¿Eliminar \"$title\"? Los libros referenciados se quitarán de la lista.';
  }

  @override
  String groupLibraryBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
      zero: 'Sin libros',
    );
    return '$_temp0';
  }

  @override
  String get groupLibraryAddBook => 'Añadir un libro';

  @override
  String get groupLibraryAddBookFromLibrary => 'Desde mi biblioteca';

  @override
  String get groupLibraryAddBookFromSearch => 'Buscar un libro';

  @override
  String get groupLibraryRemoveBook => 'Quitar de la lista';

  @override
  String get groupLibraryListEmpty => 'Sin libros en esta lista';

  @override
  String get groupLibraryListEmptyHint => 'Toca «+» para añadir un libro.';

  @override
  String groupLibraryAddedBy(String name) {
    return 'Añadido por $name';
  }

  @override
  String groupLibraryCreatedBy(String name) {
    return 'Creada por $name';
  }

  @override
  String get reportSheetTitle => 'Reportar';

  @override
  String get reportSheetSubtitle =>
      'Cuéntanos qué pasa. Los reportes son confidenciales y los revisa nuestro equipo.';

  @override
  String get reportDetailsLabel => 'Detalles adicionales (opcional)';

  @override
  String get reportDetailsHint =>
      'Añade contexto para ayudarnos a moderar más rápido…';

  @override
  String get reportSubmitButton => 'Enviar reporte';

  @override
  String get reportSubmittedMessage =>
      'Reporte enviado. Gracias por mantener la comunidad segura.';

  @override
  String get reportAlreadySubmittedMessage => 'Ya reportaste este contenido.';

  @override
  String get reportNotAuthenticatedMessage =>
      'Necesitas iniciar sesión para reportar.';

  @override
  String get reportErrorMessage =>
      'No se pudo enviar el reporte. Inténtalo de nuevo.';

  @override
  String get reportReasonSpam => 'Spam o engañoso';

  @override
  String get reportReasonHarassment => 'Acoso o intimidación';

  @override
  String get reportReasonHateSpeech => 'Discurso de odio';

  @override
  String get reportReasonSexualContent => 'Contenido sexual o explícito';

  @override
  String get reportReasonViolence => 'Violencia o conducta peligrosa';

  @override
  String get reportReasonSelfHarm => 'Autolesión o suicidio';

  @override
  String get reportReasonMisinformation => 'Información falsa';

  @override
  String get reportReasonImpersonation => 'Suplantación de identidad';

  @override
  String get reportReasonIllegal => 'Actividad ilegal';

  @override
  String get reportReasonOther => 'Otra razón';

  @override
  String get reportUserAction => 'Reportar usuario';

  @override
  String get reportCommentAction => 'Reportar comentario';

  @override
  String get reportActivityAction => 'Reportar publicación';

  @override
  String get blockUserAction => 'Bloquear usuario';

  @override
  String get unblockUserAction => 'Desbloquear';

  @override
  String blockUserConfirmTitle(String name) {
    return '¿Bloquear a $name?';
  }

  @override
  String get blockUserConfirmMessage =>
      'No podrá encontrarte ni interactuar contigo, y tú no verás su contenido. Si erais amigos, la amistad se eliminará.';

  @override
  String get blockUserConfirmCta => 'Bloquear';

  @override
  String get userBlockedMessage => 'Usuario bloqueado.';

  @override
  String get userUnblockedMessage => 'Usuario desbloqueado.';

  @override
  String get blockUserErrorMessage =>
      'No se pudo bloquear a este usuario. Inténtalo de nuevo.';

  @override
  String get blockedUsersTitle => 'Usuarios bloqueados';

  @override
  String get blockedUsersEmpty => 'No has bloqueado a nadie.';

  @override
  String get manualSearchTitle => 'Buscar un libro';

  @override
  String get manualSearchHint => 'Título, autor o ISBN';

  @override
  String get manualSearchClear => 'Borrar';

  @override
  String get manualSearchRetry => 'Reintentar';

  @override
  String get manualSearchEmptyTitle =>
      'Encuentra tu libro en unas pocas letras';

  @override
  String get manualSearchEmptyHint =>
      'Escribe un título, un autor o un ISBN. Las sugerencias aparecen mientras escribes.';

  @override
  String get manualSearchTipTitle => 'Ej.: «Harry Potter mago»';

  @override
  String get manualSearchTipAuthor => 'Ej.: «Harari Sapiens»';

  @override
  String get manualSearchTipIsbn =>
      'También puedes pegar un ISBN (10 o 13 dígitos)';

  @override
  String get manualSearchTrendingTitle => 'Tendencias del momento';

  @override
  String get manualSearchNoResults => 'No se encontraron libros';

  @override
  String get manualSearchNoResultsHint =>
      'Prueba con otra ortografía, añade el nombre del autor o elimina algunas palabras.';

  @override
  String get totalPagesUnknownLabel => 'Número total de páginas';

  @override
  String get totalPagesUnknownHint =>
      'No lo tenemos para este libro — indícalo para seguir tu progreso.';

  @override
  String get totalPagesPlaceholder => 'ej. 320';

  @override
  String get totalPagesSaveBtn => 'Guardar';

  @override
  String get totalPagesSaved => 'Número de páginas guardado ✓';

  @override
  String get totalPagesSaveError => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get totalPagesInvalid => 'Introduce un número válido (> 0).';

  @override
  String get statsPageTitle => 'Estadísticas';

  @override
  String get statsPageHeading => 'Estadísticas de lectura';

  @override
  String get statsPageComingSoon => 'Próximamente';

  @override
  String get allBadgesPageTitle => 'Mis insignias';

  @override
  String get badgesFilterAll => 'Todos';

  @override
  String get badgeUnlockWhy => 'Por qué lo has ganado';

  @override
  String get peopleYouMayKnowPageTitle => 'Descubrir';

  @override
  String get addBookPageTitle => 'Añadir un libro';

  @override
  String get addBookSearchHeading => 'Búsqueda en Google Books';

  @override
  String get addBookSearchHint => 'Título, autor o ISBN';

  @override
  String get addBookSaveBtn => 'Guardar';

  @override
  String get startReadingPageTitle => 'Empezar a leer';

  @override
  String get startReadingSelectedBook => 'Libro seleccionado';

  @override
  String get feedSectionListsForYou => 'Listas para ti';

  @override
  String get feedSectionTrending => 'Tendencias';

  @override
  String get feedSectionPublicClubs => 'Descubre clubs públicos';

  @override
  String get feedGuestCtaTitle => 'Únete a LexDay';

  @override
  String get feedGuestCtaSubtitle => 'Sigue tus lecturas, amigos y objetivos.';

  @override
  String get legalNoticeTitle => 'Aviso legal';

  @override
  String get onboardingHabitQuestion => '¿Cómo lees\nmás a menudo?';

  @override
  String get onboardingHabitEreaderLabel => 'Lector electrónico';

  @override
  String get onboardingHabitEreaderSubtitle => 'Kindle, Kobo...';

  @override
  String get onboardingHabitPaperLabel => 'Papel';

  @override
  String get onboardingHabitPaperSubtitle => 'Libros físicos';

  @override
  String get onboardingHabitMixLabel => 'Una mezcla';

  @override
  String get onboardingHabitMixSubtitle => '¡Ambos!';

  @override
  String get autoFreezeUsedTitle => '¡Tu flow ha sido protegido!';

  @override
  String autoFreezeUsedBody(int days) {
    return 'Un freeze automático salvó tu racha de $days días. Lee unas páginas hoy para mantenerla.';
  }

  @override
  String get autoFreezeUsedCta => 'Continuar mi racha';

  @override
  String get feedGoalsCardTitle => 'Mis objetivos';

  @override
  String get feedGoalsCta => 'Fíjate un objetivo de lectura';

  @override
  String get rateBookSheetTitle => 'Puntúa este libro';

  @override
  String rateBookSheetTitleWithBook(String title) {
    return '¡Has terminado «$title»!';
  }

  @override
  String get rateBookSheetSubtitle => '¿Qué te pareció?';

  @override
  String get bookRatingSaved => '¡Puntuación guardada!';

  @override
  String get bookRatingError => 'No se pudo guardar la puntuación';

  @override
  String get yourRating => 'Mi puntuación';

  @override
  String get rateThisBook => 'Puntuar este libro';

  @override
  String get rateBookRefine => 'Añade más detalles';

  @override
  String get criteriaWriting => 'Escritura';

  @override
  String get criteriaStory => 'Historia';

  @override
  String get criteriaPace => 'Ritmo';

  @override
  String get criteriaDifficulty => 'Dificultad';

  @override
  String get criteriaLevelWeak => 'Regular';

  @override
  String get criteriaLevelGood => 'Bien';

  @override
  String get criteriaLevelExcellent => 'Excelente';

  @override
  String get paceSlow => 'Lento';

  @override
  String get paceBalanced => 'Equilibrado';

  @override
  String get paceFast => 'Trepidante';

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyMedium => 'Medio';

  @override
  String get difficultyHard => 'Exigente';

  @override
  String get emotionTagsLabel => 'Este libro fue…';

  @override
  String get emotionMoving => 'Conmovedor';

  @override
  String get emotionFunny => 'Divertido';

  @override
  String get emotionInstructive => 'Instructivo';

  @override
  String get emotionComforting => 'Reconfortante';

  @override
  String get emotionDisturbing => 'Perturbador';

  @override
  String get emotionGripping => 'Apasionante';

  @override
  String get emotionInspiring => 'Inspirador';

  @override
  String get emotionDark => 'Oscuro';

  @override
  String get emotionPoetic => 'Poético';

  @override
  String get emotionMindBlowing => 'Alucinante';

  @override
  String get reviewHint => 'Tu opinión en pocas palabras…';

  @override
  String get wouldRecommendLabel => 'Lo recomiendo';

  @override
  String get wouldRereadLabel => 'Lo releería';

  @override
  String get shareWithFriends => 'Compartir con mis amigos';

  @override
  String get feedRatedBook => 'puntuó un libro';

  @override
  String get feedRecommendedBadge => 'Recomendado';

  @override
  String get filterAbandoned => 'Abandonados';

  @override
  String get abandonedBooks => 'Libros abandonados';

  @override
  String get noAbandonedBooks => 'Ningún libro abandonado';

  @override
  String get abandonBookAction => 'Abandonar este libro';

  @override
  String get abandonBookConfirmTitle => '¿Abandonar este libro?';

  @override
  String get abandonBookConfirmBody =>
      'Podrás retomarlo más tarde desde tu biblioteca.';

  @override
  String get abandonBookConfirmYes => 'Sí, lo dejo';

  @override
  String get abandonSheetTitle => 'Vas a abandonar este libro';

  @override
  String get abandonSheetSubtitle => '¿Una nota igualmente? Es opcional.';

  @override
  String get watchCatchupTitle => 'Lectura desde tu Watch';

  @override
  String watchCatchupBody(int minutes) {
    return '$minutes min registrados desde tu Apple Watch. Completa las páginas para actualizar tu progreso.';
  }

  @override
  String get watchCatchupStartPage => 'Página de inicio';

  @override
  String get watchCatchupEndPage => 'Página final';

  @override
  String get watchCatchupScan => 'Escanear la página';

  @override
  String get watchCatchupSave => 'Guardar';

  @override
  String get watchCatchupSkip => 'Ignorar';

  @override
  String get watchCatchupEnterPages => 'Indica las páginas de inicio y final.';

  @override
  String get watchCatchupOcrFailed =>
      'Número de página no detectado, inténtalo de nuevo o escríbelo.';

  @override
  String get watchCatchupError => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get addPastSessionButton => 'Añadir una lectura pasada';

  @override
  String get addPastSessionTitle => 'Lectura pasada';

  @override
  String get addPastSessionDuration => '¿Cuánto tiempo leíste?';

  @override
  String get addPastSessionCustomDuration => 'Duración (minutos)';

  @override
  String get addPastSessionToday => 'Hoy';

  @override
  String get addPastSessionSave => 'Guardar la lectura';

  @override
  String get addPastSessionSaved => '¡Lectura guardada!';

  @override
  String get addPastSessionEnterDuration => 'Indica cuánto tiempo leíste.';

  @override
  String get addPastSessionBackdatedInfo =>
      'Esta lectura contará en tus estadísticas pero no para tu llama.';

  @override
  String get addPastSessionTooShortWarning =>
      'Menos de 2 min o ninguna página: esta lectura no contará para tu llama.';

  @override
  String get addPastSessionActiveSessionError =>
      'Termina primero tu sesión en curso de este libro.';

  @override
  String scanIsbnDetected(String code) {
    return 'ISBN detectado: $code';
  }

  @override
  String get scanNoBookForIsbn =>
      'No se encontró ningún libro para este ISBN. Prueba el escaneo de portada.';

  @override
  String scanSearchError(String error) {
    return 'Error de búsqueda: $error';
  }

  @override
  String get scanNoTextDetected => 'No se detectó texto en la portada.';

  @override
  String get scanNoBookFound =>
      'No se encontró ningún libro. Prueba la búsqueda manual.';

  @override
  String get scanIsbnTitle => 'Escanear ISBN';

  @override
  String get scanCoverTitle => 'Escanear portada';

  @override
  String get manualSearchTooltip => 'Búsqueda manual';

  @override
  String get coverLabel => 'Portada';

  @override
  String get scanPaused => 'Escáner en pausa';

  @override
  String get scanPointCamera => 'Apunta la cámara al código de barras ISBN';

  @override
  String get scanBarcodeHint => '(en la contraportada, empieza por 978 o 979)';

  @override
  String get scanNoBarcodeHint =>
      '¿Sin código de barras? Usa la pestaña \"Portada\"';

  @override
  String get scanAnalyzingCover => 'Analizando la portada...';

  @override
  String get scanScannedCover => 'Portada escaneada:';

  @override
  String get scanDetectedText => 'Texto detectado';

  @override
  String get scanPhotographCover => 'Fotografía la portada';

  @override
  String get scanCoverExplain => 'Detectamos el título y encontramos el libro';

  @override
  String get scanStepDetection => 'Detección';

  @override
  String get scanStepSearch => 'Búsqueda';

  @override
  String get scanIsbnAutoDetect =>
      'Si el ISBN es visible, se detectará automáticamente';

  @override
  String get scanResults => 'Resultados:';

  @override
  String bookAddedShort(String title) {
    return '$title añadido';
  }

  @override
  String get emptyLibraryUseSearch =>
      'Usa la pestaña Buscar para encontrar y añadir libros.';

  @override
  String get searchBookByTitleAuthorHint => 'Busca un libro por título o autor';

  @override
  String get chooseCoverTitle => 'Elegir una portada';

  @override
  String get noCoversAvailable => 'No hay portadas disponibles';

  @override
  String get coversComingSoon => 'Pronto habrá más portadas.';

  @override
  String get bookHiddenFromOthers => 'Libro oculto para otros usuarios';

  @override
  String get bookVisibleToOthers => 'Libro visible para otros usuarios';

  @override
  String get errorUpdating => 'Error al actualizar';

  @override
  String get markBookFinishedQuestion => '¿Marcar este libro como terminado?';

  @override
  String get bookMarkedFinished => '¡Libro marcado como terminado!';

  @override
  String get bookHiddenTooltip => 'Libro oculto para los demás';

  @override
  String get hideBookTooltip => 'Ocultar este libro';

  @override
  String get kindleBook => 'Libro Kindle';

  @override
  String get scannedBook => 'Libro escaneado';

  @override
  String get addGenre => 'Añadir un género';

  @override
  String sessionStartedAtPage(int page) {
    return 'Iniciada en la página $page';
  }

  @override
  String sinceDuration(String duration) {
    return 'Desde hace $duration';
  }

  @override
  String get endThisReading => 'Terminar esta lectura';

  @override
  String get progressPhotoHint =>
      'Sigue tu progreso tomando una foto o introduciendo el número de página.';

  @override
  String get markAsFinished => 'Marcar como terminado';

  @override
  String currentlyAtPage(String page) {
    return 'Actualmente en la página $page';
  }

  @override
  String remainingAiSummaries(int count, int max) {
    return '$count/$max resúmenes restantes';
  }

  @override
  String get noAnnotationsForBook =>
      'No hay anotaciones para este libro.\n¡Anota durante tus sesiones!';

  @override
  String aiSheetExplain(int count) {
    return 'La IA analiza tus $count anotaciones para crear una ficha de lectura personalizada: temas clave, citas destacadas, progresión y síntesis.';
  }

  @override
  String get generateMySheet => 'Generar mi ficha';

  @override
  String get regenerate => 'Regenerar';

  @override
  String get sheetTakeaways => 'Ideas clave';

  @override
  String get sheetOpenQuestions => 'Preguntas abiertas';

  @override
  String get sheetSentToNotion => '¡Ficha enviada a Notion!';

  @override
  String get aiSummaryLabel => 'Resumen IA';

  @override
  String get summarizing => 'Resumiendo...';

  @override
  String get summarizeAction => 'Resumir';

  @override
  String usedMonthlySummaries(int count) {
    return 'Has usado tus $count resúmenes del mes';
  }

  @override
  String get premiumSummariesUpsell =>
      'Pásate a Premium para resumir todos tus pasajes sin límite';

  @override
  String get retryNextMonth => 'Vuelve a intentarlo el mes que viene';

  @override
  String addedToListNamed(String title) {
    return 'Añadido a \"$title\"';
  }

  @override
  String get barcodeLabel => 'Código de barras';

  @override
  String get scanStepPhoto => 'Foto';

  @override
  String get chooseGenre => 'Elegir el género';

  @override
  String get profileCurrentSection => 'Ahora mismo';

  @override
  String profileCurrentSince(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'desde hace $count días',
      one: 'desde hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String profilePageProgress(int current, int total) {
    return 'p. $current / $total';
  }

  @override
  String get profileFavoritesSection => 'Sus favoritos';

  @override
  String get profileCommonSection => 'Los habéis leído ambos';

  @override
  String get profileCommonSubtitle =>
      'Libros presentes en vuestras dos bibliotecas';

  @override
  String get profileYouLabel => 'Tú';

  @override
  String get profileLibrarySection => 'Su biblioteca';

  @override
  String get profileToReadChip => 'Deseos';

  @override
  String get profileSeeFullLibrary => 'Ver toda su biblioteca';

  @override
  String memberSinceDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Miembro desde hace $count días',
      one: 'Miembro desde hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String memberSinceWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Miembro desde hace $count semanas',
      one: 'Miembro desde hace 1 semana',
    );
    return '$_temp0';
  }

  @override
  String memberSinceMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Miembro desde hace $count meses',
      one: 'Miembro desde hace 1 mes',
    );
    return '$_temp0';
  }

  @override
  String memberSinceYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Miembro desde hace $count años',
      one: 'Miembro desde hace 1 año',
    );
    return '$_temp0';
  }

  @override
  String get profileTheirRating => 'Su nota';

  @override
  String sessionPageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get chooseNameTitle => '¿Cómo quieres aparecer?';

  @override
  String get chooseNameSubtitle =>
      'Es el nombre que verán tus amigos y otros lectores en LexDay.';

  @override
  String get nameRejected => 'No se pudo aceptar este nombre. Prueba con otro.';

  @override
  String get feedbackTooltip => 'Enviar mi opinión';

  @override
  String get feedbackSheetTitle => 'Enviar mi opinión';

  @override
  String get feedbackSheetSubtitle =>
      '¿Un error, una idea, algo que te molesta? Cuéntanoslo todo — cada opinión nos ayuda a mejorar LexDay.';

  @override
  String get feedbackMessageLabel => 'Tu mensaje';

  @override
  String get feedbackMessageHint => 'Escribe tu opinión aquí…';

  @override
  String get feedbackSubmitButton => 'Enviar';

  @override
  String get feedbackSentMessage => '¡Gracias por tu opinión!';

  @override
  String get feedbackErrorMessage =>
      'No se pudo enviar tu opinión. Inténtalo de nuevo.';

  @override
  String get fabLogPastRead => 'Acabo de leer';

  @override
  String get highlightTitle => 'Subraya el pasaje';

  @override
  String get highlightAnalyzing => 'Leyendo la foto…';

  @override
  String get highlightHint => 'Desliza el dedo sobre el pasaje';

  @override
  String get highlightNoText =>
      'No se detectó texto. Prueba con una foto más nítida o deja que la IA lea la página.';

  @override
  String get highlightSelectAll => 'Seleccionar todo';

  @override
  String get highlightClear => 'Borrar';

  @override
  String get highlightUse => 'Usar';

  @override
  String get highlightOneWord => '1 palabra subrayada';

  @override
  String highlightWordCount(int count) {
    return '$count palabras subrayadas';
  }

  @override
  String get highlightEnhanceAi => 'Corregir con IA';

  @override
  String get highlightExtractAi => 'Leer con IA';

  @override
  String get highlightEnhancing => 'Releyendo…';

  @override
  String get highlightAiDone => 'Pasaje releído por la IA';

  @override
  String get highlightAiLabel => 'Texto releído por la IA';

  @override
  String get highlightModeMove => 'Zoom / mover';

  @override
  String get highlightModeSelect => 'Subrayar';

  @override
  String get highlightImageError => 'No se puede abrir esta foto.';

  @override
  String get highlightRetakePhoto => 'Volver a tomar la foto';

  @override
  String get takePhotoAction => 'Hacer una foto';

  @override
  String get editHighlight => 'Editar el subrayado';

  @override
  String pageDetectedSuggestion(int page) {
    return 'Página $page detectada';
  }

  @override
  String get capturePassageFab => 'Guardar un pasaje';

  @override
  String get capturePassageTitle => 'Guardar este pasaje';

  @override
  String get capturePassageSave => 'Guardar';

  @override
  String get capturePassageSaved => 'Pasaje guardado';

  @override
  String get capturePassageNoBook => 'Elegir un libro';

  @override
  String get capturePassageNeedBook => 'Elige un libro para este pasaje.';

  @override
  String get capturePassagePageLabel => 'Página';

  @override
  String get capturePassageChooseBook => '¿Qué libro?';

  @override
  String get capturePassageScanCover => 'Escanear la portada de un libro nuevo';

  @override
  String get capturePassageCameraError => 'No se pudo abrir la cámara.';

  @override
  String get myPassages => 'Mis pasajes';

  @override
  String get myPassagesSearchHint => 'Buscar en mis pasajes…';

  @override
  String get myPassagesNoResult => 'Ningún pasaje coincide con esta búsqueda.';

  @override
  String get myPassagesEmptyTitle => 'Todavía no has guardado nada';

  @override
  String get myPassagesEmptyBody =>
      'Fotografía una página y subraya el pasaje con el dedo: te esperará aquí.';

  @override
  String myPassagesPage(int page) {
    return 'p. $page';
  }

  @override
  String get myPassagesCopy => 'Copiar el texto';

  @override
  String get myPassagesCopied => 'Pasaje copiado';

  @override
  String get myPassagesDeleteTitle => '¿Eliminar este pasaje?';

  @override
  String get myPassagesDeleteBody =>
      'El texto y la foto se eliminarán definitivamente.';

  @override
  String get myPassagesDeleteConfirm => 'Eliminar';

  @override
  String get myPassagesSourceKindle => 'Kindle';

  @override
  String get myPassagesNoteLabel => 'Mi nota';

  @override
  String get myPassagesUnknownBook => 'Libro desconocido';

  @override
  String myPassagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 's',
      one: '',
    );
    return '$count pasaje$_temp0';
  }

  @override
  String get startPageOptionalLabel => 'PÁGINA INICIAL · OPCIONAL';

  @override
  String willResumeAtPage(int page) {
    return 'Retomarás en la página $page';
  }

  @override
  String get willStartAtBeginning => 'Empezarás desde el principio';

  @override
  String abandonSessionElapsed(String duration) {
    return 'Llevas leyendo $duration.';
  }

  @override
  String get abandonDeletesTime =>
      'Abandonar elimina definitivamente este tiempo de lectura.';

  @override
  String get abandonKeepReading => 'Seguir leyendo';

  @override
  String get abandonEndInstead => 'Terminar la sesión';

  @override
  String get abandonDiscard => 'Eliminar de todos modos';

  @override
  String get focusModeSettingsEntry => 'Modo sin distracciones';

  @override
  String get focusModeTitle => 'Modo sin distracciones';

  @override
  String get focusModeIntroTitle => 'Silencia las notificaciones mientras lees';

  @override
  String get focusModeIntroBody =>
      'Con dos automatizaciones en la app Atajos de Apple, tu iPhone activa «No molestar» al abrir LexDay y vuelve a la normalidad al salir. Configuración única, en 2 minutos.';

  @override
  String get focusModeAutomation1Title => 'Al abrir LexDay';

  @override
  String get focusModeAutomation1Subtitle =>
      'Activar No molestar automáticamente';

  @override
  String get focusModeAutomation2Title => 'Al cerrar LexDay';

  @override
  String get focusModeAutomation2Subtitle => 'Desactivar No molestar';

  @override
  String get focusModeStepOpenShortcuts =>
      'Abre la app Atajos (preinstalada en tu iPhone)';

  @override
  String get focusModeStepAutomationTab =>
      'Ve a la pestaña «Automatización» y toca «Nueva automatización»';

  @override
  String get focusModeStepChooseApp => 'Elige «App» y selecciona LexDay';

  @override
  String get focusModeStepIsOpened =>
      'Marca «Se abre» y «Ejecutar de inmediato»';

  @override
  String get focusModeStepIsClosed =>
      'Marca «Se cierra» y «Ejecutar de inmediato»';

  @override
  String get focusModeStepActionOn =>
      'Añade la acción «Establecer modo de concentración» → No molestar → Activar';

  @override
  String get focusModeStepActionOff =>
      'Añade la acción «Establecer modo de concentración» → No molestar → Desactivar';

  @override
  String get focusModeOpenShortcuts => 'Abrir Atajos';

  @override
  String get focusModeNote =>
      'Es un ajuste 100 % de iOS: LexDay no accede a nada y puedes eliminar la automatización cuando quieras en Atajos.';

  @override
  String get focusModeShortcutsUnavailable =>
      'No se pudo abrir Atajos. Reinstálala desde el App Store.';

  @override
  String get focusSuggestionTitle => '¿Leer sin interrupciones?';

  @override
  String get focusSuggestionBody =>
      'Tu iPhone puede activar «No molestar» automáticamente en cada sesión. Configuración única de 2 minutos.';

  @override
  String get focusSuggestionCta => 'Ver cómo';

  @override
  String get onboardingFirstSessionReady => '¿Lista para leer?';

  @override
  String get onboardingFirstSessionHint =>
      'Con 5 minutos basta para empezar. Para cuando quieras.';

  @override
  String get onboardingFirstSessionCta => 'Leer 5 minutos ahora';

  @override
  String get onboardingFirstSessionLater => 'Ahora no';

  @override
  String get onboardingNoBookTitle => '¡Todo listo!';

  @override
  String get onboardingNoBookBody =>
      'Añade un libro cuando quieras para empezar tu primera sesión de lectura.';

  @override
  String get onboardingNoBookCta => 'Vamos';

  @override
  String get onboardingReminderTitle => '¿Te lo recordamos mañana?';

  @override
  String onboardingReminderBody(String title) {
    return 'Un solo recordatorio para retomar «$title» — y nada más hasta que hayas leído.';
  }

  @override
  String get onboardingReminderYes => 'Sí, recuérdamelo';

  @override
  String get onboardingReminderNo => 'No, gracias';

  @override
  String get onboardingReminderPick => 'O elige cuándo leer:';

  @override
  String get onboardingReminderTonight => 'Esta noche · 21 h';

  @override
  String get onboardingReminderTomorrowMorning => 'Mañana por la mañana · 8 h';

  @override
  String get onboardingReminderTomorrowEvening => 'Mañana por la noche · 21 h';

  @override
  String get onboardingReminderNone => 'Sin recordatorio';

  @override
  String get onboardingBookInHandQuestion => '¿Tienes tu libro a mano?';

  @override
  String get onboardingBookInHandHint =>
      'Con 5 minutos basta para empezar. Si no, te lo recordamos en el momento adecuado.';

  @override
  String get onboardingBookInHandYes => 'Sí, leo 5 minutos';

  @override
  String onboardingBookInHandNo(String slot) {
    return 'No, recuérdamelo ($slot)';
  }

  @override
  String onboardingRemindMeAt(String slot) {
    return 'Recuérdamelo: $slot';
  }

  @override
  String get firstSessionRetryTitle => '¿No tienes tu libro a mano?';

  @override
  String get firstSessionRetryBody =>
      'No pasa nada. Elige cuándo leerás y te lo recordaremos.';

  @override
  String get firstSessionRetryNotifBody =>
      '¿5 minutos de lectura? Tu libro te espera.';

  @override
  String get onboardingReminderNotifTitle => 'Es hora de leer 📖';

  @override
  String onboardingReminderNotifBody(String title) {
    return '¿5 minutos con «$title»? Tu libro te espera.';
  }

  @override
  String get firstSessionGoalTitle => 'Fíjate un pequeño objetivo';

  @override
  String get firstSessionGoalBody =>
      'Elige uno para mantener el ritmo. Puedes cambiarlo cuando quieras.';

  @override
  String get firstSessionGoalPresetMinutes => '10 min al día';

  @override
  String get firstSessionGoalPresetDays => '3 días a la semana';

  @override
  String get firstSessionGoalPresetBook => '1 libro al mes';

  @override
  String get firstSessionGoalLater => 'Más tarde';

  @override
  String get firstSessionGoalSaved => 'Objetivo guardado ✓';

  @override
  String get goalReminderTitle => '¿Te recordamos tu objetivo?';

  @override
  String goalReminderBody(String goal) {
    return 'Un recordatorio al día para mantener «$goal», mientras no hayas leído. Puedes desactivarlo cuando quieras en los ajustes.';
  }

  @override
  String get friendChallengeTitle => 'Lee con un amigo';

  @override
  String get friendChallengeBody =>
      'Un reto de dos es más fácil de cumplir: 10 minutos al día durante 7 días. Te escribimos el mensaje.';

  @override
  String get friendChallengeCta => 'Enviar el reto';

  @override
  String friendChallengeShareText(String link) {
    return '📚 Reto: ¿leemos 10 minutos al día durante 7 días?\n\nUso LexDay para seguir mis lecturas, únete y nos motivamos juntos.\n$link';
  }

  @override
  String referralSmsText(String link) {
    return '¡Únete a mí en LexDay para seguir nuestras lecturas juntos! Ambos ganamos 14 días de premium: $link';
  }

  @override
  String referralProgressTitle(int target) {
    return 'Próximo hito: $target amigos';
  }

  @override
  String get referralReward3 => '+1 mes de premium gratis';

  @override
  String get referralReward5 => '+3 meses de premium gratis';

  @override
  String get referralProgressHint =>
      'Un amigo cuenta en cuanto termina su primera sesión de lectura.';

  @override
  String get referralProgressDone =>
      'Has alcanzado todos los hitos. ¡Gracias por ayudar a crecer a LexDay! 🎉';

  @override
  String get referralPageHeadline =>
      'Invita a un amigo, ambos ganáis 14 días de premium';

  @override
  String get referralPageSubtitle =>
      'Comparte tu código. En cuanto tu amigo empiece a leer, ambos recibís 14 días de premium.';

  @override
  String get referralPageYourCode => 'Tu código';

  @override
  String get referralPageCopy => 'Copiar';

  @override
  String get referralPageCopied => '¡Código copiado!';

  @override
  String get referralPageShareButton => 'Compartir mi enlace';

  @override
  String get referralPageShareSubject => 'Únete a mí en LexDay';

  @override
  String get referralPageInvited => 'Amigos invitados';

  @override
  String get referralPageRewards => 'Recompensas';

  @override
  String get referralPageHaveCode => '¿Tienes un código?';

  @override
  String get referralPagePasteTooltip => 'Pegar código';

  @override
  String get referralPageValidate => 'Aplicar';

  @override
  String get referralPageNoClipboardCode =>
      'No hay ningún código válido en el portapapeles';

  @override
  String get referralPageApplied =>
      '¡Código aplicado! Empieza a leer para desbloquear vuestros 14 días de premium.';

  @override
  String get referralPageInvalidCode => 'Este código no existe.';

  @override
  String get referralPageSelfReferral => 'No puedes usar tu propio código.';

  @override
  String get referralPageAlreadyReferred =>
      'Ya has usado un código de invitación.';

  @override
  String get referralPageNotEligible =>
      'Las invitaciones son solo para cuentas nuevas.';

  @override
  String get referralPageError => 'Ha ocurrido un error. Inténtalo de nuevo.';

  @override
  String get referralPromptBookTitle => '¿Y si leéis el próximo juntos?';

  @override
  String get referralPromptBookBody =>
      'Envía un mensaje a un amigo al que le guste leer: ambos ganáis 14 días de premium en cuanto empiece a leer.';

  @override
  String referralPromptStreakTitle(int days) {
    return '$days días seguidos leyendo 🔥';
  }

  @override
  String get referralPromptStreakBody =>
      'Es más fácil seguir juntos. Invita a un amigo: ambos ganáis 14 días de premium en cuanto empiece a leer.';

  @override
  String referralBookShareText(String title, String link) {
    return '📚 ¡Acabo de terminar «$title»! ¿Leemos el próximo juntos? Sigo mis lecturas con LexDay: únete y ambos ganamos 14 días de premium cuando empieces a leer.\n$link';
  }

  @override
  String referralStreakShareText(int days, String link) {
    return '🔥 ¡$days días seguidos leyendo! ¿Me sigues el ritmo? Uso LexDay para no parar: únete y ambos ganamos 14 días de premium cuando empieces a leer.\n$link';
  }

  @override
  String get referralPromptChallengeTitle => 'Reto superado 🎉';

  @override
  String get referralPromptChallengeBody =>
      '¿Listo para el próximo? Invita a un amigo a acompañarte: ambos ganáis 14 días de premium en cuanto empiece a leer.';

  @override
  String referralChallengeShareText(String link) {
    return '🎯 ¡Acabo de superar mi reto de lectura en LexDay! ¿Haces el próximo conmigo? Ambos ganamos 14 días de premium cuando empieces a leer.\n$link';
  }

  @override
  String referralShareCodeLine(String code) {
    return 'Mi código de invitación: $code';
  }

  @override
  String get referralPromptCta => 'Invitar a un amigo';

  @override
  String referralPromptShareText(String link) {
    return '📚 Sigo mis lecturas con LexDay. Únete: ¡ambos ganamos 14 días de premium cuando empieces a leer!\n$link';
  }

  @override
  String get referralInviteTooltip => 'Invitar a un amigo';

  @override
  String get ffTitleAdvancedReactions => 'Reacciones avanzadas';

  @override
  String get ffTitleFlowManualFreeze => 'Freeze manual';

  @override
  String get ffTitleAdvancedStats => 'Estadísticas avanzadas';

  @override
  String get ffTitleCustomThemes => 'Temas personalizados';

  @override
  String get ffTitlePremiumBadges => 'Insignias Premium';

  @override
  String get ffTitleFlowHistory => 'Historial de racha';

  @override
  String get ffTitleKindleAutoSync => 'Sincronización automática de Kindle';

  @override
  String get ffTitleCustomLists => 'Listas de lectura';

  @override
  String get ffTitleAiChat => 'Muse - Asesora de lectura';

  @override
  String get ffTitleAiSummary => 'Resúmenes con IA';

  @override
  String get ffTitleReadingSheet => 'Ficha de lectura con IA';

  @override
  String get ffDescAdvancedReactions =>
      'Reacciona a la actividad de tus amigos con emojis únicos';

  @override
  String get ffDescFlowManualFreeze =>
      'Protege manualmente tu racha cuando no puedas leer';

  @override
  String get ffDescAdvancedStats =>
      'Accede a estadísticas detalladas sobre tu lectura';

  @override
  String get ffDescCustomThemes => 'Personaliza la apariencia de tu aplicación';

  @override
  String get ffDescPremiumBadges =>
      'Desbloquea más de 65 insignias exclusivas, animadas y secretas';

  @override
  String get ffDescFlowHistory =>
      'Explora todo tu historial de lectura mes a mes';

  @override
  String get ffDescKindleAutoSync =>
      'Sincroniza automáticamente tu biblioteca de Kindle cada vez que abres la app';

  @override
  String get ffDescCustomLists =>
      'Crea tus propias listas de lectura personalizadas';

  @override
  String get ffDescAiChat =>
      'Chatea con Muse para obtener recomendaciones de libros personalizadas';

  @override
  String get ffDescAiSummary =>
      'Resume tus pasajes anotados con un toque gracias a la IA';

  @override
  String get ffDescReadingSheet =>
      'Una ficha para cada libro terminado, a partir de 3 preguntas o de tus pasajes';

  @override
  String get ffFreeBasic => 'Básicas';

  @override
  String get ffFreeLocked => 'Bloqueadas';

  @override
  String get ffFreeAiChat => '3 msj/mes';

  @override
  String get ffFreeAiSummary => '3/mes';

  @override
  String get ffFreeCustomLists => '5 máx.';

  @override
  String get ffFreeCustomThemes => 'Claro / Oscuro';

  @override
  String get ffFreeManual => 'Manual';

  @override
  String get ffFreeSimpleCounter => 'Contador simple';

  @override
  String get ffFreeLikes => 'Me gusta';

  @override
  String get ffFreeUnavailable => 'No disponible';

  @override
  String get ffPremAdvancedStats => 'Anillos, mapa de calor, gráficos';

  @override
  String get ffPremPremiumBadges => 'Animadas, secretas, géneros';

  @override
  String get ffPremUnlimited => 'Ilimitado';

  @override
  String get ffPremUnlimitedPlural => 'Ilimitadas';

  @override
  String get ffPremCustomThemes => 'Temas adicionales';

  @override
  String get ffPremAutomatic => 'Automática';

  @override
  String get ffPremFreezeHistory => 'Freeze + historial';

  @override
  String get ffPremAdvancedReactions => 'Emojis personalizados';

  @override
  String get ffPremReadingSheet => 'Ilimitada';

  @override
  String get ffTitleShelfScan => 'Escaneo de estantería';

  @override
  String get ffDescShelfScan =>
      'Fotografía tus estanterías para llenar tu biblioteca';

  @override
  String get ffFreeShelfScan => '2/mes';

  @override
  String get ffPremShelfScan => '60/mes';

  @override
  String get kindlePremiumOffer =>
      'Tu Kindle está conectado. Con Premium, se sincroniza solo cada vez que abres la app.';

  @override
  String get shelfScanLastFree =>
      'Era tu último escaneo gratuito del mes. Con Premium, puedes escanear hasta 60 estanterías al mes.';

  @override
  String priceSlashYear(String price) {
    return '$price/año';
  }

  @override
  String priceSlashMonth(String price) {
    return '$price/mes';
  }

  @override
  String get listSuggestionSummer => 'Para leer este verano';

  @override
  String get listSuggestionFavorites => 'Favoritos';

  @override
  String get listSuggestionClassics => 'Mis clásicos';

  @override
  String get listSuggestionGifts => 'Ideas de regalo';

  @override
  String get customizeList => 'Personalizar';

  @override
  String get createListAddBooks => 'Crear y añadir libros';

  @override
  String addSelectionCount(int count) {
    return 'Añadir ($count)';
  }

  @override
  String get firstSessionBannerTitle => 'Empieza tu primera sesión';

  @override
  String firstSessionBannerSubtitle(String title) {
    return 'Abre «$title»: bastan 5 minutos, puedes parar cuando quieras.';
  }

  @override
  String get firstSessionBannerCta => 'Leer ahora';

  @override
  String get shelfScanCta => 'Escanear mi estantería';

  @override
  String get shelfScanTitle => 'Escanear mi estantería';

  @override
  String get shelfScanIntroTitle => 'Crea tu biblioteca con una foto';

  @override
  String get shelfScanIntroBody =>
      'Fotografía una estantería: detectamos los libros, tú validas y se añaden a tu biblioteca como «Leídos».';

  @override
  String get shelfScanTip1 => 'Una estantería cada vez';

  @override
  String get shelfScanTip2 => 'De frente y con buena luz';

  @override
  String get shelfScanTip3 => 'Los lomos deben ser legibles';

  @override
  String get shelfScanTakePhoto => 'Hacer una foto';

  @override
  String get shelfScanFromGallery => 'Elegir de la galería';

  @override
  String get shelfScanAnalyzing => 'Leyendo los lomos…';

  @override
  String shelfScanResolving(int done, int total) {
    return 'Buscando los libros ($done/$total)';
  }

  @override
  String get shelfScanNothingFound =>
      'No se reconoció ningún libro. Acércate, evita los reflejos e inténtalo de nuevo.';

  @override
  String shelfScanFoundSummary(int found, int selected) {
    return '$found libros detectados · $selected seleccionados';
  }

  @override
  String get shelfScanReviewHint => 'Toca una portada para quitarla.';

  @override
  String get shelfScanAlreadyInLibrary => 'Ya está en tu biblioteca';

  @override
  String get shelfScanNotFound => 'No encontrado — búscalo';

  @override
  String get shelfScanUncertain => 'Lectura incierta';

  @override
  String get shelfScanWrongBook => '¿No es el libro?';

  @override
  String shelfScanAddCount(int count) {
    return 'Añadir $count libros';
  }

  @override
  String shelfScanAdding(int done, int total) {
    return 'Añadiendo ($done/$total)';
  }

  @override
  String shelfScanAddedTitle(int count) {
    return '$count libros añadidos';
  }

  @override
  String shelfScanAddedFailed(int count) {
    return 'No se pudieron añadir $count.';
  }

  @override
  String get shelfScanStartTonight => '¿Con cuál empiezas esta noche?';

  @override
  String get shelfScanDone => 'Terminar';

  @override
  String get shelfScanAnother => 'Escanear otra estantería';

  @override
  String get shelfScanLimitReached =>
      'Has alcanzado tu límite mensual de escaneos de estantería.';

  @override
  String get shelfScanSeePremium => 'Ver Premium';

  @override
  String get shelfScanError =>
      'El escaneo falló. Inténtalo de nuevo en un momento.';

  @override
  String get quickCommentGreatRead => '¡Buena lectura! 📚';

  @override
  String get quickCommentOnMyList => 'Está en mi lista 🔖';

  @override
  String get quickCommentDidYouLikeIt => '¿Te gustó?';

  @override
  String get quickCommentBravo => '¡Bravo! 👏';

  @override
  String get buddyReadTitle => 'Leer juntos';

  @override
  String get buddyReadInviteCta => 'Leer juntos';

  @override
  String get buddyReadInvited => 'Invitación enviada';

  @override
  String buddyReadInviteSent(String name) {
    return 'Invitación enviada a $name';
  }

  @override
  String get buddyReadInviteError => 'No se pudo enviar la invitación.';

  @override
  String get buddyReadActionError =>
      'Algo salió mal. Inténtalo de nuevo en un momento.';

  @override
  String buddyReadInvitedYou(String name, String title) {
    return '$name te invita a leer «$title» juntos';
  }

  @override
  String get buddyReadAccept => 'Aceptar';

  @override
  String get buddyReadDecline => 'Rechazar';

  @override
  String buddyReadWaiting(String name, String title) {
    return 'Esperando a $name para leer «$title» juntos';
  }

  @override
  String get buddyReadCancelInvite => 'Cancelar invitación';

  @override
  String get buddyReadStop => 'Dejar de leer juntos';

  @override
  String get buddyReadYou => 'Tú';

  @override
  String get buddyReadNotStarted => 'Aún no ha empezado';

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
    return '$minutes min esta semana';
  }

  @override
  String get challengeDuoTitle => 'Reto en pareja';

  @override
  String challengeDuoRules(int minutes, int days) {
    return '$minutes min al día durante $days días';
  }

  @override
  String challengeDuoCta(String name) {
    return 'Retar a $name';
  }

  @override
  String challengeDuoInviteSent(String name) {
    return 'Reto enviado a $name';
  }

  @override
  String get challengeDuoInviteError => 'No se pudo enviar el reto.';

  @override
  String get challengeDuoActionError =>
      'Ha ocurrido un error. Inténtalo de nuevo en un momento.';

  @override
  String challengeDuoInvitedYou(String name, int minutes, int days) {
    return '$name te reta: $minutes min de lectura al día durante $days días';
  }

  @override
  String get challengeDuoAccept => 'Aceptar el reto';

  @override
  String get challengeDuoDecline => 'Rechazar';

  @override
  String challengeDuoWaiting(String name) {
    return 'Esperando a $name';
  }

  @override
  String get challengeDuoCancelInvite => 'Cancelar el reto';

  @override
  String get challengeDuoStop => 'Abandonar el reto';

  @override
  String get challengeDuoYou => 'Tú';

  @override
  String challengeDuoDayOf(int current, int total) {
    return 'Día $current de $total';
  }

  @override
  String challengeDuoDaysProgress(int done, int total) {
    return '$done / $total días';
  }

  @override
  String challengeDuoTodayLeft(int minutes) {
    return '$minutes min más hoy';
  }

  @override
  String get challengeDuoTodayDone => 'Objetivo de hoy cumplido ✓';

  @override
  String get challengeDuoFinished => 'Reto terminado';

  @override
  String get challengeDuoSuccess => 'Reto superado 🎉';

  @override
  String get challengeDuoProfilePending => 'Reto enviado · esperando respuesta';

  @override
  String challengeDuoProfileActive(int done, int total) {
    return 'Reto en curso · $done / $total días';
  }

  @override
  String get importPastReadsTitle => '¿Ya has leído libros en otra app?';

  @override
  String get importPastReadsBody =>
      'Importa tu exportación de Goodreads o StoryGraph: tus libros se suman a tu biblioteca y tus estadísticas, sin aparecer en el feed de tus amigos.';

  @override
  String get importPastReadsCta => 'Importar mis lecturas';

  @override
  String get importPastReadsSettingsLabel =>
      'Importar desde Goodreads / StoryGraph';

  @override
  String get dataSection => 'Mis datos';

  @override
  String get bookSeriesTitle => 'Series';

  @override
  String get bookSeriesEmptyTitle => 'Aún no tienes series';

  @override
  String get bookSeriesEmptyBody =>
      'Agrupa los tomos de una saga para seguir tu progreso y saber cuál leer después. Abre un libro de tu biblioteca y elige «Añadir a una serie».';

  @override
  String bookSeriesProgress(int read, int total) {
    return '$read/$total leídos';
  }

  @override
  String bookSeriesVolume(String n) {
    return 'Tomo $n';
  }

  @override
  String get bookSeriesNextVolume => 'Siguiente tomo';

  @override
  String bookSeriesStartVolume(String n) {
    return 'Empezar el tomo $n';
  }

  @override
  String bookSeriesMissingVolume(String n) {
    return 'Tomo $n · no está en tu biblioteca';
  }

  @override
  String bookSeriesNextMissing(String n) {
    return 'El tomo $n no está en tu biblioteca';
  }

  @override
  String get bookSeriesSuggestTitle => '¿Añadir a una serie?';

  @override
  String bookSeriesSuggestBody(String name, String n) {
    return '«$name»: parece el tomo $n.';
  }

  @override
  String bookSeriesSuggestBodyNoName(String n) {
    return 'Parece el tomo $n de una serie.';
  }

  @override
  String get bookSeriesAddCta => 'Añadir a una serie';

  @override
  String bookSeriesInSeries(String name, String n) {
    return '$name · Tomo $n';
  }

  @override
  String get bookSeriesEdit => 'Editar la serie';

  @override
  String get bookSeriesSheetTitle => 'Guardar en una serie';

  @override
  String get bookSeriesNameLabel => 'Nombre de la serie';

  @override
  String get bookSeriesAuthorLabel => 'Autor';

  @override
  String get bookSeriesVolumeLabel => 'Número del tomo';

  @override
  String get bookSeriesTotalLabel => 'Número de tomos (opcional)';

  @override
  String get bookSeriesYourSeries => 'Tus series';

  @override
  String get bookSeriesNew => 'Nueva serie';

  @override
  String get bookSeriesSave => 'Guardar';

  @override
  String get bookSeriesRemoveBook => 'Quitar de la serie';

  @override
  String get bookSeriesDelete => 'Eliminar la serie';

  @override
  String get bookSeriesDeleteConfirm =>
      'Tus libros siguen en tu biblioteca; solo se elimina la agrupación.';

  @override
  String get bookSeriesCompleted => 'Serie terminada';

  @override
  String get bookSeriesReminderTitle => '¿Seguimos con la historia?';

  @override
  String bookSeriesReminderBody(String n, String name) {
    return '¿Listo para el tomo $n de $name?';
  }

  @override
  String get bookSeriesInvalidVolume => 'Número de tomo no válido';

  @override
  String get bookSeriesNameRequired => 'Ponle un nombre a la serie';

  @override
  String get readingCalendarTitle => 'Calendario de lectura';

  @override
  String get readingCalendarEntrySubtitle => 'Tu mes en portadas';

  @override
  String get readingCalendarToday => 'Hoy';

  @override
  String readingCalendarDaysRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días leídos',
      one: '1 día leído',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarBooksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count páginas',
      one: '1 página',
    );
    return '$_temp0';
  }

  @override
  String get readingCalendarShelfTitle => 'La estantería del mes';

  @override
  String get readingCalendarEmptyMonth => 'Ninguna lectura este mes';

  @override
  String get readingCalendarLoadError => 'No se pudo cargar el calendario';

  @override
  String get soloMode => '🧘 Modo solo';

  @override
  String get soloModeOn => 'Lees para ti: no se publica nada';

  @override
  String get soloModeOff =>
      'Tus lecturas pueden aparecer en el feed de tus amigos';

  @override
  String get soloModeInfo =>
      'Tu perfil sigue siendo privado, no apareces en la búsqueda ni en las sugerencias, y tus lecturas ya no se publican en el feed. Tu racha y tus estadísticas no cambian. Tus amigos actuales conservan el acceso a tus estadísticas.';

  @override
  String get soloModeEnabledSnack => 'Modo solo activado.';

  @override
  String get soloModeDisabledSnack =>
      'Modo solo desactivado. Tu perfil sigue siendo privado; puedes cambiarlo en los ajustes.';

  @override
  String get badgeCatReadingTime => 'Tiempo de lectura';

  @override
  String get badgeCatHabit => 'Hábito de lectura';

  @override
  String get badgeCatGoals => 'Objetivos';

  @override
  String get badgeCatSocial => 'Social';

  @override
  String get badgeCatGenres => 'Exploración y géneros';

  @override
  String get badgeCatEngagement => 'Participación';

  @override
  String get badgeCatAnimated => 'Insignias animadas';

  @override
  String get badgeCatSecret => 'Insignias secretas';

  @override
  String get badgeCatStyle => 'Estilo y personalidad';

  @override
  String get badgeCatMonthly => 'Retos mensuales';

  @override
  String get badgeCatYearly => 'Año y resumen';

  @override
  String get badgeCatAnniversary => 'Aniversario';

  @override
  String get badgeCatAnnualBooks => 'Libros del año';

  @override
  String get badgeCatOccasion => 'Ocasiones especiales';

  @override
  String get badgesHelpTitle => '¿Cómo funciona?';

  @override
  String get badgesHelpRead =>
      'Lee libros y completa sesiones para desbloquear insignias';

  @override
  String get badgesHelpLocked =>
      'Las insignias bloqueadas muestran tu progreso';

  @override
  String get badgesHelpPremium =>
      'Las insignias Premium son exclusivas para suscriptores';

  @override
  String get badgesHelpSecret =>
      'Las insignias secretas tienen condiciones ocultas';

  @override
  String badgesUnlockedCount(int count) {
    return '$count insignias desbloqueadas';
  }

  @override
  String badgesOutOfTotal(int total) {
    return ' de $total';
  }

  @override
  String get badgesPremiumTeaserTitle => 'Desbloquea insignias exclusivas';

  @override
  String get badgesPremiumTeaserSubtitle =>
      'Insignias Premium + retos secretos';

  @override
  String get seePremium => 'Ver Premium';

  @override
  String get badgesFilterUnlocked => 'Desbloqueadas';

  @override
  String get badgesEmptyUnlocked =>
      'Aún no has desbloqueado insignias.\n¡Sigue leyendo para conseguir más!';

  @override
  String get badgesEmptyAllUnlocked =>
      'Todas las insignias están desbloqueadas.\n¡Enhorabuena!';

  @override
  String get badgesEmptyNone => 'No hay insignias disponibles.';

  @override
  String get badgeSecretHint =>
      'Condición oculta... ¡Sigue leyendo para descubrirla!';

  @override
  String get badgeUnlockedLabel => 'Desbloqueada';

  @override
  String badgeUnlockedOn(String date) {
    return 'El $date';
  }

  @override
  String get badgeUpgradeToUnlock => 'Pasa a Premium para desbloquearla';

  @override
  String pagesPerSessionValue(String count) {
    return '$count páginas/sesión';
  }

  @override
  String secPerPageValue(int count) {
    return '$count s/página';
  }

  @override
  String minPerPageValue(String count) {
    return '$count min/página';
  }

  @override
  String timeAgoWeeks(int weeks) {
    return 'hace $weeks sem';
  }

  @override
  String get activityBookFinished => 'ha terminado un libro';

  @override
  String get activityPreviousBookAdded => 'ha añadido un libro ya leído';

  @override
  String get activityReadOnePage => 'ha leído 1 página';

  @override
  String activityReadPages(int count) {
    return 'ha leído $count páginas';
  }

  @override
  String get activitySessionFinished => 'ha terminado una sesión de lectura';

  @override
  String get shareDefaultBook => 'un libro';

  @override
  String shareByAuthor(String author) {
    return ' de $author';
  }

  @override
  String shareFinishedText(String title, String author, String url) {
    return '¡Acabo de terminar \"$title\"$author! 📚✨\n\n#Lectura #LexDay\n$url';
  }

  @override
  String shareReadPagesPrefix(int count) {
    return '$count páginas de ';
  }

  @override
  String shareReadText(String pages, String title, String author, String url) {
    return 'Acabo de leer $pages\"$title\"$author 📖\n\n#Lectura #LexDay\n$url';
  }

  @override
  String get friendDefaultName => 'Un amigo';

  @override
  String get previousReadTitle => 'Lectura anterior';

  @override
  String get previousReadAddedToLibrary => '· añadida a la biblioteca';

  @override
  String get sessionDetailsTitle => 'Detalles de la sesión';

  @override
  String get shareAchievement => 'Comparte este logro';

  @override
  String dateAtTime(String date, String time) {
    return '$date a las $time';
  }

  @override
  String get moreRewardsOne =>
      '+1 recompensa más desbloqueada — encuéntrala en tu perfil';

  @override
  String moreRewardsMany(int count) {
    return '+$count recompensas más desbloqueadas — encuéntralas en tu perfil';
  }

  @override
  String get thisBookFallback => 'este libro';

  @override
  String museFinishedPrompt(String title, String author) {
    return 'Acabo de terminar \"$title\"$author. ¿Qué me aconsejarías leer a continuación?';
  }

  @override
  String startedAtPageDuration(String page, String duration) {
    return 'Empezada en la página $page · $duration';
  }

  @override
  String get iFinishedTheBook => 'He terminado el libro';

  @override
  String get congratsExclaim => '¡Enhorabuena!';

  @override
  String consecutiveDaysOne(int days) {
    return '¡$days día seguido!';
  }

  @override
  String consecutiveDaysMany(int days) {
    return '¡$days días seguidos!';
  }

  @override
  String get statsKpiStreak => 'RACHA';

  @override
  String get statsKpiFinished => 'TERMINADOS';

  @override
  String get statsKpiReading => 'LECTURA';

  @override
  String get statsKpiPace => 'RITMO';

  @override
  String get statsUnitDay => 'd';

  @override
  String get statsUnitBook => 'libro';

  @override
  String get statsUnitBooks => 'libros';

  @override
  String get statsUnitPagesPerSession => 'p./sesión';

  @override
  String get statsAuthorsHeadlineOne => 'Un autor te acompaña';

  @override
  String get statsAuthorsHeadlineTwo => 'Dos autores te acompañan';

  @override
  String get statsAuthorsHeadlineThree => 'Tres autores te acompañan';

  @override
  String get statsEyebrowPagesPerMonth => 'PÁGINAS POR MES';

  @override
  String get statsEyebrowCurrentRhythm => 'RITMO — LIBRO ACTUAL';

  @override
  String get statsEyebrowGenres => 'DISTRIBUCIÓN DE GÉNEROS';

  @override
  String get statsEyebrowWhen => '¿CUÁNDO LEES?';

  @override
  String get statsHeadlineWeeklySlots =>
      'Tus citas favoritas con la lectura de la semana';

  @override
  String get statsEyebrowAuthors => 'TUS AUTORES';

  @override
  String statsBooksReadOne(int count) {
    return '$count libro leído';
  }

  @override
  String statsBooksReadMany(int count) {
    return '$count libros leídos';
  }

  @override
  String get detailsTitle => 'Detalles';

  @override
  String get goalsQtyTitle => 'Objetivo de cantidad';

  @override
  String get goalsQtySubtitle => '¿Cuántos libros quieres leer este año?';

  @override
  String get goalsRegTitle => 'Objetivos de constancia';

  @override
  String get goalsRegSubtitle =>
      'La constancia es la clave. Elige lo que te motive.';

  @override
  String get goalsQualTitle => 'Objetivos de calidad';

  @override
  String get goalsQualSubtitle => 'Dale una intención a tus lecturas.';

  @override
  String get goalsPreset6 => '6 libros al año';

  @override
  String get goalsPresetSoft => 'Suave / principiante';

  @override
  String goalsBooksPerYear(int count) {
    return '$count libros/año';
  }

  @override
  String get goalsPresetMonthly1 => '1 libro al mes';

  @override
  String get goalsPresetMonthly2 => '2 libros al mes';

  @override
  String get goalsPresetWeekly => '1 libro por semana';

  @override
  String goalsTimeMinPerDay(int minutes) {
    return '~$minutes min/día';
  }

  @override
  String get goalsTimeHourPerDay => '~1 h/día';

  @override
  String get goalsDaysPerWeekHeader => 'Días de lectura por semana';

  @override
  String goalsDaysCount(int count) {
    return '$count días';
  }

  @override
  String get goalsFlowHeader => 'Mantener una racha de';

  @override
  String get goalsMinutesHeader => 'Minutos de lectura al día';

  @override
  String goalsMinutesCount(int count) {
    return '$count min';
  }

  @override
  String goalsSummaryDaysPerWeek(int count) {
    return 'Leer $count días/semana';
  }

  @override
  String goalsSummaryFlow(int count) {
    return 'Racha de $count días';
  }

  @override
  String goalsSummaryMinutes(int count) {
    return '$count min/día';
  }

  @override
  String get goalNonfiction => 'Libros de no ficción';

  @override
  String get goalFiction => 'Novelas';

  @override
  String get goalFinishStarted => 'Terminar los libros empezados';

  @override
  String get goalDifferentGenres => 'Explorar distintos géneros';

  @override
  String get readingSessionTitle => 'Sesión de lectura';

  @override
  String get readingInProgressEllipsis => 'Lectura en curso...';

  @override
  String get startAReading => 'Empezar una lectura';

  @override
  String get myReadingSheet => 'Mi ficha de lectura';

  @override
  String aiAnalyzingAnnotations(int count) {
    return 'La IA está analizando tus $count anotaciones...';
  }

  @override
  String get sheetMainThemes => 'Temas principales';

  @override
  String get sheetThoughtProgression => 'Evolución del pensamiento';

  @override
  String get sheetPersonalSynthesis => 'Síntesis personal';

  @override
  String get deleteAnnotationQuestion => '¿Eliminar esta anotación?';

  @override
  String fasterThanAverage(int percent) {
    return '+$percent% más rápido';
  }

  @override
  String slowerThanAverage(int percent) {
    return '$percent% más lento';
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
    return '¡Acabo de leer $pages páginas de \"$title\"$author en $duration! 📚\n\n#LexDay #Lectura\n$url';
  }

  @override
  String get groupCommentFallback => 'ha dejado un comentario';

  @override
  String get flowAutoProtectPremium =>
      'Tu racha se protegerá automáticamente, o usa el freeze manual.';

  @override
  String get flowAutoProtectFree =>
      'Tu racha se protegerá automáticamente si hoy no lees.';

  @override
  String get flowLimitReachedPremium =>
      'Límite de días consecutivos alcanzado. ¡Lee hoy para proteger tu racha!';

  @override
  String get flowLimitReachedFree =>
      'Auto-freezes agotados este mes. ¡Lee hoy para proteger tu racha!';

  @override
  String flowFreezeInfoPremium(int max) {
    return 'Tu racha se protege automáticamente si no lees. Máx. $max días consecutivos sin leer.';
  }

  @override
  String flowFreezeInfoFree(int max) {
    return '2 auto-freezes/mes. Máx. $max día(s) consecutivo(s) sin leer.';
  }

  @override
  String get notifChannelMonthly => 'Resumen mensual';

  @override
  String get notifChannelMonthlyDesc =>
      'Notificación mensual para consultar tu resumen de lectura';

  @override
  String get notifChannelChallenge => 'Inicio de reto';

  @override
  String get notifChannelChallengeDesc =>
      'Notificación cuando empieza un reto del club';

  @override
  String get notifChannelStale => 'Sesión en curso';

  @override
  String get notifChannelStaleDesc =>
      'Recordatorio cuando una sesión de lectura queda abierta en segundo plano';

  @override
  String get notifChannelReading => 'Recordatorios de lectura';

  @override
  String get notifChannelReadingDesc => 'Recordatorios diarios para leer';

  @override
  String monthlyReadyTitle(String month) {
    return '¡Tu resumen de $month está listo!';
  }

  @override
  String get monthlyReadyBody =>
      'Descubre tus estadísticas de lectura del mes pasado';

  @override
  String get readingReminderTitle => '📚 ¡Es hora de leer!';

  @override
  String get readingReminderBody => 'Dedica unos minutos a avanzar en tu libro';

  @override
  String get goalLabelBooksPerYear => 'Libros al año';

  @override
  String get goalLabelDaysPerWeek => 'Días de lectura / semana';

  @override
  String get goalLabelStreakTarget => 'Racha objetivo';

  @override
  String get goalLabelMinutesPerDay => 'Minutos de lectura / día';

  @override
  String get goalLabelDifferentGenres => 'Géneros distintos';

  @override
  String goalUnitBooks(int count) {
    return '$count libros';
  }

  @override
  String goalUnitDaysPerWeek(int count) {
    return '$count días/sem';
  }

  @override
  String goalUnitNovels(int count) {
    return '$count novelas';
  }

  @override
  String goalUnitGenres(int count) {
    return '$count géneros';
  }

  @override
  String get goalUnitAll => 'Todos';

  @override
  String suggReasonFriendReads(String name) {
    return '$name está leyendo este libro';
  }

  @override
  String suggReasonFriendsReading(int count) {
    return '$count de tus amigos están leyendo este libro';
  }

  @override
  String get suggReasonPopularFriends => 'Popular entre tus amigos';

  @override
  String get suggReasonSameAuthor => 'Del mismo autor que tu último libro';

  @override
  String suggReasonLiked(String title) {
    return 'Sugerido porque te gustó \"$title\"';
  }

  @override
  String suggReasonUsersAdded(int count) {
    return '$count lectores han añadido este libro';
  }

  @override
  String suggReasonGenre(String genre) {
    return 'Porque te gusta el género $genre';
  }

  @override
  String get suggReasonAI => 'Recomendado por la IA';

  @override
  String wrpFinalSummary(int books, int hours, int sessions) {
    return 'Un año excepcional.\n$books libros. $hours horas. $sessions sesiones.';
  }

  @override
  String get wrpLabelFlow => 'racha';

  @override
  String wrpShareMyWrapped(int year) {
    return 'Compartir mi Wrapped $year';
  }

  @override
  String wrpShareText(int year, String time, int books, int flow, int rank) {
    return 'Mi Wrapped $year en LexDay:\n$time de lectura\n$books libros terminados\n¡$flow días de racha!\nTop $rank% de los lectores';
  }

  @override
  String get wrpCopied => '¡Copiado al portapapeles!';

  @override
  String wrpBravo(String name) {
    return 'Bravo, $name';
  }

  @override
  String get wrpReaderProfile => 'Tu perfil de lector';

  @override
  String wrpNightPeak(int percent, String hour) {
    return '$percent% de tus sesiones después de las 21 h\nTu hora punta: $hour';
  }

  @override
  String get wrpActiveDays => 'Días activos';

  @override
  String get wrpOutOf365 => 'de 365';

  @override
  String get wrpBestFlow => 'Mejor racha';

  @override
  String get wrpSessionRecord => 'Récord de sesión';

  @override
  String get wrpSessionsLabel => 'Sesiones';

  @override
  String wrpAvgMinutes(int minutes) {
    return '$minutes min de media';
  }

  @override
  String get wrpAmongCommunity => 'Entre la comunidad de LexDay';

  @override
  String get wrpMostDevoted => 'de los lectores más constantes';

  @override
  String get wrpMetricReadingTime => 'Tiempo de lectura';

  @override
  String get wrpMetricBooksFinished => 'Libros terminados';

  @override
  String get wrpMetricLongestFlow => 'Racha más larga';

  @override
  String get wrpMetricNightSessions => 'Sesiones nocturnas';

  @override
  String wrpHumanizedHours(int hours) {
    return 'Son $hours horas de lectura pura';
  }

  @override
  String wrpHumanizedDays(int days, int hours) {
    return 'Son $days días y $hours horas de lectura pura';
  }

  @override
  String get annivNewBadge => '¡Tienes una nueva insignia!';

  @override
  String get annivTapToDiscover => 'Toca para descubrirla';

  @override
  String get annivDiscover => 'Descubrir ✨';

  @override
  String get annivBookRead => 'libro leído';

  @override
  String get annivBooksRead => 'libros leídos';

  @override
  String get annivHoursReading => 'h de lectura';

  @override
  String get annivConsecutiveDay => 'día consecutivo';

  @override
  String get annivConsecutiveDaysMax => 'días consecutivos máx.';

  @override
  String get annivComment => 'comentario';

  @override
  String get annivComments => 'comentarios';

  @override
  String annivYearsOneShare(String icon, String url) {
    return '¡1 año en LexDay! $icon #LexDay\n$url';
  }

  @override
  String annivYearsManyShare(int years, String icon, String url) {
    return '¡$years años en LexDay! $icon #LexDay\n$url';
  }

  @override
  String wrpShareMonthly(String month) {
    return 'Compartir mi Wrapped de $month';
  }

  @override
  String wrpMonthWas(String month) {
    return '$month fue\n';
  }

  @override
  String get wrpGreatMonth => 'un gran mes';

  @override
  String get wrpQuietMonth => 'un mes tranquilo';

  @override
  String get notifYourReading => 'tu lectura';

  @override
  String get notifYourClub => 'tu club';

  @override
  String notifLiked(String name, String title) {
    return 'A $name le gustó tu lectura de $title';
  }

  @override
  String notifCommented(String name, String title) {
    return '$name comentó tu lectura de $title';
  }

  @override
  String notifReplied(String name, String title) {
    return '$name respondió a tu comentario sobre $title';
  }

  @override
  String notifFriendRequest(String name) {
    return '$name te ha enviado una solicitud de amistad';
  }

  @override
  String notifGroupJoin(String name, String group) {
    return '$name quiere unirse a $group';
  }

  @override
  String wrpPeriodSameMonth(int start, int end, String month) {
    return 'Del $start al $end de $month';
  }

  @override
  String wrpPeriodTwoMonths(
    int startDay,
    String startMonth,
    int endDay,
    String endMonth,
  ) {
    return 'Del $startDay de $startMonth al $endDay de $endMonth';
  }

  @override
  String wrpMilestoneFlow(int days) {
    return 'Racha de $days días consecutivos';
  }

  @override
  String wrpMilestoneMarathon(String duration) {
    return 'Sesión maratón de $duration';
  }

  @override
  String wrpMilestoneBestMonth(int count) {
    return 'Mes más productivo — $count libros';
  }

  @override
  String get unstableConnectionRetry =>
      'Conexión inestable, inténtalo de nuevo en un momento.';

  @override
  String loadingErrorWithMessage(String message) {
    return 'Error al cargar: $message';
  }

  @override
  String get pymkEmptyTitle => 'Aún no hay sugerencias';

  @override
  String get pymkEmptyBody =>
      'Lee algunos libros, únete a un club o añade amigos para que podamos sugerirte lectores afines.';

  @override
  String get pymkMutualFriendsOne => '1 amigo en común';

  @override
  String pymkMutualFriendsMany(int count) {
    return '$count amigos en común';
  }

  @override
  String get pymkCommonBooksOne => '1 libro en común';

  @override
  String pymkCommonBooksMany(int count) {
    return '$count libros en común';
  }

  @override
  String get pymkSameClub => 'Miembro del mismo club';

  @override
  String pymkCommonClubs(int count) {
    return '$count clubes en común';
  }

  @override
  String get pymkSameGenre => 'Mismo género favorito';

  @override
  String pymkCommonGenres(int count) {
    return '$count géneros en común';
  }

  @override
  String get splashTagline => 'UNA PÁGINA. CADA DÍA.';

  @override
  String get motivatedReader => 'Lector motivado';

  @override
  String motivatedSince(String duration) {
    return 'Lector motivado desde hace $duration';
  }

  @override
  String get durDaysOne => '1 día';

  @override
  String durDaysMany(int count) {
    return '$count días';
  }

  @override
  String get durWeeksOne => '1 semana';

  @override
  String durWeeksMany(int count) {
    return '$count semanas';
  }

  @override
  String durMonths(int count) {
    return '$count meses';
  }

  @override
  String get durYearsOne => '1 año';

  @override
  String durYearsMany(int count) {
    return '$count años';
  }

  @override
  String durAnd(String a, String b) {
    return '$a y $b';
  }

  @override
  String get flowStatusUnlimited => 'Auto-freeze ilimitado';

  @override
  String flowStatusLimitDays(int max) {
    return 'Límite de $max días consecutivos alcanzado';
  }

  @override
  String flowStatusRemaining(int count) {
    return '$count auto-freeze(s) restante(s) este mes';
  }

  @override
  String flowStatusExhausted(int days) {
    return 'Auto-freezes agotados (se renuevan en $days d)';
  }

  @override
  String get flowStatusLimitReached => 'Límite de días consecutivos alcanzado';

  @override
  String get suggTypeSameAuthor => 'Del mismo autor';

  @override
  String get suggTypeSimilarGenre => 'Género similar';

  @override
  String get suggTypeRecommended => 'Recomendado';

  @override
  String get suggTypeTrending => 'Tendencia';

  @override
  String get oneDay => '1 día';

  @override
  String sharePagesMinutes(int pages, String minutes) {
    return '$pages páginas · $minutes min';
  }

  @override
  String get communityCatFlow => 'Racha de lectura';

  @override
  String get badgeShareFollow => 'Sigue mi lectura en lexday.app';

  @override
  String get badgeUnlockedBanner => 'INSIGNIA DESBLOQUEADA';

  @override
  String badgeRemainingOne(String unit) {
    return 'Solo 1 $unit más';
  }

  @override
  String badgeRemainingMany(int count, String unit) {
    return 'Solo $count $unit más';
  }

  @override
  String badgeNearHoursMinutes(int hours, String minutes) {
    return 'Faltan ${hours}h$minutes';
  }

  @override
  String badgeNearHours(int hours) {
    return 'Faltan ${hours}h';
  }

  @override
  String badgeNearMinutes(int minutes) {
    return 'Faltan $minutes min';
  }

  @override
  String badgeShareText(String name, String url) {
    return 'Acabo de desbloquear la insignia \"$name\" 🏆 #LexDay\n$url';
  }

  @override
  String get shareOn => 'Compartir en';

  @override
  String get flowCannotFreezeFuture => 'No se puede congelar una fecha futura';

  @override
  String genericErrorOccurred(String message) {
    return 'Se ha producido un error: $message';
  }

  @override
  String get reminderChannelFirstSession => 'Recordatorio de primera lectura';

  @override
  String get reminderChannelFirstSessionDesc =>
      'Un único recordatorio para empezar tu primera sesión de lectura';

  @override
  String get reminderChannelNextVolume => 'Siguiente tomo';

  @override
  String get reminderChannelNextVolumeDesc =>
      'Recordatorio para continuar con el siguiente tomo de una serie';

  @override
  String pageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get saveError => 'Error al guardar';

  @override
  String get anniv1Name => 'Primera Vela 🌱';

  @override
  String get anniv2Name => 'Lector Fiel 📖';

  @override
  String get anniv3Name => 'Sabio de las Páginas 🦉';

  @override
  String get anniv4Name => 'Estrella Literaria ✨';

  @override
  String get anniv5Name => 'Leyenda Viviente 👑';

  @override
  String get anniv1Desc =>
      'Plantaste la semilla. Un año de lecturas compartidas, sesiones inspiradoras y descubrimientos.';

  @override
  String get anniv2Desc =>
      '¡Ya van dos años! Tu pasión por la lectura no decae. Eres uno de los pilares de la comunidad.';

  @override
  String get anniv3Desc =>
      'Tres años de sabiduría literaria. Tu trayectoria inspira a los nuevos lectores que se unen a la aventura.';

  @override
  String get anniv4Desc =>
      'Cuatro años con estrellas en los ojos. Tu constancia es admirable, brillas en la galaxia LexDay.';

  @override
  String get anniv5Desc =>
      'Cinco años. Eres una leyenda. Los libros te transformaron y tú transformaste esta comunidad.';

  @override
  String get anniversaryYearSingular => 'AÑO';

  @override
  String get anniversaryYearPlural => 'AÑOS';

  @override
  String get themeSageName => 'Salvia';

  @override
  String get themeInkName => 'Tinta';

  @override
  String get themeTerraName => 'Terra';

  @override
  String get themeLavenderName => 'Lavanda';

  @override
  String get themeForestName => 'Bosque';

  @override
  String get themeDawnName => 'Alba';

  @override
  String get themeSageDesc =>
      'Lectura acogedora, el tema por defecto de LexDay';

  @override
  String get themeInkDesc => 'Biblioteca clásica';

  @override
  String get themeTerraDesc => 'Lectura de café, otoñal';

  @override
  String get themeLavenderDesc => 'Suave, novelesco';

  @override
  String get themeForestDesc => 'Naturaleza, contemplativo';

  @override
  String get themeDawnDesc => 'Vibrante, moderno';

  @override
  String rsTitleByAuthor(String title, String author) {
    return '$title de $author';
  }

  @override
  String rsShareHeader(String book) {
    return '📖 Mi ficha de lectura de $book';
  }

  @override
  String rsAnnotationsAnalyzed(int count) {
    return '$count anotaciones analizadas por la IA';
  }

  @override
  String rsThemesLine(String themes) {
    return 'Temas: $themes';
  }

  @override
  String rsSheetHeading(String book) {
    return 'FICHA DE LECTURA — $book';
  }

  @override
  String get rsTakeaways => 'IDEAS CLAVE';

  @override
  String get rsMainThemes => 'TEMAS PRINCIPALES';

  @override
  String get rsQuotes => 'CITAS DESTACADAS';

  @override
  String get rsQuestions => 'PREGUNTAS ABIERTAS';

  @override
  String get rsProgression => 'EVOLUCIÓN DEL PENSAMIENTO';

  @override
  String get rsSynthesis => 'SÍNTESIS PERSONAL';

  @override
  String rsGeneratedBy(String url) {
    return 'Generado por LexDay — $url';
  }

  @override
  String get rsCopied => 'Ficha copiada al portapapeles';

  @override
  String get recapCardTitle => 'Guarda un recuerdo de este libro';

  @override
  String get recapCardBody =>
      'Responde a 3 preguntas, por escrito o con la voz. Muse crea tu ficha y te recuerda lo esencial más adelante.';

  @override
  String get recapFirstFree => 'Primera ficha gratis';

  @override
  String get recapStart => 'Crear mi ficha';

  @override
  String get recapView => 'Ver mi ficha';

  @override
  String get recapQuestion1 =>
      'Si le contaras este libro a un amigo, ¿qué le dirías?';

  @override
  String get recapQuestion2 => '¿Qué momento o idea te marcó más?';

  @override
  String get recapQuestion3 => '¿Qué te gustaría no olvidar?';

  @override
  String get recapAnswerHint => 'Bastan unas frases';

  @override
  String get recapDictate => 'Responder con la voz';

  @override
  String get recapStopDictation => 'Detener';

  @override
  String get recapNext => 'Siguiente';

  @override
  String get recapSkip => 'Omitir';

  @override
  String get recapBack => 'Atrás';

  @override
  String get recapGenerating => 'Muse está escribiendo tu ficha…';

  @override
  String get recapTooShort => 'Cuenta un poco más: bastan una o dos frases.';

  @override
  String get recapError =>
      'No se pudo crear la ficha. Tus respuestas están guardadas, inténtalo de nuevo.';

  @override
  String get recapVoiceError =>
      'El dictado no funcionó. Inténtalo de nuevo o escribe tu respuesta.';

  @override
  String get recapEditAnswers => 'Editar mis respuestas';

  @override
  String get recapReminderToggle => 'Recordarme lo esencial';

  @override
  String get recapReminderDetail => 'En una semana y luego en un mes';

  @override
  String get recapReminderDenied =>
      'Permite las notificaciones de LexDay en los ajustes del teléfono.';

  @override
  String recapReminderTitle(String title) {
    return '¿Te acuerdas de «$title»?';
  }

  @override
  String get reminderChannelBookRecap => 'Recordatorios de tus fichas';

  @override
  String get reminderChannelBookRecapDesc =>
      'Lo esencial de un libro terminado, una semana y un mes después';

  @override
  String get sheetQuotes => 'Citas destacadas';

  @override
  String get ffFreeReadingSheet => '1 gratis';

  @override
  String get storyRecallCardTitle => '¿Por dónde iba?';

  @override
  String get storyRecallCardBody =>
      'Muse te recuerda la historia y los personajes hasta tu página, sin spoilers.';

  @override
  String storyRecallFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repasos gratis',
      one: '1 repaso gratis',
    );
    return '$_temp0';
  }

  @override
  String get storyRecallStart => 'Refrescar mi memoria';

  @override
  String get storyRecallPageLabel => '¿Por qué página vas?';

  @override
  String get storyRecallTotalLabel => 'Número de páginas del libro';

  @override
  String get storyRecallPageInvalid => 'Revisa el número de página.';

  @override
  String get storyRecallLoading => 'Muse repasa la historia hasta tu página…';

  @override
  String get storyRecallLoadingDetail =>
      'La primera vez con un libro puede tardar hasta un minuto.';

  @override
  String get storyRecallLatest => 'Últimamente';

  @override
  String get storyRecallEarlier => 'Antes de eso';

  @override
  String get storyRecallCharacters => '¿Quién era?';

  @override
  String get storyRecallSearch => 'Busca un personaje';

  @override
  String get storyRecallNoCharacter =>
      'No tengo ese nombre en lo que has leído hasta ahora.';

  @override
  String get storyRecallUnknownTitle => 'No conozco lo suficiente este libro';

  @override
  String get storyRecallUnknownBody =>
      'Antes que inventar o estropearte lo que sigue, prefiero no decirte nada. Este repaso no cuenta.';

  @override
  String get storyRecallEarlyTitle => 'Todavía estás muy al principio';

  @override
  String get storyRecallEarlyBody =>
      'Vuelve después de unos capítulos y podré refrescarte la memoria. Este repaso no cuenta.';

  @override
  String get storyRecallError =>
      'No se pudo preparar el repaso. Inténtalo de nuevo en un momento.';

  @override
  String get storyRecallLimit =>
      'Hoy has preguntado por muchos libros nuevos. Inténtalo mañana.';

  @override
  String get storyRecallDisclaimer =>
      'Muse se basa en resúmenes encontrados en internet y puede equivocarse. Se detiene un poco antes de tu página.';

  @override
  String get storyRecallChangePage => 'Cambiar de página';

  @override
  String storyRecallUpToPage(int page) {
    return 'Hasta la página $page';
  }

  @override
  String get ffTitleStoryRecall => '¿Por dónde iba?';

  @override
  String get ffDescStoryRecall =>
      'Retoma un libro con un repaso de la historia hasta tu página, sin spoilers';

  @override
  String get ffFreeStoryRecall => '2 gratis';

  @override
  String get ffPremStoryRecall => 'Ilimitado';

  @override
  String get ambienceTitle => 'Ambiente de lectura';

  @override
  String get ambienceNone => 'Sin sonido';

  @override
  String get ambienceRain => 'Lluvia';

  @override
  String get ambienceFireplace => 'Chimenea';

  @override
  String get ambienceCafe => 'Cafetería';

  @override
  String get ambienceStream => 'Arroyo';

  @override
  String get ambienceSummerNight => 'Noche de verano';

  @override
  String get ambiencePreviewHint => 'Muestra de 20 segundos';

  @override
  String get ambienceUnlock => 'Desbloquear';

  @override
  String get ambienceSleepTitle => 'Se apaga suavemente';

  @override
  String get ambienceSleepSession => 'Fin de la sesión';

  @override
  String ambienceSleepMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get ambienceCredit =>
      'Lluvia: «rain ambience» de alex36917 (freesound.org), CC BY 4.0, sonido modificado.';

  @override
  String get ffTitleAmbience => 'Ambientes de lectura';

  @override
  String get ffDescAmbience =>
      'Lee con una chimenea, una cafetería, un arroyo o una noche de verano de fondo';

  @override
  String get ffFreeAmbience => 'Lluvia';

  @override
  String get ffPremAmbience => '5 ambientes';

  @override
  String badgeUnlockedBy(String name) {
    return 'Desbloqueada por $name';
  }

  @override
  String get badgeReactPrompt => 'Reacciona a esta insignia';

  @override
  String badgeReactedNotif(String name, String badge) {
    return '$name reaccionó a tu insignia «$badge»';
  }

  @override
  String get badgeDescriptionError => 'No se pudo cargar la descripción.';

  @override
  String get onboardingSearchByTitleOrAuthor => 'O busca por título o autor';

  @override
  String get onboardingNoResultHint =>
      'Revisa la ortografía, o prueba con el título del libro.';

  @override
  String get bookNotFoundAddManually => '¿No lo encuentras? Añádelo a mano';

  @override
  String get googleSignInInterrupted =>
      'El inicio de sesión con Google no se completó. Inténtalo de nuevo o crea tu cuenta con tu email.';

  @override
  String get googleSignInFailed =>
      'No se pudo iniciar sesión con Google. Inténtalo de nuevo o usa tu email.';

  @override
  String get googleSignInNetworkError =>
      'Sin conexión a internet. Revisa tu red e inténtalo de nuevo.';

  @override
  String get orSignUpWithEmail => 'o con tu email';

  @override
  String get clubDiscussions => 'Conversaciones';

  @override
  String get clubDiscussBook => 'Conversar';

  @override
  String get clubNewDiscussion => 'Hablar de un libro';

  @override
  String get clubDiscussionsEmpty =>
      'Inicia la primera conversación: elige un libro y di qué te parece.';

  @override
  String get clubChooseCurrentBook => 'Elegir un libro';

  @override
  String get clubChangeCurrentBook => 'Cambiar';

  @override
  String get clubRemoveCurrentBook => 'Quitar';

  @override
  String clubMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes',
      one: '1 mensaje',
      zero: 'Ningún mensaje',
    );
    return '$_temp0';
  }

  @override
  String get clubMessageHint => 'Tu opinión, una pregunta…';

  @override
  String get clubNoMessagesTitle => 'Nadie ha hablado aún de este libro';

  @override
  String get clubNoMessagesHint =>
      'Basta una pregunta o una primera impresión para empezar.';

  @override
  String get clubSpoilerMark => 'Contiene un spoiler';

  @override
  String clubSpoilerUpTo(int page) {
    return 'Spoiler hasta la página $page';
  }

  @override
  String clubSpoilerHidden(int page) {
    return 'Spoiler: habla de la página $page. Toca para leer igualmente.';
  }

  @override
  String get clubSpoilerMaskedShort => 'Mensaje oculto (spoiler)';

  @override
  String get clubSpoilerPageTitle => '¿Hasta qué página?';

  @override
  String get clubSpoilerPageHelp =>
      'Tu mensaje se ocultará a quienes aún no hayan llegado a esa página.';

  @override
  String get clubPageLabel => 'Página';

  @override
  String get clubMessageNotPublished => 'No publicado';

  @override
  String get clubMessageError =>
      'No se pudo enviar el mensaje. Inténtalo de nuevo.';

  @override
  String get clubMessageDelete => 'Eliminar mensaje';

  @override
  String get clubMessageReport => 'Denunciar mensaje';

  @override
  String get clubJoinToTalk =>
      'Únete al club para participar en la conversación.';

  @override
  String get clubPublicNotice =>
      'Club público: cualquier lector puede leer esta conversación.';

  @override
  String get clubLoadOlder => 'Ver mensajes anteriores';

  @override
  String get clubDiscussionLoadError => 'No se pudo cargar la conversación.';

  @override
  String get clubRetry => 'Reintentar';

  @override
  String clubInvitedYou(String club, String name) {
    return '$name te invita a unirte a «$club»';
  }

  @override
  String get clubInvitationDecline => 'Rechazar';

  @override
  String clubTalkedAbout(String club, String name, String title) {
    return '$name habla de «$title» en $club';
  }

  @override
  String clubRepliedToYou(String name, String title) {
    return '$name te respondió sobre «$title»';
  }
}
