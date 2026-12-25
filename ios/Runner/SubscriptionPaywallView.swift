// SubscriptionPaywallView.swift
// Paywall natif Apple (SwiftUI + StoreKit 2) conforme aux directives App Store :
// titre, durée, prix avec unité, mention renouvellement auto, liens Terms/Privacy.
//
// Les entitlements restent synchronisés par RevenueCat en "observer mode" :
// le SDK RC détecte automatiquement les transactions StoreKit 2 et met à jour
// l'état de l'utilisateur côté Supabase via le webhook RevenueCat.

import SwiftUI
import StoreKit

/// Issue du paywall, renvoyée à Flutter à la fermeture (mesure PostHog).
/// Les noms correspondent à `PaywallOutcome` côté Dart.
struct PaywallReport {
    var outcome = "dismissed"
    var productId: String?
    var isTrial: Bool?

    var asDictionary: [String: Any] {
        var dict: [String: Any] = ["outcome": outcome]
        if let productId { dict["productId"] = productId }
        if let isTrial { dict["isTrial"] = isTrial }
        return dict
    }
}

/// Prévient une seule fois quand la feuille est réellement fermée, que ce soit
/// par la croix, par un balayage ou après un achat.
@available(iOS 17.0, *)
final class PaywallHostingController: UIHostingController<SubscriptionPaywallView> {
    var report = PaywallReport()
    var onDismissed: ((PaywallReport) -> Void)?

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        guard isBeingDismissed || presentingViewController == nil else { return }
        onDismissed?(report)
        onDismissed = nil
    }
}

@available(iOS 17.0, *)
struct SubscriptionPaywallView: View {
    let productIDs: [String]
    /// Nom de la `Feature` Dart que la personne vient de toucher, s'il y en a une.
    let feature: String?
    let onReport: (PaywallReport) -> Void
    let onClose: () -> Void

    private let termsURL = URL(string: "https://www.lexday.fr/conditions-abonnement.html")!
    private let privacyURL = URL(string: "https://www.lexday.fr/privacy.html")!

    private let sageGreen = Color(red: 107/255, green: 152/255, blue: 141/255)
    private let cream = Color(red: 250/255, green: 243/255, blue: 232/255)

    var body: some View {
        NavigationStack {
            SubscriptionStoreView(productIDs: productIDs) {
                VStack(spacing: 14) {
                    Image(systemName: "bookmark.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(sageGreen)
                        .padding(20)
                        .background(sageGreen.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))

                    Text(LXL10n.t("pw.upgradeTo"))
                        .font(.system(size: 26, weight: .bold))

                    Text("LexDay Premium")
                        .font(.system(size: 26, weight: .bold, design: .serif))
                        .italic()
                        .foregroundStyle(sageGreen)

                    Text(LXL10n.t("pw.tagline"))
                        .font(.system(size: 15))
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)

                    FeatureBullets(feature: feature)
                        .padding(.top, 8)
                }
                .padding(.top, 24)
                .padding(.bottom, 16)
                .containerBackground(cream, for: .subscriptionStoreFullHeight)
            }
            .backgroundStyle(cream)
            .subscriptionStoreButtonLabel(.multiline)
            .subscriptionStorePolicyDestination(url: privacyURL, for: .privacyPolicy)
            .subscriptionStorePolicyDestination(url: termsURL, for: .termsOfService)
            .storeButton(.visible, for: .restorePurchases)
            .storeButton(.visible, for: .policies)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        onClose()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 24))
                            .foregroundStyle(.tertiary)
                    }
                    .accessibilityLabel(LXL10n.t("pw.close"))
                }
            }
            .onInAppPurchaseCompletion { product, result in
                let report = Self.report(for: product, result: result)
                await MainActor.run { onReport(report) }
                if case .success(.success) = result {
                    // Donne une poignée de ms à RevenueCat pour synchroniser
                    // l'entitlement avant de fermer le paywall.
                    try? await Task.sleep(nanoseconds: 400_000_000)
                    await MainActor.run { onClose() }
                }
            }
        }
    }

    nonisolated private static func report(
        for product: Product,
        result: Result<Product.PurchaseResult, Error>
    ) -> PaywallReport {
        var report = PaywallReport(productId: product.id)
        switch result {
        case .success(.success(let verification)):
            report.outcome = "purchased"
            if case .verified(let transaction) = verification {
                report.isTrial = isFreeTrial(transaction)
            }
        case .success(.userCancelled):
            report.outcome = "cancelled"
        case .success(.pending):
            report.outcome = "pending"
        case .success:
            break
        case .failure:
            report.outcome = "failed"
        }
        return report
    }

    nonisolated private static func isFreeTrial(_ transaction: StoreKit.Transaction) -> Bool {
        if #available(iOS 17.2, *) {
            return transaction.offer?.paymentMode == .freeTrial
        }
        // La seule offre de lancement de LexDay est l'essai gratuit.
        return transaction.offerType == .introductory
    }
}

@available(iOS 17.0, *)
private struct FeatureBullets: View {
    let feature: String?

    private let sageGreen = Color(red: 107/255, green: 152/255, blue: 141/255)

    /// (nom de la `Feature` Dart, icône, clé de texte). Les cinq premiers sont
    /// affichés par défaut : ce qui déclenche réellement des essais d'abord.
    /// Ne lister ici que des fonctions vraiment réservées ou limitées en
    /// gratuit (les statistiques sont gratuites depuis le 19/08/2026).
    private static let all: [(id: String, icon: String, key: String)] = [
        ("kindleAutoSync", "arrow.triangle.2.circlepath", "pw.kindle"),
        ("shelfScan", "camera.viewfinder", "pw.shelf"),
        ("storyRecall", "clock.arrow.circlepath", "pw.recall"),
        ("aiChat", "sparkles", "pw.muse"),
        ("aiSummary", "text.quote", "pw.summaries"),
        ("ambience", "cloud.rain.fill", "pw.ambience"),
        ("customLists", "infinity", "pw.lists"),
        ("customThemes", "paintpalette.fill", "pw.themes"),
        ("premiumBadges", "rosette", "pw.badges"),
        ("flowManualFreeze", "shield.fill", "pw.flow"),
        ("advancedReactions", "face.smiling", "pw.reactions"),
    ]

    /// Fonctions regroupées sous un même argument.
    private static let aliases = [
        "readingSheet": "aiSummary",
        "flowHistory": "flowManualFreeze",
    ]

    private var items: [(String, String)] {
        let wanted = feature.map { Self.aliases[$0] ?? $0 }
        let first = Self.all.filter { $0.id == wanted }
        let others = Self.all.filter { $0.id != wanted }
        return (first + others).prefix(5).map { ($0.icon, LXL10n.t($0.key)) }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(items, id: \.1) { icon, label in
                HStack(spacing: 12) {
                    Image(systemName: icon)
                        .foregroundStyle(sageGreen)
                        .frame(width: 22)
                    Text(label)
                        .font(.system(size: 14, weight: .medium))
                }
            }
        }
        .padding(.horizontal, 32)
    }
}


// MARK: - Localisation native
/// Textes du paywall natif (cible Runner).
/// Langue de l'appareil (fr, en, es, de, it, pt) ; repli sur l'anglais.
enum LXL10n {
    private static let supported = ["fr", "en", "es", "de", "it", "pt"]

    static var lang: String {
        let code = String((Locale.preferredLanguages.first ?? "en").prefix(2))
        return supported.contains(code) ? code : "en"
    }

    static func t(_ key: String) -> String {
        guard let row = table[key] else { return key }
        return row[lang] ?? row["en"] ?? key
    }

    private static let table: [String: [String: String]] = [
        "pw.upgradeTo": ["fr": "Passez à", "en": "Upgrade to", "es": "Pásate a", "de": "Upgrade auf", "it": "Passa a", "pt": "Mude para"],
        "pw.tagline": ["fr": "Débloquez tout le potentiel de votre lecture", "en": "Unlock the full potential of your reading", "es": "Desbloquea todo el potencial de tu lectura", "de": "Entfalte das volle Potenzial deines Lesens", "it": "Sblocca tutto il potenziale della tua lettura", "pt": "Libere todo o potencial da sua leitura"],
        "pw.close": ["fr": "Fermer", "en": "Close", "es": "Cerrar", "de": "Schließen", "it": "Chiudi", "pt": "Fechar"],
        "pw.muse": ["fr": "Muse — conseillère de lecture", "en": "Muse — your reading advisor", "es": "Muse — tu asesora de lectura", "de": "Muse — deine Leseberaterin", "it": "Muse — la tua consulente di lettura", "pt": "Muse — sua conselheira de leitura"],
        "pw.shelf": ["fr": "Jusqu'à 60 scans d'étagère par mois", "en": "Up to 60 bookshelf scans a month", "es": "Hasta 60 escaneos de estantería al mes", "de": "Bis zu 60 Regal-Scans pro Monat", "it": "Fino a 60 scansioni di scaffali al mese", "pt": "Até 60 escaneamentos de estante por mês"],
        "pw.recall": ["fr": "« Où j'en étais ? » : l'histoire sans spoiler", "en": "“Where was I?”: the story, spoiler-free", "es": "«¿Por dónde iba?»: la historia sin spoilers", "de": "„Wo war ich?“: die Geschichte ohne Spoiler", "it": "«Dov'ero rimasto?»: la storia senza spoiler", "pt": "“Onde eu parei?”: a história sem spoilers"],
        "pw.ambience": ["fr": "Ambiances de lecture : feu, café, ruisseau…", "en": "Reading soundscapes: fire, café, stream…", "es": "Ambientes de lectura: fuego, café, arroyo…", "de": "Leseklänge: Kamin, Café, Bach…", "it": "Atmosfere di lettura: camino, caffè, ruscello…", "pt": "Ambientes de leitura: lareira, café, riacho…"],
        "pw.summaries": ["fr": "Résumés de passages et fiches de lecture", "en": "Passage summaries and reading sheets", "es": "Resúmenes de pasajes y fichas de lectura", "de": "Zusammenfassungen und Lesenotizen", "it": "Riassunti dei passaggi e schede di lettura", "pt": "Resumos de trechos e fichas de leitura"],
        "pw.badges": ["fr": "Badges Premium", "en": "Premium badges", "es": "Insignias Premium", "de": "Premium-Badges", "it": "Badge Premium", "pt": "Badges Premium"],
        "pw.flow": ["fr": "Freeze manuel et historique du flow", "en": "Manual freeze and flow history", "es": "Freeze manual e historial del flow", "de": "Manuelles Freeze und Flow-Verlauf", "it": "Freeze manuale e cronologia del flow", "pt": "Freeze manual e histórico do flow"],
        "pw.reactions": ["fr": "Réactions avancées", "en": "Advanced reactions", "es": "Reacciones avanzadas", "de": "Erweiterte Reaktionen", "it": "Reazioni avanzate", "pt": "Reações avançadas"],
        "pw.lists": ["fr": "Listes de lecture illimitées", "en": "Unlimited reading lists", "es": "Listas de lectura ilimitadas", "de": "Unbegrenzte Leselisten", "it": "Liste di lettura illimitate", "pt": "Listas de leitura ilimitadas"],
        "pw.kindle": ["fr": "Sync Kindle automatique", "en": "Automatic Kindle sync", "es": "Sincronización automática con Kindle", "de": "Automatische Kindle-Synchronisierung", "it": "Sincronizzazione Kindle automatica", "pt": "Sincronização automática do Kindle"],
        "pw.themes": ["fr": "Thèmes personnalisés", "en": "Custom themes", "es": "Temas personalizados", "de": "Eigene Designs", "it": "Temi personalizzati", "pt": "Temas personalizados"],
    ]
}
