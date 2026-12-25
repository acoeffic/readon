// lib/widgets/social_sign_in_buttons.dart
//
// Boutons « Apple » / « Google » partagés par LoginPage et SignUpPage.
//
// 14/12/2026 : retour terrain — sur Android, « je choisis mon compte Google
// et il ne se passe rien ». Côté Supabase, aucun appel /token : l'échec a lieu
// avant (Play Services renvoie SIGN_IN_CANCELLED / 12501 après la sélection
// du compte, que google_sign_in transforme en `null` silencieux). Le bouton
// ne montrait ni chargement ni message, et la page d'inscription n'avait même
// pas de bouton Google. Ce widget :
//  - affiche un indicateur pendant toute la connexion (picker + Supabase) ;
//  - ne reste jamais muet : un `null` ou une erreur donne un message clair
//    qui propose de réessayer ou de passer par l'email ;
//  - remonte la cause dans PostHog (`social_sign_in_failed`) pour qu'on sache
//    enfin pourquoi, sans devoir reproduire sur l'appareil ;
//  - masque Apple hors iOS/macOS (Sign in with Apple natif indisponible sur
//    Android sans configuration web dédiée).

import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show PlatformException, SystemChannels;
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/env.dart';
import '../l10n/app_localizations.dart';
import '../pages/auth/auth_gate.dart';
import '../services/analytics_service.dart';
import '../theme/app_theme.dart';

class SocialSignInButtons extends StatefulWidget {
  const SocialSignInButtons({super.key});

  @override
  State<SocialSignInButtons> createState() => _SocialSignInButtonsState();
}

enum _Provider { apple, google }

class _SocialSignInButtonsState extends State<SocialSignInButtons> {
  _Provider? _loading;

  bool get _showApple => !kIsWeb && (Platform.isIOS || Platform.isMacOS);

  String _generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)])
        .join();
  }

  String _sha256ofString(String input) =>
      sha256.convert(utf8.encode(input)).toString();

  void _trackFailure(_Provider provider, String reason, [String? detail]) {
    unawaited(AnalyticsService().track(
      AnalyticsEvent.socialSignInFailed,
      properties: {
        'provider': provider.name,
        'reason': reason,
        if (detail != null && detail.isNotEmpty)
          'detail': detail.length > 200 ? detail.substring(0, 200) : detail,
      },
    ));
  }

  void _showMessage(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(text),
        duration: const Duration(seconds: 6),
      ));
  }

  Future<void> _storeDisplayNameIfMissing(String? displayName) async {
    if (displayName == null || displayName.trim().isEmpty) return;
    // Ne pas écraser un display_name déjà défini (ex: modifié dans les paramètres)
    final existing = Supabase.instance.client.auth.currentUser
        ?.userMetadata?['display_name'] as String?;
    if (existing != null && existing.isNotEmpty) return;
    await Supabase.instance.client.auth.updateUser(
      UserAttributes(data: {'display_name': displayName.trim()}),
    );
  }

  void _goToAuthGate() {
    if (!mounted) return;
    // Sans ça, le clavier ouvert sur le champ e-mail reste affiché par-dessus
    // l'accueil après la connexion.
    FocusManager.instance.primaryFocus?.unfocus();
    SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthGate()),
      (route) => false,
    );
  }

  Future<void> _signInWithApple() async {
    if (_loading != null) return;
    setState(() => _loading = _Provider.apple);
    try {
      final rawNonce = _generateNonce();
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: _sha256ofString(rawNonce),
      );

      final idToken = credential.identityToken;
      if (idToken == null) throw Exception('No identity token from Apple');

      await Supabase.instance.client.auth.signInWithIdToken(
        provider: OAuthProvider.apple,
        idToken: idToken,
        nonce: rawNonce,
      );

      // Nom Apple disponible uniquement à la 1ère connexion
      final name = [credential.givenName, credential.familyName]
          .whereType<String>()
          .join(' ');
      await _storeDisplayNameIfMissing(name);

      _goToAuthGate();
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) return; // annulé
      debugPrint('❌ Apple Sign-In authorization error: $e');
      _trackFailure(_Provider.apple, 'authorization_${e.code.name}', e.message);
      if (mounted) _showMessage(AppLocalizations.of(context).errorSignInApple);
    } catch (e) {
      debugPrint('❌ Apple Sign-In error: $e');
      _trackFailure(_Provider.apple, e.runtimeType.toString(), e.toString());
      if (mounted) _showMessage(AppLocalizations.of(context).errorSignInApple);
    } finally {
      if (mounted) setState(() => _loading = null);
    }
  }

  Future<void> _signInWithGoogle() async {
    if (_loading != null) return;
    setState(() => _loading = _Provider.google);
    try {
      final googleSignIn = GoogleSignIn(
        // clientId iOS uniquement — sur Android c'est le client OAuth Android
        // (package + SHA-1) déclaré dans Google Cloud qui est utilisé.
        clientId: Platform.isIOS ? Env.googleIosClientId : null,
        serverClientId: Env.googleWebClientId,
      );

      // Un compte resté « à moitié connecté » dans le plugin (tentative
      // précédente interrompue) peut faire échouer silencieusement le
      // nouveau signIn sur Android. On repart d'un état propre.
      try {
        await googleSignIn.signOut();
      } catch (_) {}

      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        // Annulation explicite OU échec Play Services remonté comme
        // SIGN_IN_CANCELLED (12501) : impossible de distinguer côté plugin.
        // Avant, on sortait sans rien dire — l'utilisateur croyait que le
        // bouton ne marchait pas. On explique et on propose l'email.
        _trackFailure(_Provider.google, 'null_result');
        if (mounted) {
          _showMessage(AppLocalizations.of(context).googleSignInInterrupted);
        }
        return;
      }

      final googleAuth = await googleUser.authentication;
      final idToken = googleAuth.idToken;
      if (idToken == null) {
        _trackFailure(_Provider.google, 'no_id_token');
        if (mounted) {
          _showMessage(AppLocalizations.of(context).googleSignInFailed);
        }
        return;
      }

      await Supabase.instance.client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: googleAuth.accessToken,
      );

      await _storeDisplayNameIfMissing(googleUser.displayName);

      _goToAuthGate();
    } on PlatformException catch (e) {
      debugPrint('❌ Google Sign-In platform error: ${e.code} ${e.message}');
      _trackFailure(_Provider.google, e.code, e.message);
      if (mounted) {
        _showMessage(e.code == 'network_error'
            ? AppLocalizations.of(context).googleSignInNetworkError
            : AppLocalizations.of(context).googleSignInFailed);
      }
    } on AuthException catch (e) {
      debugPrint('❌ Google Sign-In Supabase error: ${e.message}');
      _trackFailure(_Provider.google, 'supabase_${e.code ?? 'auth'}', e.message);
      if (mounted) {
        _showMessage(AppLocalizations.of(context).googleSignInFailed);
      }
    } catch (e) {
      debugPrint('❌ Google Sign-In error: $e');
      _trackFailure(_Provider.google, e.runtimeType.toString(), e.toString());
      if (mounted) {
        _showMessage(AppLocalizations.of(context).googleSignInFailed);
      }
    } finally {
      if (mounted) setState(() => _loading = null);
    }
  }

  Widget _button({
    required _Provider provider,
    required Widget icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    final colors = context.appColors;
    final isLoading = _loading == provider;
    return OutlinedButton.icon(
      onPressed: _loading == null ? onPressed : null,
      icon: isLoading
          ? SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colors.textSecondary,
              ),
            )
          : icon,
      label: Text(
        label,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: colors.textPrimary,
          fontFamily: 'Poppins',
        ),
      ),
      style: OutlinedButton.styleFrom(
        backgroundColor: colors.cardBg,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        side: BorderSide(color: colors.border),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final google = _button(
      provider: _Provider.google,
      icon: FaIcon(
        FontAwesomeIcons.google,
        size: 18,
        color: colors.textSecondary,
      ),
      label: 'Google',
      onPressed: _signInWithGoogle,
    );

    if (!_showApple) {
      return SizedBox(width: double.infinity, child: google);
    }

    return Row(
      children: [
        Expanded(
          child: _button(
            provider: _Provider.apple,
            icon: Icon(Icons.apple, size: 22, color: colors.textPrimary),
            label: 'Apple',
            onPressed: _signInWithApple,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(child: google),
      ],
    );
  }
}
