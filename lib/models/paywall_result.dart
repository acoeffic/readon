// lib/models/paywall_result.dart
// Ce qui s'est passé pendant qu'un paywall (natif iOS ou Flutter) était ouvert.

enum PaywallOutcome {
  /// Achat ou essai gratuit démarré.
  purchased,

  /// Achat existant restauré (page Flutter) : pas un nouvel abonné.
  restored,

  /// Feuille de paiement ouverte puis annulée : intention réelle, à distinguer
  /// d'une simple fermeture.
  cancelled,

  /// Paiement en attente (contrôle parental, carte à valider…).
  pending,

  /// Le store a renvoyé une erreur.
  failed,

  /// Paywall fermé sans avoir touché au bouton d'achat.
  dismissed,
}

class PaywallResult {
  final PaywallOutcome outcome;
  final String? productId;
  final bool? isTrial;

  const PaywallResult(this.outcome, {this.productId, this.isTrial});

  static const dismissed = PaywallResult(PaywallOutcome.dismissed);

  /// Réponse du channel `fr.lexday.app/paywall`. Toute réponse inattendue est
  /// lue comme une fermeture simple : on ne compte jamais un achat à tort.
  factory PaywallResult.fromNative(Object? raw) {
    if (raw is! Map) return dismissed;
    return PaywallResult(
      PaywallOutcome.values.asNameMap()[raw['outcome']] ??
          PaywallOutcome.dismissed,
      productId: raw['productId'] as String?,
      isTrial: raw['isTrial'] as bool?,
    );
  }
}
