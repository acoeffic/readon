// ContentView.swift
// Écran principal de l'app Watch LexDay.

import SwiftUI

// MARK: - Couleurs LexDay (miroir du widget iOS)

extension Color {
    static let lexGreen = Color(red: 107/255, green: 152/255, blue: 141/255)
    static let lexGreenDark = Color(red: 80/255, green: 115/255, blue: 106/255)
    static let lexCream = Color(red: 250/255, green: 245/255, blue: 235/255)
}

struct ContentView: View {
    @EnvironmentObject private var session: WatchSessionManager

    private var state: WatchReadingState { session.state }

    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                header
                if state.isReading {
                    progressBar
                }
                controls
                stats
            }
            .padding(.horizontal, 4)
            .padding(.bottom, 8)
        }
    }

    // MARK: - En-tête : couverture + titre + auteur

    private var header: some View {
        HStack(alignment: .top, spacing: 8) {
            cover
            VStack(alignment: .leading, spacing: 2) {
                Text(state.hasBook ? state.bookTitle : LXL10n.t("w.noReading"))
                    .font(.system(size: 14, weight: .semibold, design: .serif))
                    .foregroundColor(.lexGreenDark)
                    .lineLimit(2)
                if !state.bookAuthor.isEmpty {
                    Text(state.bookAuthor)
                        .font(.system(size: 11, design: .serif))
                        .foregroundColor(.lexGreen)
                        .lineLimit(1)
                }
                statusBadge
            }
            Spacer(minLength: 0)
        }
    }

    private var cover: some View {
        Group {
            if let data = state.coverData, let ui = UIImage(data: data) {
                Image(uiImage: ui)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } else {
                ZStack {
                    Color.lexGreen.opacity(0.18)
                    Image(systemName: "book.closed.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.lexGreen.opacity(0.7))
                }
            }
        }
        .frame(width: 42, height: 63)
        .clipShape(RoundedRectangle(cornerRadius: 5))
    }

    @ViewBuilder
    private var statusBadge: some View {
        if state.isReading {
            HStack(spacing: 4) {
                Circle()
                    .fill(state.isPaused ? Color.orange : Color.green)
                    .frame(width: 6, height: 6)
                Text(state.isPaused ? LXL10n.t("w.paused") : LXL10n.t("w.reading"))
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.lexGreen)
            }
            .padding(.top, 2)
        }
    }

    // MARK: - Barre de progression du livre

    private var progressBar: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.lexGreen.opacity(0.2))
                Capsule()
                    .fill(Color.lexGreen)
                    .frame(width: max(0, geo.size.width * state.progressPercent))
            }
        }
        .frame(height: 4)
    }

    // MARK: - Boutons de contrôle

    @ViewBuilder
    private var controls: some View {
        if !state.isReading {
            actionButton(title: LXL10n.t("w.start"),
                         systemImage: "play.fill",
                         tint: .lexGreen) {
                session.send(.start)
            }
            .disabled(!state.hasBook)
        } else {
            HStack(spacing: 8) {
                if state.isPaused {
                    actionButton(title: LXL10n.t("w.resume"),
                                 systemImage: "play.fill",
                                 tint: .lexGreen) {
                        session.send(.resume)
                    }
                } else {
                    actionButton(title: LXL10n.t("w.pause"),
                                 systemImage: "pause.fill",
                                 tint: .orange) {
                        session.send(.pause)
                    }
                }
                actionButton(title: LXL10n.t("w.stop"),
                             systemImage: "stop.fill",
                             tint: .red) {
                    session.send(.stop)
                }
            }
        }
    }

    private func actionButton(title: String,
                              systemImage: String,
                              tint: Color,
                              action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 3) {
                Image(systemName: systemImage)
                    .font(.system(size: 16, weight: .bold))
                Text(title)
                    .font(.system(size: 11, weight: .semibold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
        .foregroundColor(.white)
        .background(tint)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .opacity(session.isSending ? 0.6 : 1.0)
    }

    // MARK: - Stats du jour

    private var stats: some View {
        HStack(spacing: 6) {
            statPill(icon: "clock.fill",
                     value: "\(state.todayMinutes)",
                     label: "min",
                     tint: .lexGreen)
            statPill(icon: "flame.fill",
                     value: "\(state.streak)",
                     label: "flow",
                     tint: .orange)
        }
    }

    private func statPill(icon: String, value: String, label: String, tint: Color) -> some View {
        VStack(spacing: 1) {
            Image(systemName: icon)
                .font(.system(size: 12))
                .foregroundColor(tint)
            Text(value)
                .font(.system(size: 16, weight: .bold, design: .serif))
                .foregroundColor(.lexGreenDark)
            Text(label)
                .font(.system(size: 9))
                .foregroundColor(.lexGreen.opacity(0.8))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 6)
        .background(Color.lexGreen.opacity(0.10))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    ContentView()
        .environmentObject(WatchSessionManager.shared)
}


// MARK: - Localisation native
/// Textes de l'app Apple Watch (cible LexDayWatchApp).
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
        "w.noReading": ["fr": "Aucune lecture", "en": "No reading", "es": "Sin lectura", "de": "Keine Lektüre", "it": "Nessuna lettura", "pt": "Nenhuma leitura"],
        "w.paused": ["fr": "En pause", "en": "Paused", "es": "En pausa", "de": "Pausiert", "it": "In pausa", "pt": "Em pausa"],
        "w.reading": ["fr": "Lecture", "en": "Reading", "es": "Leyendo", "de": "Lesen", "it": "Lettura", "pt": "Lendo"],
        "w.start": ["fr": "Lancer la lecture", "en": "Start reading", "es": "Empezar a leer", "de": "Lesen starten", "it": "Inizia a leggere", "pt": "Começar a ler"],
        "w.resume": ["fr": "Reprendre", "en": "Resume", "es": "Reanudar", "de": "Fortsetzen", "it": "Riprendi", "pt": "Retomar"],
        "w.pause": ["fr": "Pause", "en": "Pause", "es": "Pausa", "de": "Pause", "it": "Pausa", "pt": "Pausar"],
        "w.stop": ["fr": "Arrêter", "en": "Stop", "es": "Detener", "de": "Beenden", "it": "Interrompi", "pt": "Parar"],
    ]
}
