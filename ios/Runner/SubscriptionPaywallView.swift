// SubscriptionPaywallView.swift
// Paywall natif Apple (SwiftUI + StoreKit 2) conforme aux directives App Store :
// titre, durée, prix avec unité, mention renouvellement auto, liens Terms/Privacy.
//
// Les entitlements restent synchronisés par RevenueCat en "observer mode" :
// le SDK RC détecte automatiquement les transactions StoreKit 2 et met à jour
// l'état de l'utilisateur côté Supabase via le webhook RevenueCat.

import SwiftUI
import StoreKit

@available(iOS 17.0, *)
struct SubscriptionPaywallView: View {
    let productIDs: [String]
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

                    FeatureBullets()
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
            .onInAppPurchaseCompletion { _, result in
                if case .success(.success) = result {
                    // Donne une poignée de ms à RevenueCat pour synchroniser
                    // l'entitlement avant de fermer le paywall.
                    try? await Task.sleep(nanoseconds: 400_000_000)
                    await MainActor.run { onClose() }
                }
            }
        }
    }
}

@available(iOS 17.0, *)
private struct FeatureBullets: View {
    private let sageGreen = Color(red: 107/255, green: 152/255, blue: 141/255)

    private let items: [(String, String)] = [
        ("chart.bar.fill", LXL10n.t("pw.stats")),
        ("sparkles", LXL10n.t("pw.muse")),
        ("infinity", LXL10n.t("pw.lists")),
        ("arrow.triangle.2.circlepath", LXL10n.t("pw.kindle")),
        ("paintpalette.fill", LXL10n.t("pw.themes")),
    ]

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
        "pw.stats": ["fr": "Statistiques avancées", "en": "Advanced statistics", "es": "Estadísticas avanzadas", "de": "Erweiterte Statistiken", "it": "Statistiche avanzate", "pt": "Estatísticas avançadas"],
        "pw.muse": ["fr": "Muse — conseillère de lecture", "en": "Muse — your reading advisor", "es": "Muse — tu asesora de lectura", "de": "Muse — deine Leseberaterin", "it": "Muse — la tua consulente di lettura", "pt": "Muse — sua conselheira de leitura"],
        "pw.lists": ["fr": "Listes de lecture illimitées", "en": "Unlimited reading lists", "es": "Listas de lectura ilimitadas", "de": "Unbegrenzte Leselisten", "it": "Liste di lettura illimitate", "pt": "Listas de leitura ilimitadas"],
        "pw.kindle": ["fr": "Sync Kindle automatique", "en": "Automatic Kindle sync", "es": "Sincronización automática con Kindle", "de": "Automatische Kindle-Synchronisierung", "it": "Sincronizzazione Kindle automatica", "pt": "Sincronização automática do Kindle"],
        "pw.themes": ["fr": "Thèmes personnalisés", "en": "Custom themes", "es": "Temas personalizados", "de": "Eigene Designs", "it": "Temi personalizzati", "pt": "Temas personalizados"],
    ]
}
