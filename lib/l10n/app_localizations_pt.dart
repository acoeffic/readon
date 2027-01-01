// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get navFeed => 'Feed';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navMuse => 'Muse';

  @override
  String get navClub => 'Clube';

  @override
  String get navProfile => 'Meu espaço';

  @override
  String get tutorialDashboardTitle => 'Seu resumo do dia';

  @override
  String get tutorialDashboardDescription =>
      'Sua sequência, os minutos de hoje e as páginas da semana — uma olhada rápida para acompanhar seu progresso.';

  @override
  String get tutorialFeedTitle => 'Seu feed';

  @override
  String get tutorialFeedDescription =>
      'Veja aqui a atividade dos seus amigos, as tendências e suas leituras em andamento.';

  @override
  String get tutorialMuseTitle => 'Muse, seu coach de IA';

  @override
  String get tutorialMuseDescription =>
      'Converse com a Muse para receber recomendações, resumos ou falar sobre suas leituras.';

  @override
  String get tutorialFabTitle => 'Comece uma leitura';

  @override
  String get tutorialFabDescription =>
      'Toque aqui para iniciar uma sessão em um livro — a gente cuida de cronometrar para você.';

  @override
  String get tutorialProfileTitle => 'Seu espaço';

  @override
  String get tutorialProfileDescription =>
      'Suas estatísticas, badges, metas e configurações ficam aqui.';

  @override
  String get tutorialNext => 'Próximo';

  @override
  String get tutorialDone => 'Concluir';

  @override
  String get tutorialSkip => 'Pular';

  @override
  String get kindleSyncedAutomatically => 'Kindle sincronizado automaticamente';

  @override
  String get kindleSessionExpired =>
      'Sua conexão com o Kindle expirou. Entre novamente para continuar a sincronização.';

  @override
  String get kindleReconnect => 'Reconectar';

  @override
  String get kindleStopSyncing => 'Parar de sincronizar';

  @override
  String get kindleSyncDisabled =>
      'Sincronização do Kindle desativada. Você pode reativá-la nas configurações.';

  @override
  String get sessionSourceKindle => 'Lido no Kindle · duração estimada';

  @override
  String kindleSessionsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leituras do Kindle adicionadas',
      one: 'Sua leitura do Kindle foi adicionada',
    );
    return '$_temp0';
  }

  @override
  String get enterEmailToReset => 'Digite seu e-mail para redefinir a senha';

  @override
  String get emailSentCheckInbox =>
      'E-mail enviado, confira sua caixa de entrada.';

  @override
  String get errorSendingEmail => 'Erro ao enviar o e-mail';

  @override
  String tooManyAttemptsRetryIn(int seconds) {
    return 'Muitas tentativas. Tente novamente em $seconds s';
  }

  @override
  String get emailAndPasswordRequired => 'E-mail e senha obrigatórios';

  @override
  String get loginFailed => 'Não foi possível entrar';

  @override
  String get unknownError => 'Erro desconhecido';

  @override
  String get errorSignInApple => 'Erro ao entrar com a Apple';

  @override
  String get errorSignInGoogle => 'Erro ao entrar com o Google';

  @override
  String get welcomeBack => 'Bem-vindo de volta,';

  @override
  String get reader => 'leitor.';

  @override
  String get email => 'E-MAIL';

  @override
  String get emailLower => 'E-mail';

  @override
  String get password => 'SENHA';

  @override
  String get forgotPassword => 'Esqueceu a senha?';

  @override
  String get continueReading => 'Continuar lendo';

  @override
  String get or => 'ou';

  @override
  String get newToLexDay => 'Novo no LexDay? ';

  @override
  String get createAnAccount => 'Criar uma conta';

  @override
  String get continueWithoutAccount => 'Continuar sem conta';

  @override
  String get guestModeBannerTitle => 'Modo convidado';

  @override
  String get guestModeBannerSubtitle =>
      'Crie uma conta para aproveitar todos os recursos.';

  @override
  String get guestRequireAccountTitle => 'Crie uma conta gratuita';

  @override
  String get sessionExpiredReconnect =>
      'Sua sessão expirou. Entre novamente para continuar.';

  @override
  String get guestRequireAccountSubtitle =>
      'Esta ação exige uma conta LexDay. Crie a sua em poucos segundos para continuar.';

  @override
  String get guestSignUpCta => 'Criar uma conta';

  @override
  String get guestSignInCta => 'Já tenho uma conta';

  @override
  String get guestCancelCta => 'Mais tarde';

  @override
  String get emailAlreadyUsed => 'E-mail já utilizado';

  @override
  String get emailAlreadyUsedMessage =>
      'Este endereço de e-mail já está associado a uma conta existente. Deseja redefinir sua senha?';

  @override
  String get back => 'Voltar';

  @override
  String get reset => 'Redefinir';

  @override
  String get resetEmailSent =>
      'E-mail de redefinição enviado. Confira sua caixa de entrada.';

  @override
  String get passwordMin8Chars => 'A senha deve ter pelo menos 8 caracteres';

  @override
  String get passwordRequirements =>
      'A senha deve conter letra maiúscula, minúscula e número';

  @override
  String get resetNewPasswordTitle => 'Nova senha';

  @override
  String get resetNewPasswordHeading => 'Escolha uma nova senha';

  @override
  String get resetNewPasswordSubtitle => 'Digite sua nova senha abaixo.';

  @override
  String get newPasswordLabel => 'Nova senha';

  @override
  String get confirmPasswordLabel => 'Confirme a senha';

  @override
  String get passwordsDoNotMatch => 'As senhas não coincidem';

  @override
  String get updatePasswordButton => 'Atualizar senha';

  @override
  String get passwordUpdatedSuccess => 'Senha atualizada.';

  @override
  String get mustAcceptTerms => 'Você precisa aceitar os termos de uso';

  @override
  String get accountCreatedCheckEmail => 'Conta criada, confira seus e-mails.';

  @override
  String get createAccountTitle => 'Criar uma conta';

  @override
  String get joinLexDay => 'Junte-se ao LexDay';

  @override
  String get enterInfoToStart => 'Informe seus dados para começar a ler';

  @override
  String get name => 'Nome';

  @override
  String get yourName => 'Seu nome';

  @override
  String get yourEmail => 'seu.email@mail.com';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get createAccount => 'Criar uma conta';

  @override
  String get alreadyHaveAccount => 'Já tem uma conta? Entrar';

  @override
  String get legalNotices => 'Avisos legais';

  @override
  String get emailSent => 'E-mail enviado';

  @override
  String get checkYourEmail => 'Confira sua caixa de entrada';

  @override
  String get confirmEmailSent =>
      'Enviamos um link para confirmar seu endereço de e-mail.';

  @override
  String confirmEmailSentTo(String email) {
    return 'Enviamos um link para $email. Clique nele para ativar sua conta.';
  }

  @override
  String get iConfirmedMyEmail => 'Já confirmei meu e-mail';

  @override
  String get resendConfirmationEmail => 'Reenviar e-mail de confirmação';

  @override
  String resendConfirmationCooldown(int seconds) {
    return 'Tente novamente em $seconds s';
  }

  @override
  String get resendConfirmationSent =>
      'E-mail de confirmação reenviado. Confira sua caixa de entrada.';

  @override
  String resendConfirmationError(String message) {
    return 'Não foi possível reenviar o e-mail: $message';
  }

  @override
  String get emailNotConfirmedTitle => 'E-mail não confirmado';

  @override
  String get emailNotConfirmedMessage =>
      'Sua conta ainda não está ativada. Clique no link recebido por e-mail ou peça um novo.';

  @override
  String get suggestionsForYou => 'Sugestões para você';

  @override
  String bookAddedToLibrary(String title) {
    return '$title adicionado à sua biblioteca';
  }

  @override
  String get errorAddingBook => 'Erro ao adicionar o livro';

  @override
  String get recentSessions => 'Sessões recentes';

  @override
  String get recentBadges => 'Badges recentes';

  @override
  String get friendsActivity => 'Atividade dos seus amigos';

  @override
  String get refresh => 'Atualizar';

  @override
  String get friendsNotReadToday => 'Seus amigos ainda não leram hoje';

  @override
  String get noActivityYet => 'Ainda sem atividade';

  @override
  String get addFriendsToSeeActivity =>
      'Adicione amigos para ver o que eles estão lendo!';

  @override
  String get shareInviteText =>
      '📖 Junte-se a mim no LexDay!\n\nO que você está lendo? 👀\nhttps://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String errorGeneric(String message) {
    return 'Erro: $message';
  }

  @override
  String get myLibrary => 'Minha biblioteca';

  @override
  String get refreshTooltip => 'Atualizar';

  @override
  String get searchBook => 'Buscar um livro...';

  @override
  String get statusLabel => 'Status';

  @override
  String get genreLabel => 'Gênero';

  @override
  String get noBooksInLibrary => 'Nenhum livro na sua biblioteca';

  @override
  String get scanOrSyncBooks =>
      'Escaneie uma capa ou sincronize seus livros do Kindle';

  @override
  String authorFoundForBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'livros',
      one: 'livro',
    );
    return 'Autor encontrado para $count $_temp0';
  }

  @override
  String get noAuthorFound => 'Nenhum autor encontrado';

  @override
  String get errorSearchingAuthors => 'Erro ao buscar autores';

  @override
  String get searchingInProgress => 'Buscando...';

  @override
  String get searchMissingAuthors => 'Buscar autores ausentes';

  @override
  String get settings => 'Configurações';

  @override
  String get profileSection => 'Perfil';

  @override
  String get editName => '✏️ Editar nome';

  @override
  String get uploadingPhoto => '📸 Enviando...';

  @override
  String get changeProfilePicture => '📸 Alterar foto de perfil';

  @override
  String get subscriptionSection => 'Assinatura';

  @override
  String get upgradeToPremium => 'Assinar o Premium';

  @override
  String get freeTrial => 'Teste gratuito';

  @override
  String freeTrialUntil(String date) {
    return 'Teste gratuito (até $date)';
  }

  @override
  String get premiumActive => 'Premium ativo';

  @override
  String premiumActiveUntil(String date) {
    return 'Premium ativo (até $date)';
  }

  @override
  String get manageSubscriptionTitle => 'Gerenciar minha assinatura';

  @override
  String manageSubscriptionButton(String store) {
    return 'Gerenciar na $store';
  }

  @override
  String manageSubscriptionHint(String store) {
    return 'Para alterar ou cancelar sua assinatura, abra o gerenciamento de assinaturas da $store. O cancelamento vale a partir do fim do período atual.';
  }

  @override
  String get subPlanLabel => 'Plano';

  @override
  String get subPriceLabel => 'Preço';

  @override
  String get subStartDateLabel => 'Assinante desde';

  @override
  String get subNextRenewalLabel => 'Próxima renovação';

  @override
  String get subEndsOnLabel => 'Termina em';

  @override
  String get subAutoRenewLabel => 'Renovação automática';

  @override
  String get enabled => 'Ativada';

  @override
  String get disabled => 'Desativada';

  @override
  String get noActiveSubscription => 'Nenhuma assinatura ativa';

  @override
  String get noActiveSubscriptionHint =>
      'Você está usando a versão gratuita do LexDay. Assine o Premium para liberar todos os recursos.';

  @override
  String get purchasesRestored => 'Compras restauradas com sucesso';

  @override
  String get noPurchasesToRestore => 'Nenhuma compra para restaurar';

  @override
  String get privacySection => 'Privacidade';

  @override
  String get privateProfile => '🔒 Perfil privado';

  @override
  String get statsHidden => 'Suas estatísticas estão ocultas';

  @override
  String get statsPublic => 'Suas estatísticas são públicas';

  @override
  String get privateProfileInfoOn =>
      'Os outros usuários verão apenas seu nome e sua foto de perfil.';

  @override
  String get privateProfileInfoOff =>
      'Os outros usuários poderão ver seus badges, livros, flow e estatísticas.';

  @override
  String get hideReadingHours => '⏱️ Ocultar horas de leitura';

  @override
  String get readingHoursHidden => 'Suas horas de leitura estão ocultas';

  @override
  String get readingHoursVisible => 'Suas horas de leitura estão visíveis';

  @override
  String get readingHoursInfo =>
      'Os outros usuários não verão seu tempo total de leitura.';

  @override
  String get profilePrivateEnabled =>
      'Perfil privado ativado. Só seus amigos verão suas estatísticas.';

  @override
  String get profilePublicEnabled =>
      'Perfil público ativado. Todos podem ver suas estatísticas.';

  @override
  String get readingHoursHiddenSnack => 'Horas de leitura ocultas.';

  @override
  String get readingHoursVisibleSnack => 'Horas de leitura visíveis.';

  @override
  String get readingSection => 'Leitura';

  @override
  String get editReadingGoal => '🎯 Editar meta de leitura';

  @override
  String get flowNotifications => '🔔 Notificações de flow';

  @override
  String get kindleSection => 'Kindle';

  @override
  String get resyncKindle => '📚 Ressincronizar Kindle';

  @override
  String get connectKindle => '📚 Conectar Kindle';

  @override
  String lastSync(String date) {
    return '✅ Última sincronização: $date';
  }

  @override
  String get autoSync => 'Sincronização automática';

  @override
  String get kindleAutoSyncDescription =>
      'Sincroniza seus livros do Kindle a cada abertura';

  @override
  String get kindleSyncedSuccess => 'Kindle sincronizado com sucesso!';

  @override
  String get kindleDisconnect => 'Desconectar meu Kindle';

  @override
  String get kindleDisconnectConfirmTitle => 'Desconectar a conta do Kindle?';

  @override
  String get kindleDisconnectConfirmMessage =>
      'Os livros já importados continuarão na sua biblioteca LexDay. Os cookies de login, o cache local e suas estatísticas do Kindle serão apagados.';

  @override
  String get kindleDisconnectedSuccess => 'Conta do Kindle desconectada';

  @override
  String get notionSection => 'Notion';

  @override
  String connectedTo(String name) {
    return 'Conectado a $name';
  }

  @override
  String get notionSheetsDescription =>
      'Suas fichas de leitura podem ser enviadas ao Notion';

  @override
  String get reconnect => 'Reconectar';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get connectNotion => '📝 Conectar Notion';

  @override
  String get notionSyncDescription =>
      'Sincronize suas fichas de leitura de IA com um banco de dados do Notion';

  @override
  String get disconnectNotionTitle => 'Desconectar o Notion?';

  @override
  String get disconnectNotionMessage =>
      'As fichas já sincronizadas permanecerão no Notion.';

  @override
  String get notionDisconnected => 'Notion desconectado';

  @override
  String get appearanceSection => 'Aparência';

  @override
  String get lightTheme => '🌞 Tema claro';

  @override
  String get lightThemeActive => '🌞 Tema claro (ativo)';

  @override
  String get darkTheme => '🌙 Tema escuro';

  @override
  String get darkThemeActive => '🌙 Tema escuro (ativo)';

  @override
  String get systemTheme => '📱 Automático';

  @override
  String get systemThemeActive => '📱 Automático (ativo)';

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
  String get accountSection => 'Conta';

  @override
  String get manageConnections => '🖥️ Gerenciar conexões e dispositivos';

  @override
  String get legalSection => 'Legal';

  @override
  String get termsOfService => '📜 Termos de uso';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get legalNoticesItem => '⚖️ Avisos legais';

  @override
  String get logoutTitle => 'Sair?';

  @override
  String get logoutMessage => 'Você será desconectado. Continuar?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get logout => '❌ Sair';

  @override
  String get dangerZone => 'Zona de perigo';

  @override
  String get deleteAccountWarning => 'A exclusão da conta é irreversível.';

  @override
  String get deleteMyAccount => 'Excluir minha conta';

  @override
  String get deleteAccountTitle => 'Excluir sua conta?';

  @override
  String get deleteAccountMessage =>
      'Esta ação é irreversível. Todos os seus dados (livros, sessões de leitura, badges, amigos, grupos) serão excluídos permanentemente.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get confirmDeletion => 'Confirmar exclusão';

  @override
  String get typeDeleteToConfirm => 'Para confirmar, digite EXCLUIR abaixo:';

  @override
  String get deleteKeyword => 'EXCLUIR';

  @override
  String get deleteForever => 'Excluir definitivamente';

  @override
  String errorDeletingAccount(String error) {
    return 'Erro ao excluir: $error';
  }

  @override
  String get editNameTitle => 'Editar nome';

  @override
  String get displayName => 'Nome de exibição';

  @override
  String get save => 'Salvar';

  @override
  String get nameMinLength => 'O nome deve ter pelo menos 2 caracteres';

  @override
  String get nameMaxLength => 'O nome não pode ter mais de 50 caracteres';

  @override
  String get nameUpdated => 'Nome atualizado!';

  @override
  String get takePhoto => 'Tirar uma foto';

  @override
  String get chooseFromGallery => 'Escolher da galeria';

  @override
  String get imageTooLarge => 'Imagem grande demais. Tamanho máximo: 5 MB';

  @override
  String get unsupportedFormat => 'Formato não suportado. Use JPG, PNG ou WebP';

  @override
  String get notConnected => 'Não conectado';

  @override
  String get profilePictureUpdated => '✅ Foto de perfil atualizada!';

  @override
  String timeAgoMinutes(int minutes) {
    return 'há $minutes min';
  }

  @override
  String timeAgoHours(int hours) {
    return 'há $hours h';
  }

  @override
  String timeAgoDays(int days) {
    return 'há $days d';
  }

  @override
  String get libraryEmpty => 'Sua biblioteca está vazia';

  @override
  String get sessionAbandoned => 'Sessão abandonada';

  @override
  String get muse => '💡 Muse';

  @override
  String get newBook => 'Novo livro';

  @override
  String get myLibraryFab => 'Minha biblioteca';

  @override
  String get searchEllipsis => 'Buscar...';

  @override
  String get noBookFound => 'Nenhum livro encontrado';

  @override
  String get abandonSessionTitle => 'Abandonar a sessão';

  @override
  String get abandonSessionMessage =>
      'Deseja mesmo abandonar esta sessão de leitura?';

  @override
  String get no => 'Não';

  @override
  String get yes => 'Sim';

  @override
  String get leaveSessionTitle => 'Sair da sessão';

  @override
  String get leaveSessionMessage =>
      'A sessão continua ativa. Você poderá terminá-la depois.';

  @override
  String get stay => 'Ficar';

  @override
  String get leave => 'Sair';

  @override
  String get sessionInProgress => 'SESSÃO EM ANDAMENTO';

  @override
  String get cancelSessionTitle => 'Cancelar a sessão';

  @override
  String get cancelSessionMessage =>
      'Tem certeza de que deseja cancelar esta sessão de leitura?';

  @override
  String errorCapture(String error) {
    return 'Erro durante a captura: $error';
  }

  @override
  String get errorGoogleBooks => 'Erro na busca do Google Livros';

  @override
  String get termsOfServiceTitle => 'Termos de uso';

  @override
  String get privacyPolicyTitle => 'Política de privacidade';

  @override
  String get legalNoticesTitle => 'Avisos legais';

  @override
  String get iAcceptTerms => 'Aceito os termos';

  @override
  String get sessionDuration => 'DURAÇÃO DA SESSÃO';

  @override
  String get startPage => 'Página inicial';

  @override
  String get streakLabel => 'Sequência';

  @override
  String streakDays(int days) {
    return '$days dias';
  }

  @override
  String get endSessionSlide => 'Encerrar a sessão';

  @override
  String get abandonButton => 'Abandonar';

  @override
  String quickStartBanner(String title, int page) {
    return 'A ler $title, p. $page';
  }

  @override
  String get quickStartChange => 'Mudar';

  @override
  String get newAnnotation => 'Nova anotação';

  @override
  String get annotationText => 'Texto';

  @override
  String get annotationPhoto => 'Foto';

  @override
  String get annotationVoice => 'Voz';

  @override
  String get retakePhoto => 'Tirar outra foto';

  @override
  String get extractingText => 'Extraindo o texto...';

  @override
  String get micPermissionRequired => 'Permissão do microfone necessária';

  @override
  String get tapToRecord => 'Toque para gravar';

  @override
  String get recordingInProgress => 'Gravação em andamento...';

  @override
  String get retakeRecording => 'Refazer';

  @override
  String get transcriptionInProgress => 'Transcrição em andamento...';

  @override
  String get hintExtractedText => 'Texto extraído (editável)...';

  @override
  String get hintTranscription => 'Transcrição (editável)...';

  @override
  String get hintAnnotation => 'Anote um pensamento, uma citação...';

  @override
  String get voiceAnnotationSaved => 'Anotação de voz salva!';

  @override
  String get annotationSaved => 'Anotação salva!';

  @override
  String get transcribing => 'Transcrevendo...';

  @override
  String get pageHint => 'Página';

  @override
  String errorSelection(String error) {
    return 'Erro durante a seleção: $error';
  }

  @override
  String get pageNotDetected =>
      'Número da página não detectado. Digite-o manualmente.';

  @override
  String get pageNotDetectedManual =>
      'Número da página não detectado. Você pode digitá-lo manualmente abaixo.';

  @override
  String endPageBeforeStartDetailed(int endPage, int startPage) {
    return 'A página final ($endPage) não pode ser anterior à página inicial ($startPage).';
  }

  @override
  String ocrError(String error) {
    return 'Erro de OCR: $error';
  }

  @override
  String get invalidPageNumber => 'Digite um número de página válido.';

  @override
  String get captureOrEnterPage =>
      'Tire uma foto ou digite um número de página.';

  @override
  String get endPageBeforeStart =>
      'A página final não pode ser anterior à página inicial.';

  @override
  String get finishBookTitle => 'Terminar o livro';

  @override
  String get finishBookConfirm => 'Parabéns! Você terminou este livro?';

  @override
  String get yesFinished => 'Sim, terminei!';

  @override
  String get endReading => 'Encerrar a leitura';

  @override
  String get currentSession => 'Sessão em andamento';

  @override
  String startedAtPage(int page) {
    return 'Iniciada na página $page';
  }

  @override
  String durationValue(String duration) {
    return 'Duração: $duration';
  }

  @override
  String get instructions => 'Instruções';

  @override
  String get instructionEndPhoto => '1. Fotografe a última página lida';

  @override
  String get instructionEndVisible =>
      '2. Certifique-se de que o número está visível';

  @override
  String get instructionEndValidate => '3. Confirme para salvar seu progresso';

  @override
  String get instructionStartPhoto =>
      '1. Fotografe a página em que você está começando';

  @override
  String get instructionStartVisible =>
      '2. Certifique-se de que o número da página está visível';

  @override
  String get instructionStartOcr =>
      '3. O OCR detectará o número automaticamente';

  @override
  String get takePhotoBtn => 'Tirar foto';

  @override
  String get galleryBtn => 'Galeria';

  @override
  String get analyzing => 'Analisando...';

  @override
  String get photoCaptured => 'Foto capturada:';

  @override
  String get pageCorrected => 'Página corrigida:';

  @override
  String get pageDetected => 'Página detectada:';

  @override
  String pagesReadCount(int count) {
    return 'Páginas lidas: $count';
  }

  @override
  String get correctNumber => 'Corrigir o número';

  @override
  String get pageNumberLabel => 'Número da página';

  @override
  String startPagePrefix(int page) {
    return 'Página inicial: $page';
  }

  @override
  String get validate => 'Confirmar';

  @override
  String get orEnterManually => 'Ou digite o número diretamente:';

  @override
  String get startReadingTitle => 'Iniciar uma leitura';

  @override
  String get sessionAlreadyActive => 'Já há uma sessão em andamento';

  @override
  String get resumeSession => 'Retomar a sessão';

  @override
  String get startReadingSession => 'Iniciar a sessão de leitura';

  @override
  String get congratulations => 'Parabéns!';

  @override
  String get bookFinishedExcl => 'Livro terminado!';

  @override
  String get continueExcl => 'Continue assim!';

  @override
  String get flowBadgeTitle => 'Badge de Flow!';

  @override
  String consecutiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'dias seguidos',
      one: 'dia seguido',
    );
    return '$days $_temp0!';
  }

  @override
  String museBookFinished(String title) {
    return 'Parabéns por $title! Quer que a Muse sugira sua próxima leitura?';
  }

  @override
  String get later => 'Mais tarde';

  @override
  String get chatWithMuse => 'Conversar com a Muse';

  @override
  String get defaultUser => 'Usuário';

  @override
  String get mySessions => 'Minhas sessões';

  @override
  String get myStatistics => 'Estatísticas';

  @override
  String get myLists => 'Minhas listas';

  @override
  String get statistics => 'Estatísticas';

  @override
  String get readingStatistics => 'Estatísticas de leitura';

  @override
  String get featureComingSoon => 'Funcionalidade em breve';

  @override
  String get cannotAddBook => 'Não foi possível adicionar este livro';

  @override
  String get titleAuthorPagesRequired => 'Título, autor e páginas obrigatórios';

  @override
  String get bookAdded => 'Livro adicionado';

  @override
  String get errorAdding => 'Erro ao adicionar';

  @override
  String get addBookTitle => 'Adicionar um livro';

  @override
  String get googleBooksSearchTitle => 'Busca no Google Livros';

  @override
  String get titleAuthorIsbn => 'Título, autor ou ISBN';

  @override
  String get noTitleDefault => 'Sem título';

  @override
  String get addButton => 'Adicionar';

  @override
  String get manualAdd => 'Adição manual';

  @override
  String get titleHint => 'Título';

  @override
  String get authorHint => 'Autor';

  @override
  String get totalPages => 'Total de páginas';

  @override
  String get activeSessionDialogTitle => 'Sessão em andamento';

  @override
  String get activeSessionDialogMessage =>
      'Já há uma sessão de leitura em andamento para este livro.';

  @override
  String pageAtNumber(int page) {
    return 'Página $page';
  }

  @override
  String get whatDoYouWant => 'O que você quer fazer?';

  @override
  String get resume => 'Retomar';

  @override
  String get sessionCompleted => 'SESSÃO CONCLUÍDA';

  @override
  String get sessionCompletedTitle => 'Sessão concluída!';

  @override
  String get myReadingDefault => 'Minha leitura';

  @override
  String get durationStatLabel => 'duração';

  @override
  String get pagesReadStatLabel => 'páginas lidas';

  @override
  String get streakStatLabel => 'sequência';

  @override
  String streakDaysShort(int days) {
    return '$days d';
  }

  @override
  String get readingPace => 'Ritmo de leitura';

  @override
  String get avgTimePerPage => 'Tempo médio por página';

  @override
  String get estimatedBookEnd => 'Fim estimado do livro';

  @override
  String get vsYourAverage => 'vs. sua média';

  @override
  String fasterPercent(int percent) {
    return '+$percent% mais rápido';
  }

  @override
  String slowerPercent(int percent) {
    return '$percent% mais lento';
  }

  @override
  String get withinAverage => 'Dentro da sua média';

  @override
  String get sessionInsights => 'Insights da sessão';

  @override
  String get viewFullReport => '✨ Ver o balanço completo';

  @override
  String get paceAndTrends => 'Ritmo, tendências, estimativa de término e mais';

  @override
  String get tryPremium => 'Experimentar';

  @override
  String get shareSession => 'Compartilhar a sessão';

  @override
  String get hideSession => 'Ocultar esta sessão';

  @override
  String get sessionHiddenFromRankings => 'Sessão ocultada dos rankings';

  @override
  String get errorHidingSession => 'Erro ao ocultar';

  @override
  String get skip => 'Pular';

  @override
  String nPages(int count) {
    return '$count páginas';
  }

  @override
  String get bookCompletedHeader => 'LIVRO TERMINADO';

  @override
  String get bookCompletedTitle => 'Livro terminado!';

  @override
  String get congratsFinished => 'Parabéns, você terminou';

  @override
  String get completed => 'Concluído';

  @override
  String get ofReading => 'de leitura';

  @override
  String get sessions => 'sessões';

  @override
  String readingDaysCount(int count) {
    return '$count dias de leitura';
  }

  @override
  String get bookReport => 'Balanço do livro';

  @override
  String get avgPace => 'Ritmo médio';

  @override
  String get preferredSlot => 'Horário preferido';

  @override
  String get bestSession => 'Melhor sessão';

  @override
  String get readingRegularity => 'Regularidade de leitura';

  @override
  String get morningSlot => 'Manhã (6h–12h)';

  @override
  String get afternoonSlot => 'Tarde (12h–18h)';

  @override
  String get eveningSlot => 'Noite (18h–22h)';

  @override
  String get nightSlot => 'Madrugada (22h–6h)';

  @override
  String get unknownSlot => 'Desconhecido';

  @override
  String pagesInDuration(int pages, String duration) {
    return '$pages páginas em $duration';
  }

  @override
  String daysPerWeek(String count) {
    return '$count d/sem';
  }

  @override
  String get unlockedBadges => 'Badges desbloqueados';

  @override
  String get share => 'Compartilhar';

  @override
  String get backToHome => 'Voltar ao início';

  @override
  String get paceAndSlots => 'Ritmo, horários, regularidade e mais';

  @override
  String get clubSubtitle => 'comunidade';

  @override
  String get readingClubs => 'Clubes de leitura';

  @override
  String get readingClub => 'Clube de leitura';

  @override
  String get myClubs => 'Meus clubes';

  @override
  String get myGroups => 'Meus grupos';

  @override
  String get discover => 'Descobrir';

  @override
  String get discoverReadersTitle => 'Descobrir leitores';

  @override
  String get discoverReadersSubtitle => 'Encontre perfis parecidos com o seu';

  @override
  String get createClub => 'Criar um clube';

  @override
  String get noGroups => 'Nenhum grupo';

  @override
  String get createOrJoinGroup => 'Crie ou entre em um grupo de leitura';

  @override
  String get noPublicGroups => 'Nenhum grupo público';

  @override
  String get beFirstToCreate => 'Seja o primeiro a criar um grupo público!';

  @override
  String get privateTag => 'Privado';

  @override
  String get adminTag => 'Admin';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'membros',
      one: 'membro',
    );
    return '$count $_temp0';
  }

  @override
  String byCreator(String name) {
    return 'por $name';
  }

  @override
  String get limitReached => 'Limite atingido';

  @override
  String groupLimitMessage(int max) {
    return 'Você atingiu o limite de $max clubes de leitura. Assine o Premium para entrar em quantos quiser!';
  }

  @override
  String get becomePremium => 'Assinar o Premium';

  @override
  String get leaveGroupTitle => 'Sair do grupo?';

  @override
  String get leaveGroupMessage => 'Deseja mesmo sair deste grupo?';

  @override
  String get leftGroup => 'Você saiu do grupo';

  @override
  String get groupNotFound => 'Grupo não encontrado';

  @override
  String get members => 'Membros';

  @override
  String get activities => 'Atividades';

  @override
  String get activeChallenges => 'Desafios ativos';

  @override
  String get createChallenge => 'Criar um desafio';

  @override
  String get noChallengeActive => 'Nenhum desafio ativo';

  @override
  String get groupActivities => 'Atividades do grupo';

  @override
  String get noActivity => 'Nenhuma atividade';

  @override
  String get activitiesWillAppear =>
      'As atividades dos membros aparecerão aqui';

  @override
  String readPagesOf(int pages, String title) {
    return 'leu $pages páginas de \"$title\"';
  }

  @override
  String finishedBook(String title) {
    return 'terminou \"$title\" 🎉';
  }

  @override
  String get joinedGroup => 'entrou no grupo';

  @override
  String recommendsBook(String title) {
    return 'recomenda \"$title\"';
  }

  @override
  String get unknownActivity => 'atividade desconhecida';

  @override
  String get justNow => 'Agora mesmo';

  @override
  String get createGroupTitle => 'Criar um grupo';

  @override
  String get addPhoto => 'Adicionar uma foto';

  @override
  String get groupNameRequired => 'Nome do grupo *';

  @override
  String get groupNameHint => 'Ex.: Clube dos leitores de ficção científica';

  @override
  String get nameRequired => 'O nome é obrigatório';

  @override
  String get descriptionOptional => 'Descrição (opcional)';

  @override
  String get describeGroup => 'Descreva seu grupo de leitura...';

  @override
  String get privateGroup => 'Grupo privado';

  @override
  String get inviteOnly => 'Acessível apenas por convite';

  @override
  String get visibleToAll => 'Visível para todos os usuários';

  @override
  String get creatorAdminInfo =>
      'Como criador, você será automaticamente administrador do grupo e poderá convidar outros membros.';

  @override
  String get createGroup => 'Criar o grupo';

  @override
  String get groupCreated => 'Grupo criado com sucesso!';

  @override
  String get allFriendsInGroup =>
      'Todos os seus amigos já são membros do grupo';

  @override
  String get inviteFriend => 'Convidar um amigo';

  @override
  String invitationSent(String name) {
    return '✅ Convite enviado para $name';
  }

  @override
  String roleUpdated(String name) {
    return 'Função de $name atualizada';
  }

  @override
  String get removeFromGroupTitle => 'Remover do grupo?';

  @override
  String removeFromGroupMessage(String name) {
    return 'Deseja remover $name do grupo?';
  }

  @override
  String get removeButton => 'Remover';

  @override
  String memberRemoved(String name) {
    return '$name foi removido do grupo';
  }

  @override
  String get demoteToMember => 'Rebaixar a membro';

  @override
  String get promoteAdmin => 'Promover a admin';

  @override
  String get removeFromGroup => 'Remover do grupo';

  @override
  String membersCount(int count) {
    return 'Membros ($count)';
  }

  @override
  String get noMembers => 'Nenhum membro';

  @override
  String get youTag => 'Você';

  @override
  String get administrator => 'Administrador';

  @override
  String get memberRole => 'Membro';

  @override
  String get photoUpdated => 'Foto atualizada';

  @override
  String get changesSaved => 'Alterações salvas';

  @override
  String get deleteGroupTitle => 'Excluir o grupo?';

  @override
  String get deleteGroupMessage =>
      'Esta ação é irreversível. Todos os membros serão removidos e os dados do grupo serão perdidos.';

  @override
  String get deleteButton => 'Excluir';

  @override
  String get confirmDeleteGroupTitle => 'Confirmar exclusão';

  @override
  String confirmDeleteGroupMessage(String name) {
    return 'Deseja mesmo excluir \"$name\" definitivamente?';
  }

  @override
  String get groupDeleted => 'Grupo excluído';

  @override
  String get currentReading => 'Leitura do momento';

  @override
  String get noCurrentReading => 'Nenhum livro em andamento';

  @override
  String get setCurrentReading => 'Definir a leitura do grupo';

  @override
  String get inviteMembers => 'Convidar membros';

  @override
  String get changeImage => 'Alterar imagem';

  @override
  String get groupSettings => 'Configurações do grupo';

  @override
  String get groupPhoto => 'Foto do grupo';

  @override
  String get information => 'Informações';

  @override
  String get description => 'Descrição';

  @override
  String get visibility => 'Visibilidade';

  @override
  String get publicGroup => 'Grupo público';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get manageMembers => 'Gerenciar membros';

  @override
  String get manageMembersSubtitle => 'Ver, convidar e gerenciar funções';

  @override
  String get deleteChallengeTitle => 'Excluir o desafio?';

  @override
  String get deleteChallengeMessage => 'Esta ação é irreversível.';

  @override
  String get challengeDeleted => 'Desafio excluído';

  @override
  String get expired => 'Expirado';

  @override
  String daysRemaining(int days) {
    return '$days d restantes';
  }

  @override
  String hoursRemaining(int hours) {
    return '$hours h restantes';
  }

  @override
  String minutesRemaining(int minutes) {
    return '$minutes min restantes';
  }

  @override
  String get readABook => 'Ler um livro';

  @override
  String pagesToRead(int count) {
    return '$count páginas para ler';
  }

  @override
  String dailyChallenge(int minutes, int days) {
    return '$minutes min/dia durante $days dias';
  }

  @override
  String get challengeDetail => 'Detalhes do desafio';

  @override
  String get leaveChallenge => 'Sair do desafio';

  @override
  String get joinChallenge => 'Entrar no desafio';

  @override
  String get leftChallenge => 'Você saiu do desafio';

  @override
  String get joinedChallenge => 'Você está participando do desafio!';

  @override
  String participantsCount(int count) {
    return 'Participantes ($count)';
  }

  @override
  String get noParticipants => 'Nenhum participante';

  @override
  String get challengeCompleted => 'Concluído!';

  @override
  String get challengeInProgress => 'Em andamento...';

  @override
  String progressPages(int progress, int target) {
    return '$progress / $target páginas';
  }

  @override
  String progressDays(int progress, int target) {
    return '$progress / $target dias';
  }

  @override
  String get myProgress => 'Meu progresso';

  @override
  String get completedTag => 'Concluído';

  @override
  String get newChallenge => 'Novo desafio';

  @override
  String get challengeType => 'Tipo de desafio';

  @override
  String get challengeTitleRequired => 'Título do desafio *';

  @override
  String get challengeTitleHint => 'Ex.: Maratona de leitura';

  @override
  String get titleRequired => 'O título é obrigatório';

  @override
  String get startDate => 'Data de início';

  @override
  String get startsOn => 'Começa em';

  @override
  String get startsToday => 'Hoje';

  @override
  String get upcoming => 'Em breve';

  @override
  String daysUntilStart(int days) {
    return 'Em $days d';
  }

  @override
  String get challengeStartNotifTitle => 'O desafio começa hoje!';

  @override
  String get deadline => 'Prazo';

  @override
  String get createChallengeBtn => 'Criar o desafio';

  @override
  String get challengeCreated => 'Desafio criado!';

  @override
  String get pagesType => 'Páginas';

  @override
  String get bookType => 'Livro';

  @override
  String get dailyType => 'Diário';

  @override
  String get bookToRead => 'Livro a ler';

  @override
  String get goalLabel => 'Meta';

  @override
  String get pagesCountRequired => 'Número de páginas *';

  @override
  String get pagesCountHint => 'Ex.: 200';

  @override
  String get pagesUnit => 'páginas';

  @override
  String get required => 'Obrigatório';

  @override
  String get invalidNumber => 'Número inválido';

  @override
  String get dailyGoal => 'Meta diária';

  @override
  String get dailyMinutesRequired => 'Minutos de leitura por dia *';

  @override
  String get dailyMinutesHint => 'Ex.: 30';

  @override
  String get minPerDay => 'min/dia';

  @override
  String get daysCountRequired => 'Número de dias *';

  @override
  String get daysCountHint => 'Ex.: 7';

  @override
  String get daysUnit => 'dias';

  @override
  String get oneWeek => '1 sem.';

  @override
  String get twoWeeks => '2 sem.';

  @override
  String get oneMonth => '1 mês';

  @override
  String get expiresOn => 'Expira em';

  @override
  String get chooseBook => 'Escolher um livro';

  @override
  String get searchBookHint => 'Buscar um livro...';

  @override
  String get noResult => 'Nenhum resultado';

  @override
  String get selectBookPrompt => 'Selecione um livro';

  @override
  String readBookTitle(String title) {
    return 'Ler \"$title\"';
  }

  @override
  String get privateProfileLabel => 'Perfil privado';

  @override
  String privateProfileMessage(String name) {
    return 'Este perfil é privado. Adicione $name como amigo para ver as estatísticas.';
  }

  @override
  String get books => 'Livros';

  @override
  String get viewFullProfile => 'Ver perfil completo';

  @override
  String get followLabel => 'Adicionar este amigo';

  @override
  String get pagesLabel => 'Páginas';

  @override
  String get readingLabel => 'Leitura';

  @override
  String get flowLabel => 'Flow';

  @override
  String get recentActivity => 'Atividade recente';

  @override
  String get noRecentActivity => 'Nenhuma atividade recente';

  @override
  String get theirBadges => 'Badges dele(a)';

  @override
  String get theirBooks => 'Leituras dele(a)';

  @override
  String get finishedBooksSection => 'Concluídos';

  @override
  String get noBooksYet => 'Nenhum livro por enquanto';

  @override
  String get removeFriend => 'Remover dos amigos';

  @override
  String get cancelRequest => 'Cancelar a solicitação';

  @override
  String get addFriend => 'Adicionar como amigo';

  @override
  String get removeFriendTitle => 'Remover este amigo?';

  @override
  String removeFriendMessage(String name) {
    return 'Deseja remover $name dos seus amigos?';
  }

  @override
  String get requestSent => 'Solicitação enviada';

  @override
  String get requestCancelled => 'Solicitação cancelada';

  @override
  String get friendRemoved => 'Amigo removido';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String daysAgo(int days) {
    return 'Há $days dias';
  }

  @override
  String get myFriends => 'Meus amigos';

  @override
  String get findFriends => 'Encontrar amigos';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get noFriendFound => 'Nenhum amigo encontrado';

  @override
  String get addFriendsToSeeActivityMessage =>
      'Adicione amigos para ver a atividade deles!';

  @override
  String get friendRemovedSnack => 'Amigo removido';

  @override
  String cannotRemoveFriend(String error) {
    return 'Não foi possível remover este amigo: $error';
  }

  @override
  String get searchLabel => 'Buscar';

  @override
  String get friends => 'Amigos';

  @override
  String get groups => 'Grupos';

  @override
  String get searchByName => 'Buscar por nome';

  @override
  String get groupName => 'Nome do grupo';

  @override
  String get inviteToRead => 'Convide seus amigos para ler';

  @override
  String get shareWhatYouRead => 'Compartilhe o que você está lendo agora';

  @override
  String get typeMin2Chars => 'Digite pelo menos 2 caracteres para buscar';

  @override
  String get invitationSentShort => 'Convite enviado';

  @override
  String get cannotAddFriend => 'Não foi possível adicionar este amigo';

  @override
  String get cannotCancelRequest => 'Não foi possível cancelar a solicitação';

  @override
  String relationAlreadyExists(String status) {
    return 'Relação já $status';
  }

  @override
  String get invalidUser => 'Usuário inválido';

  @override
  String get connectToAddFriend => 'Entre para adicionar um amigo';

  @override
  String get errorDuringSearch => 'Erro durante a busca';

  @override
  String get firstSessionBravo =>
      'Parabéns pela sua primeira\nsessão de leitura!';

  @override
  String get friendsReadToo =>
      'Seus amigos também leem.\nAdicione-os para ver a atividade deles!';

  @override
  String get findMyFriends => 'Encontrar meus amigos';

  @override
  String get searchingContacts => 'Procurando seus amigos...';

  @override
  String get noContactOnLexDay => 'Nenhum contato usa o LexDay ainda';

  @override
  String friendsFoundOnLexDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'amigos encontrados',
      one: 'amigo encontrado',
    );
    return '$count $_temp0 no LexDay';
  }

  @override
  String get inviteFriendsToJoin => 'Convide seus amigos para o LexDay!';

  @override
  String get sent => 'Enviado';

  @override
  String get contactsAccessDenied => 'Acesso aos contatos negado';

  @override
  String get cannotAccessContacts => 'Não foi possível acessar os contatos';

  @override
  String get authorizeContactsSettings =>
      'Para encontrar seus amigos, permita o acesso aos contatos nas configurações.';

  @override
  String get errorOccurredRetryLater =>
      'Ocorreu um erro. Tente novamente mais tarde.';

  @override
  String get openSettings => 'Abrir configurações';

  @override
  String get findContactsFriends => 'Encontrar amigos';

  @override
  String get searchingYourContacts => 'Procurando nos seus contatos...';

  @override
  String get noContactFound => 'Nenhum contato encontrado';

  @override
  String get contactsNotOnLexDay =>
      'Seus contatos ainda parecem não usar o LexDay.';

  @override
  String get alreadyOnLexDay => 'Já está no LexDay';

  @override
  String get inviteToLexDay => 'Convidar para o LexDay';

  @override
  String get invited => 'Convidado';

  @override
  String get invite => 'Convidar';

  @override
  String get authorizeContacts =>
      'Para encontrar seus amigos, permita o acesso aos seus contatos.';

  @override
  String get cannotAccessContactsRetry =>
      'Não foi possível acessar seus contatos. Tente novamente mais tarde.';

  @override
  String get badgeUnlockedByFriend => 'desbloqueou um badge';

  @override
  String get timeAgoRecently => 'Recentemente';

  @override
  String get onboardingAddBookTitle => 'Que livro você está lendo agora?';

  @override
  String get onboardingAddBookSubtitle =>
      'Escaneie a capa ou busque pelo título para começar';

  @override
  String get onboardingSearchHint => 'Título ou autor...';

  @override
  String get onboardingBooksAddedHeader => 'Livros adicionados';

  @override
  String onboardingBooksAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'livros adicionados',
      one: 'livro adicionado',
    );
    return '$count $_temp0';
  }

  @override
  String get feedFindFriendsTitle => 'Leia com seus amigos!';

  @override
  String get feedFindFriendsSubtitle =>
      'Adicione amigos para descobrir as leituras deles\ne compartilhar suas sessões com eles';

  @override
  String get feedEmptyTitle => 'Seu feed está vazio';

  @override
  String get feedEmptySubtitle => 'Convide amigos para preenchê-lo!';

  @override
  String get feedOrSearchFriends => 'Ou procure amigos no LexDay';

  @override
  String get feedShareLink => 'Compartilhar o link';

  @override
  String get feedPeopleYouMayKnow => 'Você pode conhecer';

  @override
  String get feedRequestPending => 'Pendente';

  @override
  String get feedReadersToDiscover => 'Leitores para descobrir';

  @override
  String get feedTrendingBooksTitle => 'Top livros do momento';

  @override
  String get feedListsCuratedBy => 'Seleções curadas pelo LexDay';

  @override
  String get feedSeeAllArrow => 'Ver tudo →';

  @override
  String get feedSeeAllListsArrow => 'Ver todas\nas listas →';

  @override
  String get feedDiscoverCommunity => 'Descubra a comunidade';

  @override
  String get feedActiveReadersTitle => 'Lendo agora';

  @override
  String get feedLiveBadge => 'AO VIVO';

  @override
  String feedSinceMinutes(int minutes) {
    return 'Há $minutes min';
  }

  @override
  String feedSinceHours(int hours) {
    return 'Há $hours h';
  }

  @override
  String feedPageOfTotal(int current, int total) {
    return 'Página $current / $total';
  }

  @override
  String get feedBookFinishedShout => 'LIVRO TERMINADO';

  @override
  String get statsPeriodAllTime => 'Sempre';

  @override
  String get statsHeroWeekEyebrow => 'SUA SEMANA';

  @override
  String get statsHeroMonthEyebrow => 'SEU MÊS';

  @override
  String get statsHeroYearEyebrow => 'SEU ANO DE LEITURA';

  @override
  String get statsHeroAllTimeEyebrow => 'SUA BIBLIOTECA';

  @override
  String get statsHeroWeekSubtitle => 'páginas, esta semana';

  @override
  String get statsHeroMonthSubtitle => 'páginas, este mês';

  @override
  String get statsHeroYearSubtitle => 'páginas, desde janeiro';

  @override
  String get statsHeroAllTimeSubtitle => 'páginas, desde sua primeira sessão';

  @override
  String get statsHeadlineDefault => 'Suas leituras, mês a mês';

  @override
  String statsHeadlinePeakMonth(String month) {
    return '$month continua sendo seu mês mais intenso';
  }

  @override
  String get statsHeadlineLibrary => 'O que compõe sua biblioteca';

  @override
  String statsHeadlineTopGenre(String genre) {
    return '$genre continua sendo sua bússola';
  }

  @override
  String get statsNoDataYet => 'Ainda sem dados';

  @override
  String get statsGenreOne => 'GÊNERO';

  @override
  String get statsGenreMany => 'GÊNEROS';

  @override
  String get statsYourBadges => 'Seus badges';

  @override
  String get statsNoBadgeUnlocked => 'Nenhum badge desbloqueado';

  @override
  String get statsPersonalRecords => 'Recordes pessoais';

  @override
  String get statsRecordLongestSession => 'Sessão mais longa';

  @override
  String get statsRecordBestFlow => 'Melhor flow';

  @override
  String get statsRecordPagesRead => 'Páginas lidas';

  @override
  String get statsRecordBooksFinished => 'Livros terminados';

  @override
  String get statsRecordSessions => 'Sessões';

  @override
  String get statsRecordReadingHours => 'Horas de leitura';

  @override
  String statsDaysShort(int days) {
    return '$days d';
  }

  @override
  String get statsSlotMorning => 'Manhã';

  @override
  String get statsSlotNoon => 'Meio-dia';

  @override
  String get statsSlotEvening => 'Noite';

  @override
  String get statsSlotNight => 'Madrugada';

  @override
  String get purchasePending =>
      'Compra cancelada ou ainda não confirmada. Se o valor foi debitado, seu acesso Premium será ativado assim que a loja confirmar — você também pode tocar em “Restaurar compras”.';

  @override
  String get purchaseFailed =>
      'Não foi possível concluir a compra. Verifique sua conexão e sua forma de pagamento e tente novamente.';

  @override
  String get errorOccurred => 'Ocorreu um erro';

  @override
  String get shareInviteToLexDay =>
      'Junte-se a mim no LexDay para acompanharmos nossas leituras juntos! Baixe o app: https://apps.apple.com/fr/app/lexday/id6760492023';

  @override
  String get friendRequests => 'Solicitações de amizade';

  @override
  String get cannotGetRequests => 'Não foi possível obter as solicitações';

  @override
  String get friendAdded => 'Amigo adicionado';

  @override
  String get requestDeclined => 'Solicitação recusada';

  @override
  String get actionImpossible => 'Ação impossível';

  @override
  String get noRequest => 'Nenhuma solicitação';

  @override
  String get museGreeting =>
      'Oi, eu sou a Muse, sua consultora de leitura. O que você tem vontade de ler?';

  @override
  String get museRecommendNovel => 'Recomende-me um romance';

  @override
  String get museSimilarBook => 'Um livro parecido com o meu último';

  @override
  String get museClassic => 'Um clássico para descobrir';

  @override
  String get museGiftChip => '🎁 Um livro para presentear';

  @override
  String get museFollowLessKnown => 'Dicas menos conhecidas';

  @override
  String get museFollowShorter => 'Mais curto, menos de 250 páginas';

  @override
  String get museAlreadyRead => 'Já li';

  @override
  String get museNotForMe => 'Não é para mim';

  @override
  String get museFeedbackNoted => 'Anotado, não vou sugerir de novo.';

  @override
  String get museFollowSameAuthor => 'Outro livro do mesmo autor';

  @override
  String museStarterAfterReading(String title) {
    return 'Estou lendo “$title”, o que ler depois?';
  }

  @override
  String museStarterLikeFinished(String title) {
    return 'Algo no espírito de “$title”';
  }

  @override
  String get recoLimitedHint =>
      'Suas recomendações de IA gratuitas deste mês acabaram: aqui estão as últimas geradas.';

  @override
  String get museGiftPrefill => 'Que livro eu poderia dar de presente para ';

  @override
  String get museAssistantLabel => 'Assistente literária';

  @override
  String get museHeroSubtitle => 'Um livro, uma pergunta, uma vontade…';

  @override
  String get museComposerHint => 'O que você procura hoje?';

  @override
  String get museComposerSubhint => 'Título, autor, pergunta…';

  @override
  String get museModeChat => 'Conversar';

  @override
  String get museModeSearch => 'Buscar um livro';

  @override
  String get museChipFavorite => 'Queridinho do momento';

  @override
  String get museFavoritePrompt => 'Qual é o seu queridinho do momento?';

  @override
  String get museSectionRecent => 'Recentes';

  @override
  String get museSectionConversations => 'Conversas';

  @override
  String get museSeeAll => 'Ver tudo';

  @override
  String get museContinueConversation => 'Continuar a conversa';

  @override
  String museSearchPrefix(String query) {
    return 'Estou procurando um livro: $query';
  }

  @override
  String freeMessagesUsed(int max) {
    return 'Você usou suas $max mensagens gratuitas deste mês';
  }

  @override
  String get subscribeForUnlimited =>
      'Assine para conversar sem limites com a Muse!';

  @override
  String get discoverSubscription => 'Conhecer a assinatura';

  @override
  String get askRecommendation => 'Peça uma recomendação...';

  @override
  String cannotLoadBook(String error) {
    return 'Não foi possível carregar o livro: $error';
  }

  @override
  String get inBookstore => 'Na livraria';

  @override
  String get findNearMe => 'Encontrar perto de mim';

  @override
  String get enableLocationSettings => 'Ative a localização nas configurações';

  @override
  String get locationAccessRequired => 'Acesso à localização necessário';

  @override
  String get addToList => 'Adicionar a uma lista';

  @override
  String get addToThisList => 'Adicionar à lista';

  @override
  String get addToMyLibrary => 'Adicionar à minha biblioteca';

  @override
  String get seeAllAuthorBooks => 'Ver todos os livros do autor';

  @override
  String get noPersonalList => 'Nenhuma lista pessoal.';

  @override
  String get createNewList => 'Criar uma nova lista';

  @override
  String addedToList(String title) {
    return 'Adicionado a \"$title\"';
  }

  @override
  String get deleteConversation => 'Excluir a conversa';

  @override
  String get deleteConversationConfirm =>
      'Tem certeza de que deseja excluir esta conversa?';

  @override
  String get unlimitedChatbot => 'Uso ilimitado do chatbot, assine';

  @override
  String messagesUsedCount(int used, int max) {
    return '$used/$max mensagens usadas neste mês';
  }

  @override
  String get noConversation => 'Nenhuma conversa';

  @override
  String get startConversationMuse =>
      'Inicie uma conversa com a Muse para receber recomendações de livros personalizadas.';

  @override
  String get newConversation => 'Nova conversa';

  @override
  String get readingLists => 'Listas de leitura';

  @override
  String nBooks(int count) {
    return '$count livros';
  }

  @override
  String nReaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'leitores',
      one: 'leitor',
    );
    return '$count $_temp0';
  }

  @override
  String nRead(int read, int total) {
    return '$read/$total lidos';
  }

  @override
  String get deleteListTitle => 'Excluir esta lista?';

  @override
  String deleteListMessage(String title) {
    return 'A lista \"$title\" será excluída definitivamente.';
  }

  @override
  String get editButton => 'Editar';

  @override
  String get addBookToList => 'Adicionar um livro';

  @override
  String get noBooksInList => 'Nenhum livro nesta lista';

  @override
  String get addBooksFromLibrary =>
      'Adicione livros da sua biblioteca ou buscando um título.';

  @override
  String get removeBookTitle => 'Remover este livro?';

  @override
  String removeBookMessage(String title) {
    return 'Remover \"$title\" desta lista?';
  }

  @override
  String get removeFromLibraryTitle => 'Excluir da minha biblioteca?';

  @override
  String removeFromLibraryMessage(String title) {
    return 'Excluir \"$title\" definitivamente da sua biblioteca?';
  }

  @override
  String get removeFromLibraryAction => 'Excluir';

  @override
  String get bookRemovedFromLibrary => 'Livro excluído da sua biblioteca';

  @override
  String get myListsSection => 'Minhas listas';

  @override
  String get savedLists => 'Listas salvas';

  @override
  String get noList => 'Nenhuma lista';

  @override
  String get createListCta =>
      'Crie sua própria lista de leitura ou descubra nossas seleções curadas.';

  @override
  String get createList => 'Criar uma lista';

  @override
  String listLimitMessage(int max) {
    return 'Você atingiu o limite de $max listas de leitura. Assine o Premium para criar quantas quiser!';
  }

  @override
  String get ok => 'OK';

  @override
  String get goPremium => 'Assinar o Premium';

  @override
  String get editList => 'Editar a lista';

  @override
  String get newList => 'Nova lista';

  @override
  String get listName => 'Nome da lista';

  @override
  String get listNameHint => 'Ex.: Livros para ler neste verão';

  @override
  String get iconLabel => 'Ícone';

  @override
  String get colorLabel => 'Cor';

  @override
  String get createListBtn => 'Criar a lista';

  @override
  String get defaultListName => 'Minha lista';

  @override
  String get publicList => 'Lista pública';

  @override
  String get privateList => 'Lista privada';

  @override
  String get publicListDescription => 'Visível para seus amigos no seu perfil';

  @override
  String get privateListDescription => 'Visível apenas para você';

  @override
  String get listShareMakePublicTitle => 'Tornar a lista pública?';

  @override
  String listShareMakePublicMessage(String title) {
    return 'Para compartilhar “$title”, a lista precisa ser pública. Qualquer pessoa com o link poderá vê-la.';
  }

  @override
  String get makePublicButton => 'Tornar pública';

  @override
  String get listShareLinkOption => 'Compartilhar o link';

  @override
  String get listShareLinkSubtitle => 'Página web acessível sem o app';

  @override
  String get listShareImageOption => 'Compartilhar como imagem';

  @override
  String get listShareImageSubtitle => 'Um card para Instagram ou TikTok';

  @override
  String listShareText(String title, String url) {
    return '📚 Minha lista “$title” no LexDay:\n$url';
  }

  @override
  String listByOwner(String name) {
    return 'Lista de $name';
  }

  @override
  String get addBooksTitle => 'Adicionar livros';

  @override
  String get myLibraryTab => 'Minha biblioteca';

  @override
  String get searchTab => 'Buscar';

  @override
  String get emptyLibrary => 'Biblioteca vazia';

  @override
  String get useSearchTab =>
      'Use a aba Buscar para encontrar e adicionar livros.';

  @override
  String get filterLibrary => 'Filtrar minha biblioteca...';

  @override
  String get searchTitleAuthor => 'Buscar um título ou autor...';

  @override
  String get tryMoreSpecific => 'Tente um título mais específico';

  @override
  String get searchByTitleAuthor => 'Busque um livro por título ou autor';

  @override
  String get themePickerTitle => 'Tema de cores';

  @override
  String get themePickerSubtitle =>
      'Personalize as cores do app. Sage é o tema padrão; os outros estão disponíveis com o Premium.';

  @override
  String get themePickerSettingsLabel => 'Tema de cores';

  @override
  String get noReadingSession => 'Nenhuma sessão de leitura';

  @override
  String get startSessionPrompt => 'Inicie uma sessão para começar!';

  @override
  String get unknownBook => 'Livro desconhecido';

  @override
  String get inProgressTag => 'Em andamento';

  @override
  String nPagesRead(int count) {
    return '$count páginas';
  }

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get thisMonth => 'Este mês';

  @override
  String get sessionTag => 'SESSÃO';

  @override
  String get makeVisible => 'Tornar visível';

  @override
  String get hideSessionBtn => 'Ocultar a sessão';

  @override
  String get sessionHiddenInfo => 'Sessão oculta dos rankings e do feed';

  @override
  String get bookProgression => 'Progresso do livro';

  @override
  String get durationLabel => 'duração';

  @override
  String get pagesReadLabel => 'páginas lidas';

  @override
  String get paceLabel => 'ritmo';

  @override
  String get sessionProgression => 'Progresso da sessão';

  @override
  String plusPages(int count) {
    return '+$count páginas';
  }

  @override
  String get startLabel => 'Início';

  @override
  String get endLabel => 'Fim';

  @override
  String get timeline => 'Linha do tempo';

  @override
  String get sessionStart => 'início da sessão';

  @override
  String ofReadingDuration(String duration) {
    return '$duration de leitura';
  }

  @override
  String get sessionEnd => 'fim da sessão';

  @override
  String get unlockInsights => '✨ Desbloqueie seus insights';

  @override
  String get deleteSessionTitle => 'Excluir a sessão';

  @override
  String get deleteSessionMessage =>
      'Deseja mesmo excluir esta sessão de leitura? Esta ação é irreversível.';

  @override
  String get sessionVisible => 'Sessão visível nos rankings';

  @override
  String get errorModifying => 'Erro ao modificar';

  @override
  String get sessionTooLongBanner =>
      'Esta sessão passa de 6 h: ela não conta para o seu flow nem para os badges, mas continua registrada neste livro. Lembre-se de encerrar suas sessões mais cedo da próxima vez.';

  @override
  String get sessionTooFastBanner =>
      'O ritmo desta sessão parece rápido demais para contar nas suas estatísticas. Ela continua registrada neste livro.';

  @override
  String get surpriseSessionBanner => 'Sessão perfeita — pequeno bônus do dia';

  @override
  String get errorDeleting => 'Erro ao excluir';

  @override
  String get endSessionError =>
      'Não foi possível encerrar a sessão agora. Tente novamente em instantes.';

  @override
  String get loadingError => 'Erro de carregamento';

  @override
  String get pagesReadByMonth => 'Páginas lidas por mês';

  @override
  String get genreDistribution => 'Distribuição por gênero';

  @override
  String get whenDoYouRead => 'Quando você lê';

  @override
  String get favoriteSchedules => 'Seus horários favoritos da semana';

  @override
  String get yourGoals => 'Suas metas';

  @override
  String get noGoalDefined => 'Nenhuma meta definida';

  @override
  String get defineGoals => 'Definir suas metas';

  @override
  String get notifications => 'Notificações';

  @override
  String get readingReminders => 'Lembretes de leitura';

  @override
  String get remindersDescription =>
      'Mantenha a motivação com lembretes diários para manter seu flow de leitura.';

  @override
  String get enableNotifications => 'Ativar notificações';

  @override
  String get receiveDailyReminders => 'Receber lembretes diários';

  @override
  String get reminderDays => 'Dias dos lembretes';

  @override
  String get whichDays => 'Em quais dias você quer ser avisado?';

  @override
  String get reminderTime => 'Horário do lembrete';

  @override
  String get whenReminder => 'Quando você quer receber o lembrete?';

  @override
  String get aboutNotifications => 'Sobre as notificações';

  @override
  String get notificationInfo =>
      'Você receberá uma notificação nos dias selecionados para lembrá-lo de ler e manter seu flow.';

  @override
  String get notificationCenter => 'Central de notificações';

  @override
  String get notificationCenterDescription =>
      'Gerencie suas preferências de notificação.';

  @override
  String get friendRequestNotifications => 'Pedidos de amizade';

  @override
  String get friendRequestNotificationsDesc =>
      'Ser notificado sobre novos pedidos de amizade';

  @override
  String get emailSection => 'E-mails';

  @override
  String get emailSectionDescription =>
      'Escolha as notificações que você quer receber por e-mail.';

  @override
  String get friendRequestEmail => 'Pedidos de amizade por e-mail';

  @override
  String get friendRequestEmailDesc =>
      'Receber um e-mail quando alguém enviar um pedido de amizade';

  @override
  String get commentEmail => 'Comentários por e-mail';

  @override
  String get commentEmailDesc =>
      'Receber um e-mail quando alguém comentar uma das suas leituras';

  @override
  String get pushSection => 'Notificações push';

  @override
  String get pushSectionDescription => 'Notificações no seu dispositivo.';

  @override
  String get settingsSaved => 'Preferências salvas';

  @override
  String get myGoals => 'Minhas metas';

  @override
  String get goalsDescription =>
      'Personalize suas metas para se manter motivado e acompanhar seu progresso.';

  @override
  String get goalsSaved => 'Metas salvas!';

  @override
  String get freeGoal => 'Meta livre';

  @override
  String get selectedGoals => '💡 Metas selecionadas';

  @override
  String get goalPrefix => 'Meta:';

  @override
  String get saveMyGoals => 'Salvar minhas metas';

  @override
  String get goalsModifiable =>
      'Você poderá alterar suas metas a qualquer momento';

  @override
  String get upgradeToLabel => 'Assine o';

  @override
  String get lexdayPremium => 'LexDay Premium';

  @override
  String get unlockPotential => 'Desbloqueie todo o potencial da sua leitura';

  @override
  String get whatPremiumUnlocks => 'O que o Premium desbloqueia';

  @override
  String get seeLess => 'Ver menos';

  @override
  String moreFeatures(int count) {
    return '+$count recursos';
  }

  @override
  String get choosePlan => 'Escolher um plano';

  @override
  String get cannotLoadOffers => 'Não foi possível carregar as ofertas';

  @override
  String get startFreeTrial => 'Começar o teste gratuito';

  @override
  String get subscribe => 'Assinar';

  @override
  String get freeTrialInfo =>
      'Teste gratuito de 7 dias. Nenhum pagamento imediato.\nCancele quando quiser.';

  @override
  String get monthlyBillingInfo => 'Cobrança mensal. Cancele quando quiser.';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get termsOfUse => 'Termos de uso';

  @override
  String get welcomePremium => 'Bem-vindo ao LexDay Premium!';

  @override
  String get subscriptionRestored => 'Assinatura restaurada!';

  @override
  String get noSubscriptionFound => 'Nenhuma assinatura encontrada';

  @override
  String get featureHeader => 'RECURSO';

  @override
  String get freeHeader => 'GRÁTIS';

  @override
  String get premiumHeader => 'PREMIUM';

  @override
  String get alreadyFree => 'JÁ INCLUÍDO NO GRÁTIS';

  @override
  String get annual => 'Anual';

  @override
  String get monthly => 'Mensal';

  @override
  String get yourReadingFlow => 'Seu flow de leitura';

  @override
  String consecutiveDaysActive(int days) {
    return '$days dias seguidos, ativo';
  }

  @override
  String get daysLabel => 'dias';

  @override
  String get currentFlow => 'Flow atual';

  @override
  String get totalDays => 'dias no total';

  @override
  String get recordDays => 'dias de recorde';

  @override
  String get flowFreeze => 'Flow Freeze';

  @override
  String get autoFreezeActive => 'Auto-freeze ativo';

  @override
  String get protect => 'Proteger';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String freezesAvailable(int count) {
    return '$count/2 disponíveis';
  }

  @override
  String get exhausted => 'Esgotado';

  @override
  String get premiumAutoFreezes =>
      'Assine o Premium para auto-freezes ilimitados e freeze manual.';

  @override
  String get useFreezeTitle => 'Usar o freeze?';

  @override
  String get useFreezeMessage =>
      'Isso protegerá seu flow de ontem usando um freeze manual.';

  @override
  String get flowHistory => 'Histórico do flow';

  @override
  String get flowHistoryDescription =>
      'Navegue por todo o seu histórico de leitura mês a mês';

  @override
  String get unlockWithPremium => 'Desbloquear com o Premium';

  @override
  String beatPercentile(int percentile) {
    return 'Você superou $percentile% dos leitores regulares.';
  }

  @override
  String get bravoExcl => 'Parabéns! ';

  @override
  String get keepReadingTomorrow =>
      'Continue lendo amanhã para manter seu flow!';

  @override
  String get iAcceptThe => 'Aceito os ';

  @override
  String get termsOfUseLink => 'Termos Gerais de Uso';

  @override
  String get ofLexDay => ' do LexDay';

  @override
  String readingNow(String label) {
    return 'Lendo agora · $label';
  }

  @override
  String get amazon => 'Amazon';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get librarySubtitle => 'sua coleção';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterReading => 'Em andamento';

  @override
  String get filterRead => 'Lidos';

  @override
  String get filterMyLists => 'Minhas listas';

  @override
  String get seeAll => 'Ver tudo';

  @override
  String get currentlyReading => 'Em andamento';

  @override
  String get readBooks => 'Lidos';

  @override
  String get noCurrentlyReading => 'Nenhum livro em andamento';

  @override
  String get noReadBooks => 'Nenhum livro lido';

  @override
  String get allReadingBooks => 'Livros em andamento';

  @override
  String get allFinishedBooks => 'Livros lidos';

  @override
  String get newSessionSubtitle => 'NOVA SESSÃO';

  @override
  String get startSessionTitle => 'Iniciar';

  @override
  String get startFromBeginning => 'Começar do início';

  @override
  String addBookManuallyCta(String query) {
    return 'Adicionar “$query” manualmente';
  }

  @override
  String get titleAuthorRequired => 'Título e autor obrigatórios';

  @override
  String get cameraPermissionDenied => 'Acesso à câmera negado';

  @override
  String get cameraPermissionHint =>
      'Permita a câmera nas configurações para escanear ou busque o livro pelo título.';

  @override
  String get searchByTitleButton => 'Buscar por título';

  @override
  String get scanBookCta => 'Escanear um livro';

  @override
  String get endActiveSessionCta => 'Encerrar a sessão em andamento';

  @override
  String get referralSection => 'Indicação';

  @override
  String get referralInvite => 'Convidar um amigo · 14 dias grátis';

  @override
  String get whatPageAreYouAt => 'EM QUE PÁGINA VOCÊ ESTÁ?';

  @override
  String get scanPageBtn => 'Escanear a página';

  @override
  String get galleryPageBtn => 'Galeria';

  @override
  String get launchSessionBtn => 'Iniciar a sessão';

  @override
  String continueFromPage(int page) {
    return 'Continuar da página $page';
  }

  @override
  String lastSessionPage(int page) {
    return 'Última sessão — página $page';
  }

  @override
  String pagesProgress(int current, int total) {
    return '$current / $total páginas';
  }

  @override
  String get noPreviousSession => 'Primeira sessão';

  @override
  String sharedByUser(String name) {
    return 'Compartilhado por $name';
  }

  @override
  String get sessionAnnotations => 'Anotações da sessão';

  @override
  String get annotateButton => 'Anotar';

  @override
  String get comments => 'Comentários';

  @override
  String get writeComment => 'Escreva um comentário...';

  @override
  String get commentBeingValidated => 'Comentário em validação...';

  @override
  String get commentPending => 'Pendente';

  @override
  String get noCommentsYet => 'Ainda não há comentários';

  @override
  String get beFirstToComment => 'Seja o primeiro a comentar!';

  @override
  String get replyAction => 'Responder';

  @override
  String replyingTo(String name) {
    return 'Em resposta a $name';
  }

  @override
  String get send => 'Enviar';

  @override
  String get reactionPremiumOnly => 'Reação exclusiva para membros Premium';

  @override
  String get nearbyBookstores => 'Livrarias próximas';

  @override
  String get noBookstoresFound => 'Nenhuma livraria encontrada por perto';

  @override
  String get bookstoresLoadError =>
      'Não foi possível carregar as livrarias. Verifique sua conexão e tente novamente.';

  @override
  String get openNow => 'Aberto';

  @override
  String get closed => 'Fechado';

  @override
  String get navigate => 'Rota';

  @override
  String get searchingBookstores => 'Procurando livrarias...';

  @override
  String get loadMoreBookstores => 'Ver mais livrarias';

  @override
  String get offlineBanner =>
      'Offline — as sessões serão sincronizadas automaticamente';

  @override
  String get updateAvailableBanner =>
      'Uma nova versão do LexDay está disponível';

  @override
  String get updateAvailableAction => 'Atualizar';

  @override
  String get sessionSavedOffline =>
      'Sessão salva offline. Ela será sincronizada quando você se reconectar.';

  @override
  String offlineSyncSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões sincronizadas',
      one: '1 sessão sincronizada',
    );
    return '$_temp0';
  }

  @override
  String get markAllRead => 'Marcar tudo como lido';

  @override
  String get newNotifications => 'Novas';

  @override
  String get recentNotifications => 'Recentes';

  @override
  String get noNotifications => 'Nenhuma notificação';

  @override
  String get noNotificationsDesc =>
      'Você será notificado sobre curtidas, comentários e pedidos de amizade';

  @override
  String get notifTypeFriends => 'Amigos';

  @override
  String get notifTypeLike => 'Curtida';

  @override
  String get notifTypeComment => 'Comentário';

  @override
  String get notifTypeClub => 'Clube';

  @override
  String get accept => 'Aceitar';

  @override
  String get ignore => 'Ignorar';

  @override
  String sentYouFriendRequest(String name) {
    return '$name enviou um pedido de amizade para você';
  }

  @override
  String sentGroupJoinRequest(String name, String groupName) {
    return '$name quer entrar em $groupName';
  }

  @override
  String likedYourReading(String name, String bookTitle) {
    return '$name curtiu sua leitura de $bookTitle';
  }

  @override
  String commentedYourReading(String name, String bookTitle) {
    return '$name comentou sua leitura de $bookTitle';
  }

  @override
  String repliedYourComment(String name, String bookTitle) {
    return '$name respondeu ao seu comentário sobre $bookTitle';
  }

  @override
  String get prizeSelections => 'Seleções LexDay';

  @override
  String get prizeSelectionsSubtitle => 'Prêmios literários oficiais';

  @override
  String get officialLexDay => 'Oficial LexDay';

  @override
  String get bookSummary => 'Resumo do livro';

  @override
  String get noDescriptionAvailable =>
      'Nenhum resumo disponível para este livro.';

  @override
  String get buyOnAmazon => 'Comprar na Amazon';

  @override
  String get amazonAffiliateDisclosure =>
      'Como associado da Amazon, recebo por compras qualificadas.';

  @override
  String get requestToJoin => 'Pedir para entrar';

  @override
  String get joinRequestSent => 'Pedido enviado!';

  @override
  String get joinRequestPending => 'Pedido pendente…';

  @override
  String get joinRequestCancelled => 'Pedido cancelado';

  @override
  String joinRequestAccepted(String name) {
    return '$name foi aceito(a) no clube';
  }

  @override
  String joinRequestRejected(String name) {
    return 'Pedido de $name recusado';
  }

  @override
  String pendingJoinRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos pendentes',
      one: '1 pedido pendente',
    );
    return '$_temp0';
  }

  @override
  String get reject => 'Recusar';

  @override
  String get readingForLabel => 'EU LEIO PARA';

  @override
  String get readingForJustMe => 'Mim';

  @override
  String get readingForDaughter => 'Minha filha';

  @override
  String get readingForSon => 'Meu filho';

  @override
  String get readingForFriend => 'Um amigo / uma amiga';

  @override
  String get readingForGrandmother => 'Minha avó';

  @override
  String get readingForGrandfather => 'Meu avô';

  @override
  String get readingForPartner => 'Meu parceiro / minha parceira';

  @override
  String get readingForFather => 'Meu pai';

  @override
  String get readingForMother => 'Minha mãe';

  @override
  String get readingForOther => 'Outro';

  @override
  String get readingForAddPrompt => 'Leu para alguém?';

  @override
  String readingForDisplay(String person) {
    return 'Lido para $person';
  }

  @override
  String readWithDisplay(String person) {
    return 'Lido com $person';
  }

  @override
  String get readingForStatsTitle => 'Leituras compartilhadas';

  @override
  String get readingForStatsSubtitle =>
      'Tempo dedicado a ler para quem você ama';

  @override
  String readingForNoStats(String person) {
    return 'Você ainda não tem nenhuma sessão de leitura para $person';
  }

  @override
  String readingForSessions(int count) {
    return '$count sessões';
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
  String get refreshCovers => 'Atualizar capas';

  @override
  String get refreshingCovers => 'Atualizando…';

  @override
  String coversRefreshed(int count) {
    return '$count capa(s) atualizada(s)';
  }

  @override
  String get coversUpToDate => 'Todas as capas já estão atualizadas';

  @override
  String get friendsLabel => 'Amigos';

  @override
  String get kindleLoginTitle => 'Login do Kindle';

  @override
  String get kindleTrustBanner =>
      'Conexão direta com a Amazon. Suas credenciais nunca passam pelo LexDay.';

  @override
  String kindleBooksFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'livros encontrados',
      one: 'livro encontrado',
    );
    return '$_temp0';
  }

  @override
  String get kindleStepLibrary => 'Livros';

  @override
  String get kindleStepInsights => 'Estatísticas';

  @override
  String get kindleStepImport => 'Importação';

  @override
  String get kindlePhaseLoginTitle => 'Entre na Amazon';

  @override
  String get kindlePhaseLoginSubtitle =>
      'Suas credenciais ficam na Amazon,\nnunca temos acesso a elas.';

  @override
  String get kindlePhaseConnectingTitle => 'Conexão bem-sucedida!';

  @override
  String get kindlePhaseConnectingSubtitle =>
      'Redirecionando para sua biblioteca…';

  @override
  String get kindlePhaseLibraryTitle => 'Buscando seus livros…';

  @override
  String get kindlePhaseLibrarySubtitle =>
      'Estamos percorrendo sua biblioteca do Kindle.';

  @override
  String get kindlePhaseInsightsTitle => 'Analisando seus hábitos…';

  @override
  String get kindlePhaseInsightsSubtitle =>
      'Estamos buscando suas estatísticas de leitura.';

  @override
  String get kindlePhaseImportingTitle => 'Importação em andamento…';

  @override
  String get kindlePhaseImportingSubtitle =>
      'Seus livros estão chegando à sua biblioteca LexDay.';

  @override
  String get kindlePhaseDoneTitle => 'Tudo certo!';

  @override
  String get kindlePhaseDoneSubtitle =>
      'Sua biblioteca do Kindle está sincronizada.';

  @override
  String get kindleOnboardingTitle => 'Conecte seu Kindle';

  @override
  String get kindleOnboardingSubtitle =>
      'Importe automaticamente sua biblioteca do Kindle.\nSuas credenciais ficam na Amazon,\nnunca temos acesso a elas.';

  @override
  String get kindleOnboardingButton => 'Conectar meu Kindle';

  @override
  String get kindleOnboardingSkip => 'Pular esta etapa';

  @override
  String get kindlePhaseErrorTitle => 'A sincronização demorou demais';

  @override
  String get kindlePhaseErrorSubtitle =>
      'A Amazon não respondeu a tempo.\nVocê pode tentar de novo, geralmente leva poucos segundos.';

  @override
  String get kindleRetryButton => 'Tentar novamente';

  @override
  String get kindleReviewTitle => 'Escolha seus livros';

  @override
  String get kindleReviewSubtitle =>
      'Desmarque os que você não quer na sua biblioteca LexDay.';

  @override
  String get kindleReviewSelectAll => 'Selecionar tudo';

  @override
  String get kindleReviewDeselectAll => 'Desmarcar tudo';

  @override
  String kindleReviewSelectedCount(int selected, int total) {
    return '$selected/$total selecionados';
  }

  @override
  String kindleReviewImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importar $count livros',
      one: 'Importar 1 livro',
      zero: 'Nenhum livro para importar',
    );
    return '$_temp0';
  }

  @override
  String get kindleReviewStatusReading => 'Em andamento';

  @override
  String get kindleReviewStatusFinished => 'Concluído';

  @override
  String get kindleReviewStatusToRead => 'Para ler';

  @override
  String get premiumFeature => 'Recurso Premium';

  @override
  String get unlockFeatureWith => 'Desbloquear com o Premium';

  @override
  String get premiumUpsellCta => 'Conhecer o Premium';

  @override
  String get billingIssueTitle => 'Problema de pagamento';

  @override
  String get billingIssueSubtitle =>
      'Verifique sua forma de pagamento para continuar';

  @override
  String savingsPercent(int percent) {
    return 'Economize $percent%';
  }

  @override
  String get trialBadge => '7 dias grátis';

  @override
  String get perMonth => '/mês';

  @override
  String thenPerYear(String price) {
    return 'depois $price/ano';
  }

  @override
  String get noCommitment => 'Sem compromisso';

  @override
  String get recommended => '✦ Recomendado';

  @override
  String get freeIncludedSessions => 'Sessões ilimitadas';

  @override
  String get freeIncludedLibrary => 'Biblioteca ilimitada';

  @override
  String get freeIncludedStats =>
      'Estatísticas e acompanhamento de leitura completos';

  @override
  String get freeIncludedFeed => 'Feed social';

  @override
  String get freeIncludedGoals => 'Metas e badges básicos';

  @override
  String get freeIncludedWrapped => 'Wrapped mensal e anual';

  @override
  String get freeIncludedWidget => 'Widget para iOS';

  @override
  String get fabTooltip => 'Iniciar uma leitura';

  @override
  String get shareMySession => 'Compartilhar minha sessão';

  @override
  String get saveImage => 'Salvar imagem';

  @override
  String get imageSaved => 'Imagem salva';

  @override
  String get staleSessionModalTitle => 'Sessão em andamento';

  @override
  String get staleSessionModalBody =>
      'Você tem uma sessão de leitura ativa. Terminou de ler?';

  @override
  String get staleSessionFinishButton => 'Encerrar';

  @override
  String get staleSessionContinueButton => 'Continuar';

  @override
  String get staleSessionNotifTitle => 'Sessão de leitura em andamento';

  @override
  String get staleSessionNotifBody =>
      'Você deixou uma sessão de leitura aberta. Terminou?';

  @override
  String wrappedBannerTitle(String month) {
    return 'Seu Wrapped de $month chegou!';
  }

  @override
  String get wrappedBannerSubtitle => 'Mergulhe no seu mês em números';

  @override
  String get wrappedBannerDismiss => 'Fechar';

  @override
  String get groupLibrary => 'Biblioteca';

  @override
  String get groupLibrarySubtitle => 'Listas de leitura do clube';

  @override
  String get groupLibraryEmpty => 'Nenhuma lista por enquanto';

  @override
  String get groupLibraryEmptyHint =>
      'Crie uma primeira lista para compartilhar suas leituras com o clube.';

  @override
  String get groupLibraryViewAll => 'Ver tudo';

  @override
  String get groupLibraryNewList => 'Nova lista';

  @override
  String get groupLibraryListTitle => 'Nome da lista';

  @override
  String get groupLibraryListTitlePlaceholder => 'Ex.: Leituras de verão';

  @override
  String get groupLibraryListDescription => 'Descrição (opcional)';

  @override
  String get groupLibraryListDescriptionPlaceholder =>
      'Para que serve esta lista?';

  @override
  String get groupLibraryCreateList => 'Criar a lista';

  @override
  String get groupLibraryDeleteList => 'Excluir a lista';

  @override
  String groupLibraryDeleteListConfirm(String title) {
    return 'Excluir “$title”? Os livros vinculados serão removidos da lista.';
  }

  @override
  String groupLibraryBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livros',
      one: '1 livro',
      zero: 'Nenhum livro',
    );
    return '$_temp0';
  }

  @override
  String get groupLibraryAddBook => 'Adicionar um livro';

  @override
  String get groupLibraryAddBookFromLibrary => 'Da minha biblioteca';

  @override
  String get groupLibraryAddBookFromSearch => 'Buscar um livro';

  @override
  String get groupLibraryRemoveBook => 'Remover da lista';

  @override
  String get groupLibraryListEmpty => 'Nenhum livro nesta lista';

  @override
  String get groupLibraryListEmptyHint =>
      'Toque em “+” para adicionar um livro.';

  @override
  String groupLibraryAddedBy(String name) {
    return 'Adicionado por $name';
  }

  @override
  String groupLibraryCreatedBy(String name) {
    return 'Criada por $name';
  }

  @override
  String get reportSheetTitle => 'Denunciar';

  @override
  String get reportSheetSubtitle =>
      'Conte-nos o que há de errado. As denúncias são confidenciais e analisadas pela nossa equipe.';

  @override
  String get reportDetailsLabel => 'Detalhes adicionais (opcional)';

  @override
  String get reportDetailsHint =>
      'Adicione contexto para nos ajudar a moderar mais rápido…';

  @override
  String get reportSubmitButton => 'Enviar denúncia';

  @override
  String get reportSubmittedMessage =>
      'Denúncia enviada. Obrigado por proteger a comunidade.';

  @override
  String get reportAlreadySubmittedMessage =>
      'Você já denunciou este conteúdo.';

  @override
  String get reportNotAuthenticatedMessage =>
      'Você precisa estar conectado para denunciar.';

  @override
  String get reportErrorMessage =>
      'Não foi possível enviar a denúncia. Tente novamente.';

  @override
  String get reportReasonSpam => 'Spam ou enganoso';

  @override
  String get reportReasonHarassment => 'Assédio ou intimidação';

  @override
  String get reportReasonHateSpeech => 'Discurso de ódio';

  @override
  String get reportReasonSexualContent => 'Conteúdo sexual ou explícito';

  @override
  String get reportReasonViolence => 'Violência ou comportamento perigoso';

  @override
  String get reportReasonSelfHarm => 'Automutilação ou suicídio';

  @override
  String get reportReasonMisinformation => 'Informação falsa';

  @override
  String get reportReasonImpersonation => 'Falsidade ideológica';

  @override
  String get reportReasonIllegal => 'Atividade ilegal';

  @override
  String get reportReasonOther => 'Outro motivo';

  @override
  String get reportUserAction => 'Denunciar este usuário';

  @override
  String get reportCommentAction => 'Denunciar o comentário';

  @override
  String get reportActivityAction => 'Denunciar esta publicação';

  @override
  String get blockUserAction => 'Bloquear usuário';

  @override
  String get unblockUserAction => 'Desbloquear';

  @override
  String blockUserConfirmTitle(String name) {
    return 'Bloquear $name?';
  }

  @override
  String get blockUserConfirmMessage =>
      'Esta pessoa não poderá mais encontrar você nem interagir com você, e você não verá mais o conteúdo dela. Se vocês eram amigos, a amizade será desfeita.';

  @override
  String get blockUserConfirmCta => 'Bloquear';

  @override
  String get userBlockedMessage => 'Usuário bloqueado.';

  @override
  String get userUnblockedMessage => 'Usuário desbloqueado.';

  @override
  String get blockUserErrorMessage =>
      'Não foi possível bloquear este usuário. Tente novamente.';

  @override
  String get blockedUsersTitle => 'Usuários bloqueados';

  @override
  String get blockedUsersEmpty => 'Você não bloqueou ninguém.';

  @override
  String get manualSearchTitle => 'Buscar um livro';

  @override
  String get manualSearchHint => 'Título, autor ou ISBN';

  @override
  String get manualSearchClear => 'Limpar';

  @override
  String get manualSearchRetry => 'Tentar novamente';

  @override
  String get manualSearchEmptyTitle => 'Encontre seu livro com poucas letras';

  @override
  String get manualSearchEmptyHint =>
      'Digite um título, um autor ou um ISBN. As sugestões aparecem enquanto você digita.';

  @override
  String get manualSearchTipTitle => 'Ex.: “Harry Potter e a Pedra Filosofal”';

  @override
  String get manualSearchTipAuthor => 'Ex.: “Harari Sapiens”';

  @override
  String get manualSearchTipIsbn =>
      'Você também pode colar um ISBN (10 ou 13 dígitos)';

  @override
  String get manualSearchTrendingTitle => 'Tendências do momento';

  @override
  String get manualSearchNoResults => 'Nenhum livro encontrado';

  @override
  String get manualSearchNoResultsHint =>
      'Tente outra grafia, adicione o nome do autor ou remova algumas palavras.';

  @override
  String get totalPagesUnknownLabel => 'Número total de páginas';

  @override
  String get totalPagesUnknownHint =>
      'Não temos essa informação para este livro — informe-a para acompanhar seu progresso.';

  @override
  String get totalPagesPlaceholder => 'ex.: 320';

  @override
  String get totalPagesSaveBtn => 'Salvar';

  @override
  String get totalPagesSaved => 'Número de páginas salvo ✓';

  @override
  String get totalPagesSaveError => 'Não foi possível salvar. Tente novamente.';

  @override
  String get totalPagesInvalid => 'Digite um número válido (> 0).';

  @override
  String get statsPageTitle => 'Estatísticas';

  @override
  String get statsPageHeading => 'Estatísticas de leitura';

  @override
  String get statsPageComingSoon => 'Funcionalidade em breve';

  @override
  String get allBadgesPageTitle => 'Meus badges';

  @override
  String get badgesFilterAll => 'Todos';

  @override
  String get badgeUnlockWhy => 'Por que você ganhou';

  @override
  String get peopleYouMayKnowPageTitle => 'Para descobrir';

  @override
  String get addBookPageTitle => 'Adicionar um livro';

  @override
  String get addBookSearchHeading => 'Busca no Google Livros';

  @override
  String get addBookSearchHint => 'Título, autor ou ISBN';

  @override
  String get addBookSaveBtn => 'Salvar';

  @override
  String get startReadingPageTitle => 'Iniciar uma leitura';

  @override
  String get startReadingSelectedBook => 'Livro selecionado';

  @override
  String get feedSectionListsForYou => 'Listas para você';

  @override
  String get feedSectionTrending => 'Tendências';

  @override
  String get feedSectionPublicClubs => 'Clubes públicos para descobrir';

  @override
  String get feedGuestCtaTitle => 'Junte-se ao LexDay';

  @override
  String get feedGuestCtaSubtitle =>
      'Acompanhe suas leituras, seus amigos, suas metas.';

  @override
  String get legalNoticeTitle => 'Avisos legais';

  @override
  String get onboardingHabitQuestion => 'Como você lê\ncom mais frequência?';

  @override
  String get onboardingHabitEreaderLabel => 'E-reader';

  @override
  String get onboardingHabitEreaderSubtitle => 'Kindle, Kobo...';

  @override
  String get onboardingHabitPaperLabel => 'Papel';

  @override
  String get onboardingHabitPaperSubtitle => 'Livros físicos';

  @override
  String get onboardingHabitMixLabel => 'Um mix';

  @override
  String get onboardingHabitMixSubtitle => 'Os dois!';

  @override
  String get autoFreezeUsedTitle => 'Seu flow foi protegido!';

  @override
  String autoFreezeUsedBody(int days) {
    return 'Um freeze automático salvou sua sequência de $days dias. Leia algumas páginas hoje para ela continuar.';
  }

  @override
  String get autoFreezeUsedCta => 'Continuar minha sequência';

  @override
  String get feedGoalsCardTitle => 'Minhas metas';

  @override
  String get feedGoalsCta => 'Defina uma meta de leitura';

  @override
  String get rateBookSheetTitle => 'Avaliar este livro';

  @override
  String rateBookSheetTitleWithBook(String title) {
    return 'Você terminou “$title”!';
  }

  @override
  String get rateBookSheetSubtitle => 'O que você achou?';

  @override
  String get bookRatingSaved => 'Avaliação salva!';

  @override
  String get bookRatingError => 'Não foi possível salvar a avaliação';

  @override
  String get yourRating => 'Minha avaliação';

  @override
  String get rateThisBook => 'Avaliar este livro';

  @override
  String get rateBookRefine => 'Refine sua opinião';

  @override
  String get criteriaWriting => 'Escrita';

  @override
  String get criteriaStory => 'História';

  @override
  String get criteriaPace => 'Ritmo';

  @override
  String get criteriaDifficulty => 'Dificuldade';

  @override
  String get criteriaLevelWeak => 'Mais ou menos';

  @override
  String get criteriaLevelGood => 'Bom';

  @override
  String get criteriaLevelExcellent => 'Excelente';

  @override
  String get paceSlow => 'Lento';

  @override
  String get paceBalanced => 'Equilibrado';

  @override
  String get paceFast => 'Eletrizante';

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyMedium => 'Médio';

  @override
  String get difficultyHard => 'Exigente';

  @override
  String get emotionTagsLabel => 'Este livro foi…';

  @override
  String get emotionMoving => 'Comovente';

  @override
  String get emotionFunny => 'Engraçado';

  @override
  String get emotionInstructive => 'Instrutivo';

  @override
  String get emotionComforting => 'Reconfortante';

  @override
  String get emotionDisturbing => 'Perturbador';

  @override
  String get emotionGripping => 'Cativante';

  @override
  String get emotionInspiring => 'Inspirador';

  @override
  String get emotionDark => 'Sombrio';

  @override
  String get emotionPoetic => 'Poético';

  @override
  String get emotionMindBlowing => 'Arrebatador';

  @override
  String get reviewHint => 'Sua opinião em poucas palavras…';

  @override
  String get wouldRecommendLabel => 'Eu recomendo';

  @override
  String get wouldRereadLabel => 'Eu leria de novo';

  @override
  String get shareWithFriends => 'Compartilhar com meus amigos';

  @override
  String get feedRatedBook => 'avaliou um livro';

  @override
  String get feedRecommendedBadge => 'Recomendado';

  @override
  String get filterAbandoned => 'Abandonados';

  @override
  String get abandonedBooks => 'Livros abandonados';

  @override
  String get noAbandonedBooks => 'Nenhum livro abandonado';

  @override
  String get abandonBookAction => 'Abandonar este livro';

  @override
  String get abandonBookConfirmTitle => 'Abandonar este livro?';

  @override
  String get abandonBookConfirmBody =>
      'Você poderá retomá-lo depois, a partir da sua biblioteca.';

  @override
  String get abandonBookConfirmYes => 'Sim, vou parar';

  @override
  String get abandonSheetTitle => 'Você está abandonando este livro';

  @override
  String get abandonSheetSubtitle =>
      'Quer deixar uma nota mesmo assim? É opcional.';

  @override
  String get watchCatchupTitle => 'Leitura pelo seu Watch';

  @override
  String watchCatchupBody(int minutes) {
    return '$minutes min registrados pelo seu Apple Watch. Complete as páginas para atualizar seu progresso.';
  }

  @override
  String get watchCatchupStartPage => 'Página inicial';

  @override
  String get watchCatchupEndPage => 'Página final';

  @override
  String get watchCatchupScan => 'Escanear a página';

  @override
  String get watchCatchupSave => 'Salvar';

  @override
  String get watchCatchupSkip => 'Ignorar';

  @override
  String get watchCatchupEnterPages => 'Informe as páginas inicial e final.';

  @override
  String get watchCatchupOcrFailed =>
      'Número da página não detectado, tente de novo ou digite manualmente.';

  @override
  String get watchCatchupError => 'Não foi possível salvar. Tente novamente.';

  @override
  String get addPastSessionButton => 'Adicionar uma leitura passada';

  @override
  String get addPastSessionTitle => 'Leitura passada';

  @override
  String get addPastSessionDuration => 'Por quanto tempo você leu?';

  @override
  String get addPastSessionCustomDuration => 'Duração (minutos)';

  @override
  String get addPastSessionToday => 'Hoje';

  @override
  String get addPastSessionSave => 'Salvar a leitura';

  @override
  String get addPastSessionSaved => 'Leitura salva!';

  @override
  String get addPastSessionEnterDuration => 'Informe a duração da sua leitura.';

  @override
  String get addPastSessionBackdatedInfo =>
      'Esta leitura contará nas suas estatísticas, mas não para o seu flow.';

  @override
  String get addPastSessionTooShortWarning =>
      'Menos de 2 min ou nenhuma página: esta leitura não contará para o seu flow.';

  @override
  String get addPastSessionActiveSessionError =>
      'Encerre primeiro sua sessão em andamento neste livro.';

  @override
  String scanIsbnDetected(String code) {
    return 'ISBN detectado: $code';
  }

  @override
  String get scanNoBookForIsbn =>
      'Nenhum livro encontrado para este ISBN. Tente escanear a capa.';

  @override
  String scanSearchError(String error) {
    return 'Erro de busca: $error';
  }

  @override
  String get scanNoTextDetected => 'Nenhum texto detectado na capa.';

  @override
  String get scanNoBookFound =>
      'Nenhum livro encontrado. Tente a busca manual.';

  @override
  String get scanIsbnTitle => 'Escanear ISBN';

  @override
  String get scanCoverTitle => 'Escanear capa';

  @override
  String get manualSearchTooltip => 'Busca manual';

  @override
  String get coverLabel => 'Capa';

  @override
  String get scanPaused => 'Scanner pausado';

  @override
  String get scanPointCamera =>
      'Aponte a câmera para o código de barras do ISBN';

  @override
  String get scanBarcodeHint => '(no verso do livro, começa com 978 ou 979)';

  @override
  String get scanNoBarcodeHint => 'Sem código de barras? Use a aba \"Capa\"';

  @override
  String get scanAnalyzingCover => 'Analisando a capa...';

  @override
  String get scanScannedCover => 'Capa escaneada:';

  @override
  String get scanDetectedText => 'Texto detectado';

  @override
  String get scanPhotographCover => 'Fotografe a capa';

  @override
  String get scanCoverExplain => 'Detectamos o título e encontramos o livro';

  @override
  String get scanStepDetection => 'Detecção';

  @override
  String get scanStepSearch => 'Busca';

  @override
  String get scanIsbnAutoDetect =>
      'Se o ISBN estiver visível, ele será detectado automaticamente';

  @override
  String get scanResults => 'Resultados:';

  @override
  String bookAddedShort(String title) {
    return '$title adicionado';
  }

  @override
  String get emptyLibraryUseSearch =>
      'Use a aba Buscar para encontrar e adicionar livros.';

  @override
  String get searchBookByTitleAuthorHint =>
      'Busque um livro por título ou autor';

  @override
  String get chooseCoverTitle => 'Escolher uma capa';

  @override
  String get noCoversAvailable => 'Nenhuma capa disponível';

  @override
  String get coversComingSoon => 'A biblioteca será enriquecida em breve.';

  @override
  String get bookHiddenFromOthers => 'Livro oculto para outros usuários';

  @override
  String get bookVisibleToOthers => 'Livro visível para outros usuários';

  @override
  String get errorUpdating => 'Erro ao atualizar';

  @override
  String get markBookFinishedQuestion => 'Marcar este livro como concluído?';

  @override
  String get bookMarkedFinished => 'Livro marcado como concluído!';

  @override
  String get bookHiddenTooltip => 'Livro oculto para os outros';

  @override
  String get hideBookTooltip => 'Ocultar este livro';

  @override
  String get kindleBook => 'Livro do Kindle';

  @override
  String get scannedBook => 'Livro escaneado';

  @override
  String get addGenre => 'Adicionar um gênero';

  @override
  String sessionStartedAtPage(int page) {
    return 'Iniciada na página $page';
  }

  @override
  String sinceDuration(String duration) {
    return 'Há $duration';
  }

  @override
  String get endThisReading => 'Encerrar esta leitura';

  @override
  String get progressPhotoHint =>
      'Acompanhe seu progresso tirando uma foto ou digitando o número da página.';

  @override
  String get markAsFinished => 'Marcar como concluído';

  @override
  String currentlyAtPage(String page) {
    return 'Atualmente na página $page';
  }

  @override
  String remainingAiSummaries(int count, int max) {
    return '$count/$max resumos restantes';
  }

  @override
  String get noAnnotationsForBook =>
      'Nenhuma anotação para este livro.\nAnote durante suas sessões!';

  @override
  String aiSheetExplain(int count) {
    return 'A IA analisa suas $count anotações para criar uma ficha de leitura personalizada: temas-chave, citações marcantes, progresso e síntese.';
  }

  @override
  String get generateMySheet => 'Gerar minha ficha';

  @override
  String get regenerate => 'Gerar novamente';

  @override
  String get sheetTakeaways => 'Ideias para guardar';

  @override
  String get sheetOpenQuestions => 'Perguntas em aberto';

  @override
  String get sheetSentToNotion => 'Ficha enviada ao Notion!';

  @override
  String get aiSummaryLabel => 'Resumo de IA';

  @override
  String get summarizing => 'Resumindo...';

  @override
  String get summarizeAction => 'Resumir';

  @override
  String usedMonthlySummaries(int count) {
    return 'Você usou seus $count resumos do mês';
  }

  @override
  String get premiumSummariesUpsell =>
      'Assine o Premium para resumir todas as suas passagens sem limite';

  @override
  String get retryNextMonth => 'Tentar novamente no próximo mês';

  @override
  String addedToListNamed(String title) {
    return 'Adicionado a \"$title\"';
  }

  @override
  String get barcodeLabel => 'Código de barras';

  @override
  String get scanStepPhoto => 'Foto';

  @override
  String get chooseGenre => 'Escolher o gênero';

  @override
  String get profileCurrentSection => 'No momento';

  @override
  String profileCurrentSince(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count dias',
      one: 'há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String profilePageProgress(int current, int total) {
    return 'p. $current / $total';
  }

  @override
  String get profileFavoritesSection => 'Seus favoritos';

  @override
  String get profileCommonSection => 'Vocês dois leram';

  @override
  String get profileCommonSubtitle =>
      'Os livros presentes nas duas bibliotecas';

  @override
  String get profileYouLabel => 'Você';

  @override
  String get profileLibrarySection => 'Biblioteca dele(a)';

  @override
  String get profileToReadChip => 'Quero ler';

  @override
  String get profileSeeFullLibrary => 'Ver toda a biblioteca';

  @override
  String memberSinceDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membro há $count dias',
      one: 'Membro há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String memberSinceWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membro há $count semanas',
      one: 'Membro há 1 semana',
    );
    return '$_temp0';
  }

  @override
  String memberSinceMonths(int count) {
    return 'Membro há $count meses';
  }

  @override
  String memberSinceYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membro há $count anos',
      one: 'Membro há 1 ano',
    );
    return '$_temp0';
  }

  @override
  String get profileTheirRating => 'Nota dele(a)';

  @override
  String sessionPageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get chooseNameTitle => 'Como você quer aparecer?';

  @override
  String get chooseNameSubtitle =>
      'É o nome que seus amigos e outros leitores verão no LexDay.';

  @override
  String get nameRejected => 'Este nome não pôde ser aceito. Tente outro.';

  @override
  String get feedbackTooltip => 'Dar minha opinião';

  @override
  String get feedbackSheetTitle => 'Dar minha opinião';

  @override
  String get feedbackSheetSubtitle =>
      'Um bug, uma ideia, algo que incomoda? Conte para a gente — cada retorno nos ajuda a melhorar o LexDay.';

  @override
  String get feedbackMessageLabel => 'Sua mensagem';

  @override
  String get feedbackMessageHint => 'Escreva seu retorno aqui…';

  @override
  String get feedbackSubmitButton => 'Enviar';

  @override
  String get feedbackSentMessage => 'Obrigado pelo seu retorno!';

  @override
  String get feedbackErrorMessage =>
      'Não foi possível enviar seu retorno. Tente novamente.';

  @override
  String get fabLogPastRead => 'Eu li';

  @override
  String get highlightTitle => 'Destaque a passagem';

  @override
  String get highlightAnalyzing => 'Lendo a foto…';

  @override
  String get highlightHint => 'Deslize o dedo sobre a passagem';

  @override
  String get highlightNoText =>
      'Nenhum texto detectado. Tente uma foto mais nítida ou deixe a IA reler a página.';

  @override
  String get highlightSelectAll => 'Selecionar tudo';

  @override
  String get highlightClear => 'Limpar';

  @override
  String get highlightUse => 'Usar';

  @override
  String get highlightOneWord => '1 palavra destacada';

  @override
  String highlightWordCount(int count) {
    return '$count palavras destacadas';
  }

  @override
  String get highlightEnhanceAi => 'Corrigir com a IA';

  @override
  String get highlightExtractAi => 'Ler com a IA';

  @override
  String get highlightEnhancing => 'Relendo…';

  @override
  String get highlightAiDone => 'Passagem relida pela IA';

  @override
  String get highlightAiLabel => 'Texto relido pela IA';

  @override
  String get highlightModeMove => 'Ampliar / mover';

  @override
  String get highlightModeSelect => 'Destacar';

  @override
  String get highlightImageError => 'Não foi possível abrir esta foto.';

  @override
  String get highlightRetakePhoto => 'Tirar outra foto';

  @override
  String get takePhotoAction => 'Tirar uma foto';

  @override
  String get editHighlight => 'Editar o destaque';

  @override
  String pageDetectedSuggestion(int page) {
    return 'Página $page detectada';
  }

  @override
  String get capturePassageFab => 'Guardar uma passagem';

  @override
  String get capturePassageTitle => 'Guardar esta passagem';

  @override
  String get capturePassageSave => 'Salvar';

  @override
  String get capturePassageSaved => 'Passagem guardada';

  @override
  String get capturePassageNoBook => 'Escolher um livro';

  @override
  String get capturePassageNeedBook => 'Escolha um livro para esta passagem.';

  @override
  String get capturePassagePageLabel => 'Página';

  @override
  String get capturePassageChooseBook => 'Qual livro?';

  @override
  String get capturePassageScanCover => 'Escanear a capa de um novo livro';

  @override
  String get capturePassageCameraError => 'Não foi possível abrir a câmera.';

  @override
  String get myPassages => 'Minhas passagens';

  @override
  String get myPassagesSearchHint => 'Buscar nas minhas passagens…';

  @override
  String get myPassagesNoResult => 'Nenhuma passagem corresponde a esta busca.';

  @override
  String get myPassagesEmptyTitle => 'Nada guardado por enquanto';

  @override
  String get myPassagesEmptyBody =>
      'Fotografe uma página e destaque a passagem com o dedo: ela ficará esperando por você aqui.';

  @override
  String myPassagesPage(int page) {
    return 'p. $page';
  }

  @override
  String get myPassagesCopy => 'Copiar o texto';

  @override
  String get myPassagesCopied => 'Passagem copiada';

  @override
  String get myPassagesDeleteTitle => 'Excluir esta passagem?';

  @override
  String get myPassagesDeleteBody =>
      'O texto e a foto serão excluídos definitivamente.';

  @override
  String get myPassagesDeleteConfirm => 'Excluir';

  @override
  String get myPassagesSourceKindle => 'Kindle';

  @override
  String get myPassagesNoteLabel => 'Minha nota';

  @override
  String get myPassagesUnknownBook => 'Livro desconhecido';

  @override
  String myPassagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passagens',
      one: 'passagem',
    );
    return '$count $_temp0';
  }

  @override
  String get startPageOptionalLabel => 'PÁGINA INICIAL · OPCIONAL';

  @override
  String willResumeAtPage(int page) {
    return 'Você retomará na página $page';
  }

  @override
  String get willStartAtBeginning => 'Você começará do início';

  @override
  String abandonSessionElapsed(String duration) {
    return 'Você está lendo há $duration.';
  }

  @override
  String get abandonDeletesTime =>
      'Abandonar apaga definitivamente este tempo de leitura.';

  @override
  String get abandonKeepReading => 'Continuar a leitura';

  @override
  String get abandonEndInstead => 'Encerrar a sessão';

  @override
  String get abandonDiscard => 'Apagar mesmo assim';

  @override
  String get focusModeSettingsEntry => 'Modo sem distrações';

  @override
  String get focusModeTitle => 'Modo sem distrações';

  @override
  String get focusModeIntroTitle => 'Silencie as notificações enquanto lê';

  @override
  String get focusModeIntroBody =>
      'Com duas automações no app Atalhos da Apple, seu iPhone entra em “Não Perturbe” assim que você abre o LexDay e volta ao normal quando você sai. Ajuste único, em 2 minutos.';

  @override
  String get focusModeAutomation1Title => 'Ao abrir o LexDay';

  @override
  String get focusModeAutomation1Subtitle =>
      'Ativar o Não Perturbe automaticamente';

  @override
  String get focusModeAutomation2Title => 'Ao fechar o LexDay';

  @override
  String get focusModeAutomation2Subtitle => 'Desativar o Não Perturbe';

  @override
  String get focusModeStepOpenShortcuts =>
      'Abra o app Atalhos (pré-instalado no seu iPhone)';

  @override
  String get focusModeStepAutomationTab =>
      'Aba “Automação”, depois “Nova automação”';

  @override
  String get focusModeStepChooseApp => 'Escolha “App” e selecione o LexDay';

  @override
  String get focusModeStepIsOpened =>
      'Marque “Está aberto” e “Executar imediatamente”';

  @override
  String get focusModeStepIsClosed =>
      'Marque “Está fechado” e “Executar imediatamente”';

  @override
  String get focusModeStepActionOn =>
      'Adicione a ação “Definir Foco” → Não Perturbe → Ativar';

  @override
  String get focusModeStepActionOff =>
      'Adicione a ação “Definir Foco” → Não Perturbe → Desativar';

  @override
  String get focusModeOpenShortcuts => 'Abrir Atalhos';

  @override
  String get focusModeNote =>
      'Ajuste 100% iOS: o LexDay não acessa nada e você pode apagar a automação a qualquer momento em Atalhos.';

  @override
  String get focusModeShortcutsUnavailable =>
      'Não foi possível abrir o Atalhos. Reinstale-o pela App Store.';

  @override
  String get focusSuggestionTitle => 'Ler sem ser incomodado?';

  @override
  String get focusSuggestionBody =>
      'Seu iPhone pode entrar automaticamente em “Não Perturbe” a cada sessão. Ajuste único, em 2 minutos.';

  @override
  String get focusSuggestionCta => 'Ver como';

  @override
  String get onboardingFirstSessionReady => 'Pronto para ler?';

  @override
  String get onboardingFirstSessionHint =>
      '5 minutos bastam para começar. Você pode parar quando quiser.';

  @override
  String get onboardingFirstSessionCta => 'Ler 5 minutos agora';

  @override
  String get onboardingFirstSessionLater => 'Agora não';

  @override
  String get onboardingNoBookTitle => 'Tudo pronto!';

  @override
  String get onboardingNoBookBody =>
      'Adicione um livro quando quiser para iniciar sua primeira sessão de leitura.';

  @override
  String get onboardingNoBookCta => 'Vamos lá';

  @override
  String get onboardingReminderTitle => 'Lembramos você amanhã?';

  @override
  String onboardingReminderBody(String title) {
    return 'Um único lembrete para retomar “$title” — e mais nada enquanto você não ler.';
  }

  @override
  String get onboardingReminderYes => 'Sim, me lembre';

  @override
  String get onboardingReminderNo => 'Não, obrigado';

  @override
  String get onboardingReminderPick => 'Ou escolha quando você lê:';

  @override
  String get onboardingReminderTonight => 'Hoje à noite · 21h';

  @override
  String get onboardingReminderTomorrowMorning => 'Amanhã de manhã · 8h';

  @override
  String get onboardingReminderTomorrowEvening => 'Amanhã à noite · 21h';

  @override
  String get onboardingReminderNone => 'Sem lembrete';

  @override
  String get onboardingBookInHandQuestion => 'Está com seu livro à mão?';

  @override
  String get onboardingBookInHandHint =>
      '5 minutos bastam para começar. Se não, lembramos você na hora certa.';

  @override
  String get onboardingBookInHandYes => 'Sim, ler 5 minutos';

  @override
  String onboardingBookInHandNo(String slot) {
    return 'Não, me lembre ($slot)';
  }

  @override
  String onboardingRemindMeAt(String slot) {
    return 'Me lembre: $slot';
  }

  @override
  String get firstSessionRetryTitle => 'Não está com o livro à mão?';

  @override
  String get firstSessionRetryBody =>
      'Sem problema. Escolha quando vai ler e lembraremos você.';

  @override
  String get firstSessionRetryNotifBody =>
      '5 minutos de leitura? Seu livro está esperando.';

  @override
  String get onboardingReminderNotifTitle => 'Hora de ler 📖';

  @override
  String onboardingReminderNotifBody(String title) {
    return '5 minutos com “$title”? Seu livro está esperando.';
  }

  @override
  String get firstSessionGoalTitle => 'Defina uma pequena meta';

  @override
  String get firstSessionGoalBody =>
      'Escolha uma para manter o ritmo. Você pode mudá-la quando quiser.';

  @override
  String get firstSessionGoalPresetMinutes => '10 min por dia';

  @override
  String get firstSessionGoalPresetDays => '3 dias por semana';

  @override
  String get firstSessionGoalPresetBook => '1 livro por mês';

  @override
  String get firstSessionGoalLater => 'Mais tarde';

  @override
  String get firstSessionGoalSaved => 'Meta salva ✓';

  @override
  String get goalReminderTitle => 'Lembramos você da sua meta?';

  @override
  String goalReminderBody(String goal) {
    return 'Um lembrete por dia para cumprir “$goal”, enquanto você não ler. Você pode desativá-lo quando quiser nas configurações.';
  }

  @override
  String get friendChallengeTitle => 'Leia com um amigo';

  @override
  String get friendChallengeBody =>
      'Um desafio a dois é mais fácil de manter: 10 minutos por dia durante 7 dias. A gente escreve a mensagem para você.';

  @override
  String get friendChallengeCta => 'Enviar o desafio';

  @override
  String friendChallengeShareText(String link) {
    return '📚 Desafio: vamos ler 10 minutos por dia durante 7 dias?\n\nEstou no LexDay para acompanhar minhas leituras, entre também e vamos nos motivar!\n$link';
  }

  @override
  String referralSmsText(String link) {
    return 'Entre no LexDay para acompanharmos nossas leituras juntos! Nós dois ganhamos 14 dias de premium: $link';
  }

  @override
  String referralProgressTitle(int target) {
    return 'Próxima conquista: $target amigos';
  }

  @override
  String get referralReward3 => '+1 mês de premium de presente';

  @override
  String get referralReward5 => '+3 meses de premium de presente';

  @override
  String get referralProgressHint =>
      'Um amigo conta assim que termina a primeira sessão de leitura.';

  @override
  String get referralProgressDone =>
      'Todas as conquistas alcançadas. Obrigado por fazer o LexDay crescer 🎉';

  @override
  String get referralPageHeadline =>
      'Convide um amigo, vocês dois ganham 14 dias de premium';

  @override
  String get referralPageSubtitle =>
      'Compartilhe seu código. Assim que seu amigo começar a ler, vocês recebem 14 dias de premium cada um.';

  @override
  String get referralPageYourCode => 'Seu código';

  @override
  String get referralPageCopy => 'Copiar';

  @override
  String get referralPageCopied => 'Código copiado!';

  @override
  String get referralPageShareButton => 'Compartilhar meu link';

  @override
  String get referralPageShareSubject => 'Entre no LexDay';

  @override
  String get referralPageInvited => 'Amigos convidados';

  @override
  String get referralPageRewards => 'Recompensas';

  @override
  String get referralPageHaveCode => 'Tem um código?';

  @override
  String get referralPagePasteTooltip => 'Colar o código';

  @override
  String get referralPageValidate => 'Validar';

  @override
  String get referralPageNoClipboardCode =>
      'Nenhum código válido na área de transferência';

  @override
  String get referralPageApplied =>
      'Código aplicado! Comece a ler para liberar os 14 dias de premium de vocês.';

  @override
  String get referralPageInvalidCode => 'Este código não existe.';

  @override
  String get referralPageSelfReferral =>
      'Você não pode usar o seu próprio código.';

  @override
  String get referralPageAlreadyReferred =>
      'Você já usou um código de indicação.';

  @override
  String get referralPageNotEligible =>
      'A indicação é exclusiva para contas novas.';

  @override
  String get referralPageError => 'Ocorreu um erro. Tente novamente.';

  @override
  String get referralPromptBookTitle => 'Que tal ler o próximo a dois?';

  @override
  String get referralPromptBookBody =>
      'Mande uma mensagem para um amigo que gosta de ler: vocês dois ganham 14 dias de premium assim que ele começar a ler.';

  @override
  String referralPromptStreakTitle(int days) {
    return '$days dias de leitura seguidos 🔥';
  }

  @override
  String get referralPromptStreakBody =>
      'É mais fácil manter o ritmo a dois. Convide um amigo: vocês dois ganham 14 dias de premium assim que ele começar a ler.';

  @override
  String referralBookShareText(String title, String link) {
    return '📚 Acabei de terminar “$title”! Vamos ler o próximo juntos? Acompanho minhas leituras com o LexDay: entre também, nós dois ganhamos 14 dias de premium quando você começar a ler.\n$link';
  }

  @override
  String referralStreakShareText(int days, String link) {
    return '🔥 $days dias de leitura seguidos! Você me acompanha? Mantenho o ritmo com o LexDay: entre também, nós dois ganhamos 14 dias de premium quando você começar a ler.\n$link';
  }

  @override
  String get referralPromptChallengeTitle => 'Desafio concluído 🎉';

  @override
  String get referralPromptChallengeBody =>
      'Pronto para o próximo? Convide um amigo para acompanhar você: vocês dois ganham 14 dias de premium assim que ele começar a ler.';

  @override
  String referralChallengeShareText(String link) {
    return '🎯 Acabei de concluir meu desafio de leitura no LexDay! Faz o próximo comigo? Nós dois ganhamos 14 dias de premium quando você começar a ler.\n$link';
  }

  @override
  String referralShareCodeLine(String code) {
    return 'Meu código de convite: $code';
  }

  @override
  String get referralPromptCta => 'Convidar um amigo';

  @override
  String referralPromptShareText(String link) {
    return '📚 Acompanho minhas leituras com o LexDay. Entre também: nós dois ganhamos 14 dias de premium quando você começar a ler!\n$link';
  }

  @override
  String get referralInviteTooltip => 'Convidar um amigo';

  @override
  String get ffTitleAdvancedReactions => 'Reações avançadas';

  @override
  String get ffTitleFlowManualFreeze => 'Freeze manual';

  @override
  String get ffTitleAdvancedStats => 'Estatísticas avançadas';

  @override
  String get ffTitleCustomThemes => 'Temas personalizados';

  @override
  String get ffTitlePremiumBadges => 'Badges Premium';

  @override
  String get ffTitleFlowHistory => 'Histórico do flow';

  @override
  String get ffTitleKindleAutoSync => 'Sincronização automática do Kindle';

  @override
  String get ffTitleCustomLists => 'Listas de leitura';

  @override
  String get ffTitleAiChat => 'Muse - Consultora de leitura';

  @override
  String get ffTitleAiSummary => 'Resumos de IA';

  @override
  String get ffTitleReadingSheet => 'Ficha de leitura de IA';

  @override
  String get ffDescAdvancedReactions =>
      'Reaja às atividades dos seus amigos com emojis exclusivos';

  @override
  String get ffDescFlowManualFreeze =>
      'Proteja seu flow manualmente quando não puder ler';

  @override
  String get ffDescAdvancedStats =>
      'Acesse estatísticas detalhadas sobre sua leitura';

  @override
  String get ffDescCustomThemes => 'Personalize a aparência do seu app';

  @override
  String get ffDescPremiumBadges =>
      'Desbloqueie mais de 65 badges exclusivos, animados e secretos';

  @override
  String get ffDescFlowHistory =>
      'Navegue por todo o seu histórico de leitura mês a mês';

  @override
  String get ffDescKindleAutoSync =>
      'Sincroniza automaticamente sua biblioteca do Kindle a cada abertura';

  @override
  String get ffDescCustomLists =>
      'Crie suas próprias listas de leitura personalizadas';

  @override
  String get ffDescAiChat =>
      'Converse com a Muse para receber recomendações de livros personalizadas';

  @override
  String get ffDescAiSummary =>
      'Resuma suas passagens anotadas com um toque graças à IA';

  @override
  String get ffDescReadingSheet =>
      'Uma ficha para cada livro terminado, a partir de 3 perguntas ou dos seus trechos';

  @override
  String get ffFreeBasic => 'Básicos';

  @override
  String get ffFreeLocked => 'Bloqueados';

  @override
  String get ffFreeAiChat => '3 msg/mês';

  @override
  String get ffFreeAiSummary => '3/mês';

  @override
  String get ffFreeCustomLists => 'máx. 5';

  @override
  String get ffFreeCustomThemes => 'Claro / Escuro';

  @override
  String get ffFreeManual => 'Manual';

  @override
  String get ffFreeSimpleCounter => 'Contador simples';

  @override
  String get ffFreeLikes => 'Curtidas';

  @override
  String get ffFreeUnavailable => 'Indisponível';

  @override
  String get ffPremAdvancedStats => 'Anéis, heatmap, gráficos';

  @override
  String get ffPremPremiumBadges => 'Animados, secretos, por gênero';

  @override
  String get ffPremUnlimited => 'Ilimitado';

  @override
  String get ffPremUnlimitedPlural => 'Ilimitados';

  @override
  String get ffPremCustomThemes => 'Temas adicionais';

  @override
  String get ffPremAutomatic => 'Automático';

  @override
  String get ffPremFreezeHistory => 'Freeze + histórico';

  @override
  String get ffPremAdvancedReactions => 'Emojis personalizados';

  @override
  String get ffPremReadingSheet => 'Ilimitada';

  @override
  String get ffTitleShelfScan => 'Escaneamento de estante';

  @override
  String get ffDescShelfScan =>
      'Fotografe suas estantes para preencher sua biblioteca';

  @override
  String get ffFreeShelfScan => '2/mês';

  @override
  String get ffPremShelfScan => '60/mês';

  @override
  String get kindlePremiumOffer =>
      'Seu Kindle está conectado. Com o Premium, ele sincroniza sozinho sempre que você abre o app.';

  @override
  String get shelfScanLastFree =>
      'Esse foi seu último escaneamento gratuito do mês. Com o Premium, você pode escanear até 60 estantes por mês.';

  @override
  String priceSlashYear(String price) {
    return '$price/ano';
  }

  @override
  String priceSlashMonth(String price) {
    return '$price/mês';
  }

  @override
  String get listSuggestionSummer => 'Para ler neste verão';

  @override
  String get listSuggestionFavorites => 'Favoritos';

  @override
  String get listSuggestionClassics => 'Meus clássicos';

  @override
  String get listSuggestionGifts => 'Ideias de presente';

  @override
  String get customizeList => 'Personalizar';

  @override
  String get createListAddBooks => 'Criar e adicionar livros';

  @override
  String addSelectionCount(int count) {
    return 'Adicionar ($count)';
  }

  @override
  String get firstSessionBannerTitle => 'Comece sua primeira sessão';

  @override
  String firstSessionBannerSubtitle(String title) {
    return 'Abra “$title”: 5 minutos bastam, você para quando quiser.';
  }

  @override
  String get firstSessionBannerCta => 'Ler agora';

  @override
  String get shelfScanCta => 'Escanear minha estante';

  @override
  String get shelfScanTitle => 'Escanear minha estante';

  @override
  String get shelfScanIntroTitle => 'Crie sua biblioteca com uma foto';

  @override
  String get shelfScanIntroBody =>
      'Fotografe uma estante: identificamos os livros, você confirma e eles entram na sua biblioteca em “Lidos”.';

  @override
  String get shelfScanTip1 => 'Uma estante por vez';

  @override
  String get shelfScanTip2 => 'Bem de frente e com boa luz';

  @override
  String get shelfScanTip3 => 'As lombadas precisam estar legíveis';

  @override
  String get shelfScanTakePhoto => 'Tirar uma foto';

  @override
  String get shelfScanFromGallery => 'Escolher da galeria';

  @override
  String get shelfScanAnalyzing => 'Lendo as lombadas…';

  @override
  String shelfScanResolving(int done, int total) {
    return 'Buscando os livros ($done/$total)';
  }

  @override
  String get shelfScanNothingFound =>
      'Nenhum livro reconhecido nesta foto. Aproxime-se, evite reflexos e tente de novo.';

  @override
  String shelfScanFoundSummary(int found, int selected) {
    return '$found livros identificados · $selected selecionados';
  }

  @override
  String get shelfScanReviewHint => 'Toque em uma capa para removê-la.';

  @override
  String get shelfScanAlreadyInLibrary => 'Já está na sua biblioteca';

  @override
  String get shelfScanNotFound => 'Não encontrado — procure';

  @override
  String get shelfScanUncertain => 'Leitura incerta';

  @override
  String get shelfScanWrongBook => 'Não é o livro certo?';

  @override
  String shelfScanAddCount(int count) {
    return 'Adicionar $count livros';
  }

  @override
  String shelfScanAdding(int done, int total) {
    return 'Adicionando ($done/$total)';
  }

  @override
  String shelfScanAddedTitle(int count) {
    return '$count livros adicionados';
  }

  @override
  String shelfScanAddedFailed(int count) {
    return '$count não puderam ser adicionados.';
  }

  @override
  String get shelfScanStartTonight => 'Qual você começa hoje à noite?';

  @override
  String get shelfScanDone => 'Concluir';

  @override
  String get shelfScanAnother => 'Escanear outra estante';

  @override
  String get shelfScanLimitReached =>
      'Você atingiu o limite de escaneamentos de estante deste mês.';

  @override
  String get shelfScanSeePremium => 'Ver Premium';

  @override
  String get shelfScanError =>
      'O escaneamento falhou. Tente novamente em instantes.';

  @override
  String get quickCommentGreatRead => 'Boa leitura! 📚';

  @override
  String get quickCommentOnMyList => 'Está na minha lista 🔖';

  @override
  String get quickCommentDidYouLikeIt => 'Você gostou?';

  @override
  String get quickCommentBravo => 'Parabéns 👏';

  @override
  String get buddyReadTitle => 'Ler juntos';

  @override
  String get buddyReadInviteCta => 'Ler juntos';

  @override
  String get buddyReadInvited => 'Convite enviado';

  @override
  String buddyReadInviteSent(String name) {
    return 'Convite enviado para $name';
  }

  @override
  String get buddyReadInviteError => 'Não foi possível enviar o convite.';

  @override
  String get buddyReadActionError =>
      'Ocorreu um erro. Tente novamente em instantes.';

  @override
  String buddyReadInvitedYou(String name, String title) {
    return '$name convida você para ler “$title” juntos';
  }

  @override
  String get buddyReadAccept => 'Aceitar';

  @override
  String get buddyReadDecline => 'Recusar';

  @override
  String buddyReadWaiting(String name, String title) {
    return 'Aguardando $name para ler “$title” juntos';
  }

  @override
  String get buddyReadCancelInvite => 'Cancelar o convite';

  @override
  String get buddyReadStop => 'Parar a leitura conjunta';

  @override
  String get buddyReadYou => 'Você';

  @override
  String get buddyReadNotStarted => 'Ainda não começou';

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
  String get challengeDuoTitle => 'Desafio a dois';

  @override
  String challengeDuoRules(int minutes, int days) {
    return '$minutes min por dia durante $days dias';
  }

  @override
  String challengeDuoCta(String name) {
    return 'Desafiar $name';
  }

  @override
  String challengeDuoInviteSent(String name) {
    return 'Desafio enviado para $name';
  }

  @override
  String get challengeDuoInviteError => 'Não foi possível enviar o desafio.';

  @override
  String get challengeDuoActionError =>
      'Ocorreu um erro. Tente novamente em instantes.';

  @override
  String challengeDuoInvitedYou(String name, int minutes, int days) {
    return '$name desafia você: $minutes min de leitura por dia durante $days dias';
  }

  @override
  String get challengeDuoAccept => 'Aceitar o desafio';

  @override
  String get challengeDuoDecline => 'Recusar';

  @override
  String challengeDuoWaiting(String name) {
    return 'Aguardando $name';
  }

  @override
  String get challengeDuoCancelInvite => 'Cancelar o desafio';

  @override
  String get challengeDuoStop => 'Abandonar o desafio';

  @override
  String get challengeDuoYou => 'Você';

  @override
  String challengeDuoDayOf(int current, int total) {
    return 'Dia $current de $total';
  }

  @override
  String challengeDuoDaysProgress(int done, int total) {
    return '$done / $total dias';
  }

  @override
  String challengeDuoTodayLeft(int minutes) {
    return 'Faltam $minutes min hoje';
  }

  @override
  String get challengeDuoTodayDone => 'Meta do dia atingida ✓';

  @override
  String get challengeDuoFinished => 'Desafio encerrado';

  @override
  String get challengeDuoSuccess => 'Desafio cumprido 🎉';

  @override
  String get challengeDuoProfilePending =>
      'Desafio enviado · aguardando resposta';

  @override
  String challengeDuoProfileActive(int done, int total) {
    return 'Desafio em andamento · $done / $total dias';
  }

  @override
  String get importPastReadsTitle => 'Já leu livros em outro lugar?';

  @override
  String get importPastReadsBody =>
      'Importe seu export do Goodreads ou do StoryGraph: seus livros entram na sua biblioteca e nas suas estatísticas, sem aparecer no feed dos seus amigos.';

  @override
  String get importPastReadsCta => 'Importar minhas leituras';

  @override
  String get importPastReadsSettingsLabel =>
      'Importar do Goodreads / StoryGraph';

  @override
  String get dataSection => 'Meus dados';

  @override
  String get bookSeriesTitle => 'Séries';

  @override
  String get bookSeriesEmptyTitle => 'Nenhuma série por enquanto';

  @override
  String get bookSeriesEmptyBody =>
      'Agrupe os volumes de uma saga para acompanhar seu progresso e saber qual ler em seguida. Abra um livro da sua biblioteca e escolha “Adicionar a uma série”.';

  @override
  String bookSeriesProgress(int read, int total) {
    return '$read/$total lidos';
  }

  @override
  String bookSeriesVolume(String n) {
    return 'Volume $n';
  }

  @override
  String get bookSeriesNextVolume => 'Próximo volume';

  @override
  String bookSeriesStartVolume(String n) {
    return 'Começar o volume $n';
  }

  @override
  String bookSeriesMissingVolume(String n) {
    return 'Volume $n · não está na sua biblioteca';
  }

  @override
  String bookSeriesNextMissing(String n) {
    return 'O volume $n não está na sua biblioteca';
  }

  @override
  String get bookSeriesSuggestTitle => 'Adicionar a uma série?';

  @override
  String bookSeriesSuggestBody(String name, String n) {
    return '“$name”: parece o volume $n.';
  }

  @override
  String bookSeriesSuggestBodyNoName(String n) {
    return 'Parece o volume $n de uma série.';
  }

  @override
  String get bookSeriesAddCta => 'Adicionar a uma série';

  @override
  String bookSeriesInSeries(String name, String n) {
    return '$name · Volume $n';
  }

  @override
  String get bookSeriesEdit => 'Editar série';

  @override
  String get bookSeriesSheetTitle => 'Colocar em uma série';

  @override
  String get bookSeriesNameLabel => 'Nome da série';

  @override
  String get bookSeriesAuthorLabel => 'Autor';

  @override
  String get bookSeriesVolumeLabel => 'Número do volume';

  @override
  String get bookSeriesTotalLabel => 'Número de volumes (opcional)';

  @override
  String get bookSeriesYourSeries => 'Suas séries';

  @override
  String get bookSeriesNew => 'Nova série';

  @override
  String get bookSeriesSave => 'Salvar';

  @override
  String get bookSeriesRemoveBook => 'Remover da série';

  @override
  String get bookSeriesDelete => 'Excluir série';

  @override
  String get bookSeriesDeleteConfirm =>
      'Seus livros continuam na biblioteca; apenas o agrupamento é excluído.';

  @override
  String get bookSeriesCompleted => 'Série concluída';

  @override
  String get bookSeriesReminderTitle => 'Que tal continuar?';

  @override
  String bookSeriesReminderBody(String n, String name) {
    return 'Pronto para o volume $n de $name?';
  }

  @override
  String get bookSeriesInvalidVolume => 'Número de volume inválido';

  @override
  String get bookSeriesNameRequired => 'Dê um nome à série';

  @override
  String get readingCalendarTitle => 'Calendário de leitura';

  @override
  String get readingCalendarEntrySubtitle => 'O teu mês em capas';

  @override
  String get readingCalendarToday => 'Hoje';

  @override
  String readingCalendarDaysRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias lidos',
      one: '1 dia lido',
    );
    return '$_temp0';
  }

  @override
  String readingCalendarBooksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livros',
      one: '1 livro',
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
  String get readingCalendarShelfTitle => 'A estante do mês';

  @override
  String get readingCalendarEmptyMonth => 'Nenhuma leitura este mês';

  @override
  String get readingCalendarLoadError =>
      'Não foi possível carregar o calendário';

  @override
  String get soloMode => '🧘 Modo solo';

  @override
  String get soloModeOn => 'Você lê para si: nada é publicado';

  @override
  String get soloModeOff =>
      'Suas leituras podem aparecer no feed dos seus amigos';

  @override
  String get soloModeInfo =>
      'Seu perfil continua privado, você não aparece na busca nem nas sugestões, e suas leituras não são mais publicadas no feed. Sua sequência e suas estatísticas ficam intactas. Seus amigos atuais mantêm acesso às suas estatísticas.';

  @override
  String get soloModeEnabledSnack => 'Modo solo ativado.';

  @override
  String get soloModeDisabledSnack =>
      'Modo solo desativado. O teu perfil continua privado: podes alterá-lo nas definições.';

  @override
  String get badgeCatReadingTime => 'Tempo de leitura';

  @override
  String get badgeCatHabit => 'Hábito de leitura';

  @override
  String get badgeCatGoals => 'Metas';

  @override
  String get badgeCatSocial => 'Social';

  @override
  String get badgeCatGenres => 'Exploração e gêneros';

  @override
  String get badgeCatEngagement => 'Engajamento';

  @override
  String get badgeCatAnimated => 'Badges animados';

  @override
  String get badgeCatSecret => 'Badges secretos';

  @override
  String get badgeCatStyle => 'Estilo e personalidade';

  @override
  String get badgeCatMonthly => 'Desafios mensais';

  @override
  String get badgeCatYearly => 'Ano e retrospectiva';

  @override
  String get badgeCatAnniversary => 'Aniversário';

  @override
  String get badgeCatAnnualBooks => 'Livros do ano';

  @override
  String get badgeCatOccasion => 'Ocasiões especiais';

  @override
  String get badgesHelpTitle => 'Como funciona?';

  @override
  String get badgesHelpRead =>
      'Leia livros e complete sessões para desbloquear badges';

  @override
  String get badgesHelpLocked => 'Os badges bloqueados mostram seu progresso';

  @override
  String get badgesHelpPremium =>
      'Os badges Premium são exclusivos para assinantes';

  @override
  String get badgesHelpSecret => 'Os badges secretos têm condições ocultas';

  @override
  String badgesUnlockedCount(int count) {
    return '$count badges desbloqueados';
  }

  @override
  String badgesOutOfTotal(int total) {
    return ' de $total';
  }

  @override
  String get badgesPremiumTeaserTitle => 'Desbloqueie badges exclusivos';

  @override
  String get badgesPremiumTeaserSubtitle =>
      'Badges Premium + desafios secretos';

  @override
  String get seePremium => 'Ver o Premium';

  @override
  String get badgesFilterUnlocked => 'Desbloqueados';

  @override
  String get badgesEmptyUnlocked =>
      'Nenhum badge desbloqueado por enquanto.\nContinue lendo para desbloquear!';

  @override
  String get badgesEmptyAllUnlocked =>
      'Todos os badges estão desbloqueados.\nParabéns!';

  @override
  String get badgesEmptyNone => 'Nenhum badge disponível.';

  @override
  String get badgeSecretHint =>
      'Condição oculta... Continue lendo para descobrir!';

  @override
  String get badgeUnlockedLabel => 'Desbloqueado';

  @override
  String badgeUnlockedOn(String date) {
    return 'Em $date';
  }

  @override
  String get badgeUpgradeToUnlock => 'Assine o Premium para desbloquear';

  @override
  String pagesPerSessionValue(String count) {
    return '$count páginas/sessão';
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
    return 'há $weeks sem';
  }

  @override
  String get activityBookFinished => 'terminou um livro';

  @override
  String get activityPreviousBookAdded => 'adicionou um livro já lido';

  @override
  String get activityReadOnePage => 'leu 1 página';

  @override
  String activityReadPages(int count) {
    return 'leu $count páginas';
  }

  @override
  String get activitySessionFinished => 'terminou uma sessão de leitura';

  @override
  String get shareDefaultBook => 'um livro';

  @override
  String shareByAuthor(String author) {
    return ' de $author';
  }

  @override
  String shareFinishedText(String title, String author, String url) {
    return 'Acabei de terminar \"$title\"$author! 📚✨\n\n#Leitura #LexDay\n$url';
  }

  @override
  String shareReadPagesPrefix(int count) {
    return '$count páginas de ';
  }

  @override
  String shareReadText(String pages, String title, String author, String url) {
    return 'Acabei de ler $pages\"$title\"$author 📖\n\n#Leitura #LexDay\n$url';
  }

  @override
  String get friendDefaultName => 'Um amigo';

  @override
  String get previousReadTitle => 'Leitura anterior';

  @override
  String get previousReadAddedToLibrary => '· adicionada à biblioteca';

  @override
  String get sessionDetailsTitle => 'Detalhes da sessão';

  @override
  String get shareAchievement => 'Compartilhar esta conquista';

  @override
  String dateAtTime(String date, String time) {
    return '$date às $time';
  }

  @override
  String get moreRewardsOne =>
      '+1 recompensa desbloqueada — veja no seu perfil';

  @override
  String moreRewardsMany(int count) {
    return '+$count recompensas desbloqueadas — veja no seu perfil';
  }

  @override
  String get thisBookFallback => 'este livro';

  @override
  String museFinishedPrompt(String title, String author) {
    return 'Acabei de terminar \"$title\"$author. O que você me recomendaria ler em seguida?';
  }

  @override
  String startedAtPageDuration(String page, String duration) {
    return 'Iniciada na página $page · $duration';
  }

  @override
  String get iFinishedTheBook => 'Terminei o livro';

  @override
  String get congratsExclaim => 'Parabéns!';

  @override
  String consecutiveDaysOne(int days) {
    return '$days dia seguido!';
  }

  @override
  String consecutiveDaysMany(int days) {
    return '$days dias seguidos!';
  }

  @override
  String get statsKpiStreak => 'SEQUÊNCIA';

  @override
  String get statsKpiFinished => 'TERMINADOS';

  @override
  String get statsKpiReading => 'LEITURA';

  @override
  String get statsKpiPace => 'RITMO';

  @override
  String get statsUnitDay => 'd';

  @override
  String get statsUnitBook => 'livro';

  @override
  String get statsUnitBooks => 'livros';

  @override
  String get statsUnitPagesPerSession => 'p./sessão';

  @override
  String get statsAuthorsHeadlineOne => 'Um autor acompanha você';

  @override
  String get statsAuthorsHeadlineTwo => 'Dois autores acompanham você';

  @override
  String get statsAuthorsHeadlineThree => 'Três autores acompanham você';

  @override
  String get statsEyebrowPagesPerMonth => 'PÁGINAS POR MÊS';

  @override
  String get statsEyebrowCurrentRhythm => 'RITMO — LIVRO ATUAL';

  @override
  String get statsEyebrowGenres => 'DISTRIBUIÇÃO DE GÊNEROS';

  @override
  String get statsEyebrowWhen => 'QUANDO VOCÊ LÊ?';

  @override
  String get statsHeadlineWeeklySlots => 'Seus encontros favoritos da semana';

  @override
  String get statsEyebrowAuthors => 'SEUS AUTORES';

  @override
  String statsBooksReadOne(int count) {
    return '$count livro lido';
  }

  @override
  String statsBooksReadMany(int count) {
    return '$count livros lidos';
  }

  @override
  String get detailsTitle => 'Detalhes';

  @override
  String get goalsQtyTitle => 'Meta de quantidade';

  @override
  String get goalsQtySubtitle => 'Quantos livros você quer ler este ano?';

  @override
  String get goalsRegTitle => 'Metas de regularidade';

  @override
  String get goalsRegSubtitle =>
      'A constância é a chave. Escolha o que te motiva.';

  @override
  String get goalsQualTitle => 'Metas de qualidade';

  @override
  String get goalsQualSubtitle => 'Dê uma intenção às suas leituras.';

  @override
  String get goalsPreset6 => '6 livros por ano';

  @override
  String get goalsPresetSoft => 'Leve / iniciante';

  @override
  String goalsBooksPerYear(int count) {
    return '$count livros/ano';
  }

  @override
  String get goalsPresetMonthly1 => '1 livro por mês';

  @override
  String get goalsPresetMonthly2 => '2 livros por mês';

  @override
  String get goalsPresetWeekly => '1 livro por semana';

  @override
  String goalsTimeMinPerDay(int minutes) {
    return '~$minutes min/dia';
  }

  @override
  String get goalsTimeHourPerDay => '~1 h/dia';

  @override
  String get goalsDaysPerWeekHeader => 'Dias de leitura por semana';

  @override
  String goalsDaysCount(int count) {
    return '$count dias';
  }

  @override
  String get goalsFlowHeader => 'Manter um flow de';

  @override
  String get goalsMinutesHeader => 'Minutos de leitura por dia';

  @override
  String goalsMinutesCount(int count) {
    return '$count min';
  }

  @override
  String goalsSummaryDaysPerWeek(int count) {
    return 'Ler $count dias/semana';
  }

  @override
  String goalsSummaryFlow(int count) {
    return 'Flow de $count dias';
  }

  @override
  String goalsSummaryMinutes(int count) {
    return '$count min/dia';
  }

  @override
  String get goalNonfiction => 'Livros de não ficção';

  @override
  String get goalFiction => 'Romances';

  @override
  String get goalFinishStarted => 'Terminar os livros começados';

  @override
  String get goalDifferentGenres => 'Explorar gêneros diferentes';

  @override
  String get readingSessionTitle => 'Sessão de leitura';

  @override
  String get readingInProgressEllipsis => 'Leitura em andamento...';

  @override
  String get startAReading => 'Começar uma leitura';

  @override
  String get myReadingSheet => 'Minha ficha de leitura';

  @override
  String aiAnalyzingAnnotations(int count) {
    return 'A IA está analisando suas $count anotações...';
  }

  @override
  String get sheetMainThemes => 'Temas principais';

  @override
  String get sheetThoughtProgression => 'Progressão do pensamento';

  @override
  String get sheetPersonalSynthesis => 'Síntese pessoal';

  @override
  String get deleteAnnotationQuestion => 'Excluir esta anotação?';

  @override
  String fasterThanAverage(int percent) {
    return '+$percent% mais rápido';
  }

  @override
  String slowerThanAverage(int percent) {
    return '$percent% mais lento';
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
    return 'Acabei de ler $pages páginas de \"$title\"$author em $duration! 📚\n\n#LexDay #Leitura\n$url';
  }

  @override
  String get groupCommentFallback => 'deixou um comentário';

  @override
  String get flowAutoProtectPremium =>
      'Seu flow será protegido automaticamente, ou use o freeze manual.';

  @override
  String get flowAutoProtectFree =>
      'Seu flow será protegido automaticamente se você não ler hoje.';

  @override
  String get flowLimitReachedPremium =>
      'Limite de dias consecutivos atingido. Leia hoje para proteger seu flow!';

  @override
  String get flowLimitReachedFree =>
      'Auto-freezes esgotados neste mês. Leia hoje para proteger seu flow!';

  @override
  String flowFreezeInfoPremium(int max) {
    return 'Seu flow é protegido automaticamente se você não ler. Máx. $max dias consecutivos sem ler.';
  }

  @override
  String flowFreezeInfoFree(int max) {
    return '2 auto-freezes/mês. Máx. $max dia(s) consecutivo(s) sem ler.';
  }

  @override
  String get notifChannelMonthly => 'Resumo mensal';

  @override
  String get notifChannelMonthlyDesc =>
      'Notificação mensal para ver seu resumo de leitura';

  @override
  String get notifChannelChallenge => 'Início de desafio';

  @override
  String get notifChannelChallengeDesc =>
      'Notificação quando um desafio do clube começa';

  @override
  String get notifChannelStale => 'Sessão em andamento';

  @override
  String get notifChannelStaleDesc =>
      'Lembrete quando uma sessão de leitura fica aberta em segundo plano';

  @override
  String get notifChannelReading => 'Lembretes de leitura';

  @override
  String get notifChannelReadingDesc => 'Lembretes diários para ler';

  @override
  String monthlyReadyTitle(String month) {
    return 'Seu resumo de $month está pronto!';
  }

  @override
  String get monthlyReadyBody =>
      'Descubra suas estatísticas de leitura do mês passado';

  @override
  String get readingReminderTitle => '📚 Hora de ler!';

  @override
  String get readingReminderBody =>
      'Reserve alguns minutos para avançar no seu livro';

  @override
  String get goalLabelBooksPerYear => 'Livros por ano';

  @override
  String get goalLabelDaysPerWeek => 'Dias de leitura / semana';

  @override
  String get goalLabelStreakTarget => 'Flow alvo';

  @override
  String get goalLabelMinutesPerDay => 'Minutos de leitura / dia';

  @override
  String get goalLabelDifferentGenres => 'Gêneros diferentes';

  @override
  String goalUnitBooks(int count) {
    return '$count livros';
  }

  @override
  String goalUnitDaysPerWeek(int count) {
    return '$count dias/sem';
  }

  @override
  String goalUnitNovels(int count) {
    return '$count romances';
  }

  @override
  String goalUnitGenres(int count) {
    return '$count gêneros';
  }

  @override
  String get goalUnitAll => 'Todos';

  @override
  String suggReasonFriendReads(String name) {
    return '$name está lendo este livro';
  }

  @override
  String suggReasonFriendsReading(int count) {
    return '$count dos seus amigos estão lendo este livro';
  }

  @override
  String get suggReasonPopularFriends => 'Popular entre seus amigos';

  @override
  String get suggReasonSameAuthor => 'Do mesmo autor do seu último livro';

  @override
  String suggReasonLiked(String title) {
    return 'Sugerido porque você gostou de \"$title\"';
  }

  @override
  String suggReasonUsersAdded(int count) {
    return '$count leitores adicionaram este livro';
  }

  @override
  String suggReasonGenre(String genre) {
    return 'Porque você gosta do gênero $genre';
  }

  @override
  String get suggReasonAI => 'Recomendado pela IA';

  @override
  String wrpFinalSummary(int books, int hours, int sessions) {
    return 'Um ano excepcional.\n$books livros. $hours horas. $sessions sessões.';
  }

  @override
  String get wrpLabelFlow => 'flow';

  @override
  String wrpShareMyWrapped(int year) {
    return 'Compartilhar meu Wrapped $year';
  }

  @override
  String wrpShareText(int year, String time, int books, int flow, int rank) {
    return 'Meu Wrapped $year no LexDay:\n$time de leitura\n$books livros terminados\n$flow dias de flow!\nTop $rank% dos leitores';
  }

  @override
  String get wrpCopied => 'Copiado para a área de transferência!';

  @override
  String wrpBravo(String name) {
    return 'Parabéns, $name';
  }

  @override
  String get wrpReaderProfile => 'Seu perfil de leitor';

  @override
  String wrpNightPeak(int percent, String hour) {
    return '$percent% das suas sessões após as 21h\nSeu horário de pico: $hour';
  }

  @override
  String get wrpActiveDays => 'Dias ativos';

  @override
  String get wrpOutOf365 => 'de 365';

  @override
  String get wrpBestFlow => 'Melhor flow';

  @override
  String get wrpSessionRecord => 'Recorde de sessão';

  @override
  String get wrpSessionsLabel => 'Sessões';

  @override
  String wrpAvgMinutes(int minutes) {
    return '$minutes min em média';
  }

  @override
  String get wrpAmongCommunity => 'Na comunidade LexDay';

  @override
  String get wrpMostDevoted => 'dos leitores mais dedicados';

  @override
  String get wrpMetricReadingTime => 'Tempo de leitura';

  @override
  String get wrpMetricBooksFinished => 'Livros terminados';

  @override
  String get wrpMetricLongestFlow => 'Maior flow';

  @override
  String get wrpMetricNightSessions => 'Sessões noturnas';

  @override
  String wrpHumanizedHours(int hours) {
    return 'Ou seja, $hours horas de leitura pura';
  }

  @override
  String wrpHumanizedDays(int days, int hours) {
    return 'Ou seja, $days dias e $hours horas de leitura pura';
  }

  @override
  String get annivNewBadge => 'Você tem um novo badge!';

  @override
  String get annivTapToDiscover => 'Toque para descobrir';

  @override
  String get annivDiscover => 'Descobrir ✨';

  @override
  String get annivBookRead => 'livro lido';

  @override
  String get annivBooksRead => 'livros lidos';

  @override
  String get annivHoursReading => 'h de leitura';

  @override
  String get annivConsecutiveDay => 'dia consecutivo';

  @override
  String get annivConsecutiveDaysMax => 'máx. dias consecutivos';

  @override
  String get annivComment => 'comentário';

  @override
  String get annivComments => 'comentários';

  @override
  String annivYearsOneShare(String icon, String url) {
    return '1 ano no LexDay! $icon #LexDay\n$url';
  }

  @override
  String annivYearsManyShare(int years, String icon, String url) {
    return '$years anos no LexDay! $icon #LexDay\n$url';
  }

  @override
  String wrpShareMonthly(String month) {
    return 'Compartilhar meu Wrapped de $month';
  }

  @override
  String wrpMonthWas(String month) {
    return '$month foi\n';
  }

  @override
  String get wrpGreatMonth => 'um ótimo mês';

  @override
  String get wrpQuietMonth => 'um mês tranquilo';

  @override
  String get notifYourReading => 'sua leitura';

  @override
  String get notifYourClub => 'seu clube';

  @override
  String notifLiked(String name, String title) {
    return '$name curtiu sua leitura de $title';
  }

  @override
  String notifCommented(String name, String title) {
    return '$name comentou sua leitura de $title';
  }

  @override
  String notifReplied(String name, String title) {
    return '$name respondeu ao seu comentário sobre $title';
  }

  @override
  String notifFriendRequest(String name) {
    return '$name enviou um pedido de amizade';
  }

  @override
  String notifGroupJoin(String name, String group) {
    return '$name quer entrar em $group';
  }

  @override
  String wrpPeriodSameMonth(int start, int end, String month) {
    return 'De $start a $end de $month';
  }

  @override
  String wrpPeriodTwoMonths(
    int startDay,
    String startMonth,
    int endDay,
    String endMonth,
  ) {
    return 'De $startDay de $startMonth a $endDay de $endMonth';
  }

  @override
  String wrpMilestoneFlow(int days) {
    return 'Flow de $days dias consecutivos';
  }

  @override
  String wrpMilestoneMarathon(String duration) {
    return 'Sessão maratona de $duration';
  }

  @override
  String wrpMilestoneBestMonth(int count) {
    return 'Mês mais produtivo — $count livros';
  }

  @override
  String get unstableConnectionRetry =>
      'Conexão instável, tente novamente em instantes.';

  @override
  String loadingErrorWithMessage(String message) {
    return 'Erro ao carregar: $message';
  }

  @override
  String get pymkEmptyTitle => 'Nenhuma sugestão por enquanto';

  @override
  String get pymkEmptyBody =>
      'Leia alguns livros, entre em um clube ou adicione amigos para que possamos sugerir leitores com afinidades.';

  @override
  String get pymkMutualFriendsOne => '1 amigo em comum';

  @override
  String pymkMutualFriendsMany(int count) {
    return '$count amigos em comum';
  }

  @override
  String get pymkCommonBooksOne => '1 livro em comum';

  @override
  String pymkCommonBooksMany(int count) {
    return '$count livros em comum';
  }

  @override
  String get pymkSameClub => 'Membro do mesmo clube';

  @override
  String pymkCommonClubs(int count) {
    return '$count clubes em comum';
  }

  @override
  String get pymkSameGenre => 'Mesmo gênero favorito';

  @override
  String pymkCommonGenres(int count) {
    return '$count gêneros em comum';
  }

  @override
  String get splashTagline => 'UMA PÁGINA. TODOS OS DIAS.';

  @override
  String get motivatedReader => 'Leitor motivado';

  @override
  String motivatedSince(String duration) {
    return 'Leitor motivado há $duration';
  }

  @override
  String get durDaysOne => '1 dia';

  @override
  String durDaysMany(int count) {
    return '$count dias';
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
  String get durYearsOne => '1 ano';

  @override
  String durYearsMany(int count) {
    return '$count anos';
  }

  @override
  String durAnd(String a, String b) {
    return '$a e $b';
  }

  @override
  String get flowStatusUnlimited => 'Auto-freeze ilimitado';

  @override
  String flowStatusLimitDays(int max) {
    return 'Limite de $max dias consecutivos atingido';
  }

  @override
  String flowStatusRemaining(int count) {
    return '$count auto-freeze(s) restante(s) neste mês';
  }

  @override
  String flowStatusExhausted(int days) {
    return 'Auto-freezes esgotados (renovam em $days d)';
  }

  @override
  String get flowStatusLimitReached => 'Limite de dias consecutivos atingido';

  @override
  String get suggTypeSameAuthor => 'Do mesmo autor';

  @override
  String get suggTypeSimilarGenre => 'Gênero semelhante';

  @override
  String get suggTypeRecommended => 'Recomendado';

  @override
  String get suggTypeTrending => 'Em alta';

  @override
  String get oneDay => '1 dia';

  @override
  String sharePagesMinutes(int pages, String minutes) {
    return '$pages páginas · $minutes min';
  }

  @override
  String get communityCatFlow => 'Flow de leitura';

  @override
  String get badgeShareFollow => 'Acompanhe minha leitura em lexday.app';

  @override
  String get badgeUnlockedBanner => 'BADGE DESBLOQUEADO';

  @override
  String badgeRemainingOne(String unit) {
    return 'Falta só 1 $unit';
  }

  @override
  String badgeRemainingMany(int count, String unit) {
    return 'Faltam só $count $unit';
  }

  @override
  String badgeNearHoursMinutes(int hours, String minutes) {
    return 'Faltam ${hours}h$minutes';
  }

  @override
  String badgeNearHours(int hours) {
    return 'Faltam ${hours}h';
  }

  @override
  String badgeNearMinutes(int minutes) {
    return 'Faltam $minutes min';
  }

  @override
  String badgeShareText(String name, String url) {
    return 'Acabei de desbloquear o badge \"$name\" 🏆 #LexDay\n$url';
  }

  @override
  String get shareOn => 'Compartilhar em';

  @override
  String get flowCannotFreezeFuture =>
      'Não é possível congelar uma data futura';

  @override
  String genericErrorOccurred(String message) {
    return 'Ocorreu um erro: $message';
  }

  @override
  String get reminderChannelFirstSession => 'Lembrete da primeira leitura';

  @override
  String get reminderChannelFirstSessionDesc =>
      'Um único lembrete para começar sua primeira sessão de leitura';

  @override
  String get reminderChannelNextVolume => 'Próximo volume';

  @override
  String get reminderChannelNextVolumeDesc =>
      'Lembrete para continuar com o próximo volume de uma série';

  @override
  String pageRange(int start, int end) {
    return 'p. $start → $end';
  }

  @override
  String get saveError => 'Erro ao salvar';

  @override
  String get anniv1Name => 'Primeira Vela 🌱';

  @override
  String get anniv2Name => 'Leitor Fiel 📖';

  @override
  String get anniv3Name => 'Sábio das Páginas 🦉';

  @override
  String get anniv4Name => 'Estrela Literária ✨';

  @override
  String get anniv5Name => 'Lenda Viva 👑';

  @override
  String get anniv1Desc =>
      'Você plantou a semente. Um ano de leituras compartilhadas, sessões inspiradoras e descobertas.';

  @override
  String get anniv2Desc =>
      'Já são dois anos! Sua paixão pela leitura não diminui. Você é um dos pilares da comunidade.';

  @override
  String get anniv3Desc =>
      'Três anos de sabedoria literária. Sua trajetória inspira os novos leitores que entram na aventura.';

  @override
  String get anniv4Desc =>
      'Quatro anos com estrelas nos olhos. Sua constância é notável, você brilha na galáxia LexDay.';

  @override
  String get anniv5Desc =>
      'Cinco anos. Você é uma lenda. Os livros transformaram você e você transformou esta comunidade.';

  @override
  String get anniversaryYearSingular => 'ANO';

  @override
  String get anniversaryYearPlural => 'ANOS';

  @override
  String get themeSageName => 'Sálvia';

  @override
  String get themeInkName => 'Tinta';

  @override
  String get themeTerraName => 'Terra';

  @override
  String get themeLavenderName => 'Lavanda';

  @override
  String get themeForestName => 'Floresta';

  @override
  String get themeDawnName => 'Aurora';

  @override
  String get themeSageDesc => 'Leitura aconchegante, padrão do LexDay';

  @override
  String get themeInkDesc => 'Biblioteca clássica';

  @override
  String get themeTerraDesc => 'Leitura de café, outonal';

  @override
  String get themeLavenderDesc => 'Suave, romanesco';

  @override
  String get themeForestDesc => 'Natureza, contemplativo';

  @override
  String get themeDawnDesc => 'Vibrante, moderno';

  @override
  String rsTitleByAuthor(String title, String author) {
    return '$title de $author';
  }

  @override
  String rsShareHeader(String book) {
    return '📖 Minha ficha de leitura de $book';
  }

  @override
  String rsAnnotationsAnalyzed(int count) {
    return '$count anotações analisadas pela IA';
  }

  @override
  String rsThemesLine(String themes) {
    return 'Temas: $themes';
  }

  @override
  String rsSheetHeading(String book) {
    return 'FICHA DE LEITURA — $book';
  }

  @override
  String get rsTakeaways => 'IDEIAS PRINCIPAIS';

  @override
  String get rsMainThemes => 'TEMAS PRINCIPAIS';

  @override
  String get rsQuotes => 'CITAÇÕES NOTÁVEIS';

  @override
  String get rsQuestions => 'PERGUNTAS ABERTAS';

  @override
  String get rsProgression => 'EVOLUÇÃO DO PENSAMENTO';

  @override
  String get rsSynthesis => 'SÍNTESE PESSOAL';

  @override
  String rsGeneratedBy(String url) {
    return 'Gerado pelo LexDay — $url';
  }

  @override
  String get rsCopied => 'Ficha copiada para a área de transferência';

  @override
  String get recapCardTitle => 'Guarde uma lembrança deste livro';

  @override
  String get recapCardBody =>
      'Responda a 3 perguntas, por escrito ou por voz. A Muse cria sua ficha e lembra você do essencial mais tarde.';

  @override
  String get recapFirstFree => 'Primeira ficha grátis';

  @override
  String get recapStart => 'Criar minha ficha';

  @override
  String get recapView => 'Ver minha ficha';

  @override
  String get recapQuestion1 =>
      'Se você contasse este livro a um amigo, o que diria?';

  @override
  String get recapQuestion2 => 'Que momento ou ideia mais marcou você?';

  @override
  String get recapQuestion3 => 'O que você gostaria de não esquecer?';

  @override
  String get recapAnswerHint => 'Algumas frases bastam';

  @override
  String get recapDictate => 'Responder por voz';

  @override
  String get recapStopDictation => 'Parar';

  @override
  String get recapNext => 'Avançar';

  @override
  String get recapSkip => 'Pular';

  @override
  String get recapBack => 'Voltar';

  @override
  String get recapGenerating => 'A Muse está escrevendo sua ficha…';

  @override
  String get recapTooShort => 'Conte um pouco mais: uma ou duas frases bastam.';

  @override
  String get recapError =>
      'Não foi possível criar a ficha. Suas respostas estão salvas, tente de novo.';

  @override
  String get recapVoiceError =>
      'O ditado não funcionou. Tente de novo ou escreva sua resposta.';

  @override
  String get recapEditAnswers => 'Editar minhas respostas';

  @override
  String get recapReminderToggle => 'Lembrar-me do essencial';

  @override
  String get recapReminderDetail => 'Em uma semana e depois em um mês';

  @override
  String get recapReminderDenied =>
      'Permita as notificações do LexDay nos ajustes do telefone.';

  @override
  String recapReminderTitle(String title) {
    return 'Lembra de “$title”?';
  }

  @override
  String get reminderChannelBookRecap => 'Lembretes das fichas';

  @override
  String get reminderChannelBookRecapDesc =>
      'O essencial de um livro terminado, uma semana e um mês depois';

  @override
  String get sheetQuotes => 'Citações marcantes';

  @override
  String get ffFreeReadingSheet => '1 grátis';

  @override
  String get storyRecallCardTitle => 'Onde eu parei?';

  @override
  String get storyRecallCardBody =>
      'Muse relembra a história e os personagens até a sua página, sem spoilers.';

  @override
  String storyRecallFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resumos grátis',
      one: '1 resumo grátis',
    );
    return '$_temp0';
  }

  @override
  String get storyRecallStart => 'Refrescar minha memória';

  @override
  String get storyRecallPageLabel => 'Em que página você está?';

  @override
  String get storyRecallTotalLabel => 'Número de páginas do livro';

  @override
  String get storyRecallPageInvalid => 'Verifique o número da página.';

  @override
  String get storyRecallLoading =>
      'Muse está revendo a história até a sua página…';

  @override
  String get storyRecallLoadingDetail =>
      'Na primeira vez, um livro pode levar até um minuto.';

  @override
  String get storyRecallLatest => 'Recentemente';

  @override
  String get storyRecallEarlier => 'Antes disso';

  @override
  String get storyRecallCharacters => 'Quem era mesmo?';

  @override
  String get storyRecallSearch => 'Procurar um personagem';

  @override
  String get storyRecallNoCharacter =>
      'Não encontrei esse nome no que você leu até agora.';

  @override
  String get storyRecallUnknownTitle => 'Não conheço este livro o suficiente';

  @override
  String get storyRecallUnknownBody =>
      'Em vez de inventar ou estragar o que vem depois, prefiro não dizer nada. Este resumo não conta.';

  @override
  String get storyRecallEarlyTitle => 'Você ainda está bem no começo';

  @override
  String get storyRecallEarlyBody =>
      'Volte depois de alguns capítulos e poderei refrescar sua memória. Este resumo não conta.';

  @override
  String get storyRecallError =>
      'Não foi possível preparar o resumo. Tente de novo daqui a pouco.';

  @override
  String get storyRecallLimit =>
      'Você perguntou sobre muitos livros novos hoje. Tente amanhã.';

  @override
  String get storyRecallDisclaimer =>
      'Muse se baseia em resumos encontrados na internet e pode errar. Ela para um pouco antes da sua página.';

  @override
  String get storyRecallChangePage => 'Mudar de página';

  @override
  String storyRecallUpToPage(int page) {
    return 'Até a página $page';
  }

  @override
  String get ffTitleStoryRecall => 'Onde eu parei?';

  @override
  String get ffDescStoryRecall =>
      'Retome um livro com um resumo da história até a sua página, sem spoilers';

  @override
  String get ffFreeStoryRecall => '2 grátis';

  @override
  String get ffPremStoryRecall => 'Ilimitado';

  @override
  String get ambienceTitle => 'Ambiente de leitura';

  @override
  String get ambienceNone => 'Sem som';

  @override
  String get ambienceRain => 'Chuva';

  @override
  String get ambienceFireplace => 'Lareira';

  @override
  String get ambienceCafe => 'Cafeteria';

  @override
  String get ambienceStream => 'Riacho';

  @override
  String get ambienceSummerNight => 'Noite de verão';

  @override
  String get ambiencePreviewHint => 'Prévia de 20 segundos';

  @override
  String get ambienceUnlock => 'Desbloquear';

  @override
  String get ambienceSleepTitle => 'Para suavemente';

  @override
  String get ambienceSleepSession => 'Fim da sessão';

  @override
  String ambienceSleepMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get ambienceCredit =>
      'Chuva: “rain ambience” de alex36917 (freesound.org), CC BY 4.0, som editado.';

  @override
  String get ffTitleAmbience => 'Ambientes de leitura';

  @override
  String get ffDescAmbience =>
      'Leia com lareira, cafeteria, riacho ou noite de verão ao fundo';

  @override
  String get ffFreeAmbience => 'Chuva';

  @override
  String get ffPremAmbience => '5 ambientes';

  @override
  String badgeUnlockedBy(String name) {
    return 'Desbloqueado por $name';
  }

  @override
  String get badgeReactPrompt => 'Reaja a este badge';

  @override
  String badgeReactedNotif(String name, String badge) {
    return '$name reagiu ao seu badge “$badge”';
  }

  @override
  String get badgeDescriptionError => 'Não foi possível carregar a descrição.';

  @override
  String get onboardingSearchByTitleOrAuthor =>
      'Ou pesquise por título ou autor';

  @override
  String get onboardingNoResultHint =>
      'Verifique a ortografia ou tente com o título do livro.';

  @override
  String get bookNotFoundAddManually => 'Não encontrou? Adicione manualmente';

  @override
  String get googleSignInInterrupted =>
      'O login com o Google não foi concluído. Tente novamente ou crie sua conta com seu e-mail.';

  @override
  String get googleSignInFailed =>
      'Não foi possível entrar com o Google. Tente novamente ou use seu e-mail.';

  @override
  String get googleSignInNetworkError =>
      'Sem conexão com a internet. Verifique sua rede e tente novamente.';

  @override
  String get orSignUpWithEmail => 'ou com seu e-mail';

  @override
  String get clubDiscussions => 'Conversas';

  @override
  String get clubDiscussBook => 'Conversar';

  @override
  String get clubNewDiscussion => 'Falar de um livro';

  @override
  String get clubDiscussionsEmpty =>
      'Comece a primeira conversa: escolha um livro e diga o que achou.';

  @override
  String get clubChooseCurrentBook => 'Escolher um livro';

  @override
  String get clubChangeCurrentBook => 'Trocar';

  @override
  String get clubRemoveCurrentBook => 'Remover';

  @override
  String clubMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens',
      one: '1 mensagem',
      zero: 'Nenhuma mensagem',
    );
    return '$_temp0';
  }

  @override
  String get clubMessageHint => 'Sua opinião, uma pergunta…';

  @override
  String get clubNoMessagesTitle => 'Ninguém falou deste livro ainda';

  @override
  String get clubNoMessagesHint =>
      'Uma pergunta ou uma primeira impressão basta para começar.';

  @override
  String get clubSpoilerMark => 'Contém spoiler';

  @override
  String clubSpoilerUpTo(int page) {
    return 'Spoiler até a página $page';
  }

  @override
  String clubSpoilerHidden(int page) {
    return 'Spoiler: fala da página $page. Toque para ler mesmo assim.';
  }

  @override
  String get clubSpoilerMaskedShort => 'Mensagem oculta (spoiler)';

  @override
  String get clubSpoilerPageTitle => 'Até qual página?';

  @override
  String get clubSpoilerPageHelp =>
      'Sua mensagem ficará oculta para quem ainda não chegou a essa página.';

  @override
  String get clubPageLabel => 'Página';

  @override
  String get clubMessageNotPublished => 'Não publicada';

  @override
  String get clubMessageError =>
      'Não foi possível enviar a mensagem. Tente novamente.';

  @override
  String get clubMessageDelete => 'Excluir mensagem';

  @override
  String get clubMessageReport => 'Denunciar mensagem';

  @override
  String get clubJoinToTalk => 'Entre no clube para participar da conversa.';

  @override
  String get clubPublicNotice =>
      'Clube público: qualquer leitor pode ler esta conversa.';

  @override
  String get clubLoadOlder => 'Ver mensagens anteriores';

  @override
  String get clubDiscussionLoadError => 'Não foi possível carregar a conversa.';

  @override
  String get clubRetry => 'Tentar novamente';

  @override
  String clubInvitedYou(String club, String name) {
    return '$name convidou você para “$club”';
  }

  @override
  String get clubInvitationDecline => 'Recusar';

  @override
  String clubTalkedAbout(String club, String name, String title) {
    return '$name está falando de “$title” em $club';
  }

  @override
  String clubRepliedToYou(String name, String title) {
    return '$name respondeu a você sobre “$title”';
  }
}
