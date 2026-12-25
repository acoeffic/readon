import WidgetKit
import SwiftUI
import AppIntents

// MARK: - Data Model

struct LexDayEntry: TimelineEntry {
    let date: Date
    let currentBook: String
    let currentAuthor: String
    let coverUrl: String
    let coverImage: UIImage?
    let todayMinutes: Int
    let streak: Int
    let progressPercent: Double
}

// MARK: - Provider

struct Provider: TimelineProvider {
    let appGroup = "group.fr.lexday.app"

    func placeholder(in context: Context) -> LexDayEntry {
        LexDayEntry(date: Date(), currentBook: "Le Petit Prince",
                    currentAuthor: "Saint-Exupéry", coverUrl: "",
                    coverImage: nil,
                    todayMinutes: 32, streak: 7, progressPercent: 0.65)
    }

    func getSnapshot(in context: Context, completion: @escaping (LexDayEntry) -> Void) {
        completion(buildEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LexDayEntry>) -> Void) {
        let entry = buildEntry()
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 1, to: Date())!
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }

    private func buildEntry() -> LexDayEntry {
        let defaults = UserDefaults(suiteName: appGroup)
        let base64 = defaults?.string(forKey: "coverBase64") ?? ""
        var image: UIImage? = nil
        if !base64.isEmpty, let data = Data(base64Encoded: base64) {
            image = UIImage(data: data)
        }
        return LexDayEntry(
            date: Date(),
            currentBook: defaults?.string(forKey: "currentBook") ?? "Aucun livre",
            currentAuthor: defaults?.string(forKey: "currentAuthor") ?? "",
            coverUrl: defaults?.string(forKey: "coverUrl") ?? "",
            coverImage: image,
            todayMinutes: defaults?.integer(forKey: "todayMinutes") ?? 0,
            streak: defaults?.integer(forKey: "streak") ?? 0,
            progressPercent: defaults?.object(forKey: "progressPercent") as? Double ?? -1.0
        )
    }
}

// MARK: - Colors

extension Color {
    static let lexstaGreen = Color(red: 107/255, green: 152/255, blue: 141/255)
    static let lexstaCream = Color(red: 250/255, green: 245/255, blue: 235/255)
    static let lexstaGreenDark = Color(red: 80/255, green: 115/255, blue: 106/255)
}

// MARK: - Book Cover View

struct BookCoverView: View {
    let image: UIImage?
    let width: CGFloat
    let height: CGFloat

    var body: some View {
        Group {
            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } else {
                placeholder
            }
        }
        .frame(width: width, height: height)
        .clipShape(RoundedRectangle(cornerRadius: 4))
        .shadow(color: .black.opacity(0.15), radius: 2, x: 0, y: 1)
    }

    private var placeholder: some View {
        ZStack {
            Color.lexstaGreen.opacity(0.15)
            Image(systemName: "book.closed.fill")
                .font(.system(size: 24))
                .foregroundColor(.lexstaGreen.opacity(0.6))
        }
    }
}

// MARK: - Bouton « Commencer à lire »

/// Démarre une session sur le livre en cours sans naviguer dans l'app
/// (StartReadingIntent, partagé avec le Centre de contrôle / Siri). Le reste
/// du widget garde son `widgetURL` (ouverture sur le livre en cours).
struct StartReadingButton: View {
    let size: CGFloat

    var body: some View {
        Button(intent: StartReadingIntent()) {
            Image(systemName: "play.circle.fill")
                .font(.system(size: size))
                .foregroundColor(.lexstaGreen)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Small Widget

struct SmallWidgetView: View {
    let entry: LexDayEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .top, spacing: 8) {
                BookCoverView(image: entry.coverImage, width: 36, height: 54)
                VStack(alignment: .leading, spacing: 2) {
                    Text(entry.currentBook)
                        .font(.system(size: 11, weight: .semibold, design: .serif))
                        .foregroundColor(.lexstaGreenDark)
                        .lineLimit(2)
                    Text(entry.currentAuthor)
                        .font(.system(size: 9, design: .serif))
                        .foregroundColor(.lexstaGreen)
                        .lineLimit(1)
                }
                Spacer(minLength: 0)
                StartReadingButton(size: 22)
            }
            Spacer(minLength: 0)
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.lexstaGreen.opacity(0.2))
                        .frame(height: 3)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.lexstaGreen)
                        .frame(width: geo.size.width * max(0, entry.progressPercent), height: 3)
                }
            }
            .frame(height: 3)
            HStack(spacing: 6) {
                HStack(spacing: 2) {
                    Image(systemName: "clock.fill")
                        .font(.system(size: 8))
                    Text("\(entry.todayMinutes) min")
                        .font(.system(size: 9, weight: .medium))
                }
                .foregroundColor(.lexstaGreen)
                Spacer(minLength: 0)
                HStack(spacing: 2) {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 8))
                        .foregroundColor(.orange)
                    Text("\(entry.streak)")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundColor(.lexstaGreenDark)
                }
            }
        }
    }
}

// MARK: - Medium Widget

struct MediumWidgetView: View {
    let entry: LexDayEntry

    var body: some View {
        HStack(spacing: 12) {
            BookCoverView(image: entry.coverImage, width: 70, height: 105)

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 0) {
                    Text(LXL10n.t("w.inProgress"))
                        .font(.system(size: 8, weight: .bold))
                        .foregroundColor(.lexstaGreen.opacity(0.7))
                        .tracking(1.2)
                    Spacer(minLength: 0)
                    StartReadingButton(size: 24)
                }
                Text(entry.currentBook)
                    .font(.system(size: 13, weight: .semibold, design: .serif))
                    .foregroundColor(.lexstaGreenDark)
                    .lineLimit(2)
                Text(entry.currentAuthor)
                    .font(.system(size: 10, design: .serif))
                    .foregroundColor(.lexstaGreen)
                    .lineLimit(1)
                Spacer(minLength: 0)
                if entry.progressPercent >= 0 {
                    Text("\(Int(entry.progressPercent * 100))%")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(.lexstaGreen)
                }
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color.lexstaGreen.opacity(0.2))
                            .frame(height: 4)
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color.lexstaGreen)
                            .frame(width: geo.size.width * max(0, entry.progressPercent), height: 4)
                    }
                }
                .frame(height: 4)
            }

            VStack(spacing: 8) {
                VStack(spacing: 1) {
                    Image(systemName: "clock.fill")
                        .font(.system(size: 13))
                        .foregroundColor(.lexstaGreen)
                    Text("\(entry.todayMinutes)")
                        .font(.system(size: 17, weight: .bold, design: .serif))
                        .foregroundColor(.lexstaGreenDark)
                    Text(LXL10n.t("w.minToday"))
                        .font(.system(size: 8))
                        .foregroundColor(.lexstaGreen.opacity(0.8))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                }
                VStack(spacing: 1) {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 13))
                        .foregroundColor(.orange)
                    Text("\(entry.streak)")
                        .font(.system(size: 17, weight: .bold, design: .serif))
                        .foregroundColor(.lexstaGreenDark)
                    Text(LXL10n.t("w.flowDays"))
                        .font(.system(size: 8))
                        .foregroundColor(.lexstaGreen.opacity(0.8))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                }
            }
            .frame(width: 60)
        }
    }
}

// MARK: - Entry View & Widget

struct LexDayWidgetEntryView: View {
    @Environment(\.widgetFamily) var family
    let entry: LexDayEntry

    var body: some View {
        switch family {
        case .systemSmall:
            SmallWidgetView(entry: entry)
                .widgetURL(URL(string: "lexday://start-session"))
        default:
            MediumWidgetView(entry: entry)
                .widgetURL(URL(string: "lexday://start-session"))
        }
    }
}


struct LexDayWidget: Widget {
    let kind: String = "LexDayWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            LexDayWidgetEntryView(entry: entry)
                .containerBackground(Color.lexstaCream, for: .widget)
        }
        .configurationDisplayName("LexDay")
        .description(LXL10n.t("w.desc"))
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}


// MARK: - Localisation native
/// Textes du widget et de la Live Activity (cible LexDayWidgetExtension).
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
        "w.inProgress": ["fr": "EN COURS", "en": "READING", "es": "LEYENDO", "de": "LIEST GERADE", "it": "IN LETTURA", "pt": "LENDO"],
        "w.minToday": ["fr": "min aujourd'hui", "en": "min today", "es": "min hoy", "de": "Min. heute", "it": "min oggi", "pt": "min hoje"],
        "w.flowDays": ["fr": "jours de flow", "en": "flow days", "es": "días de flow", "de": "Flow-Tage", "it": "giorni di flow", "pt": "dias de flow"],
        "w.desc": ["fr": "Votre lecture en cours et vos stats du jour.", "en": "Your current read and today's stats.", "es": "Tu lectura en curso y tus estadísticas del día.", "de": "Dein aktuelles Buch und deine Tagesstatistiken.", "it": "La tua lettura in corso e le statistiche di oggi.", "pt": "Sua leitura atual e as estatísticas de hoje."],
        "la.reading": ["fr": "Lecture", "en": "Reading", "es": "Lectura", "de": "Lesen", "it": "Lettura", "pt": "Leitura"],
        "la.pausedCaps": ["fr": "LECTURE EN PAUSE", "en": "READING PAUSED", "es": "LECTURA EN PAUSA", "de": "LESEN PAUSIERT", "it": "LETTURA IN PAUSA", "pt": "LEITURA EM PAUSA"],
        "la.runningCaps": ["fr": "LECTURE EN COURS", "en": "READING IN PROGRESS", "es": "LECTURA EN CURSO", "de": "LESEN LÄUFT", "it": "LETTURA IN CORSO", "pt": "LEITURA EM ANDAMENTO"],
        "la.paused": ["fr": "En pause", "en": "Paused", "es": "En pausa", "de": "Pausiert", "it": "In pausa", "pt": "Em pausa"],
        "la.running": ["fr": "En cours", "en": "In progress", "es": "En curso", "de": "Läuft", "it": "In corso", "pt": "Em andamento"],
    ]
}
