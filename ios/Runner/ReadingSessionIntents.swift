// ReadingSessionIntents.swift
// Démarrer / terminer une lecture SANS passer par l'interface de l'app :
// bouton Action, Siri, app Raccourcis, Centre de contrôle, bouton du widget.
//
// Principe : on ne réécrit PAS la logique de session. Les intents poussent
// une commande `start` / `stop` dans la même file App Group que celle de
// l'Apple Watch (clé `watchPendingCommands`, voir WatchConnectivityManager).
// `WatchControlService` (Dart) la dépile et pilote ReadingSessionService :
//   - start : livre en cours, dernière page connue, Live Activity ;
//   - stop  : enregistre la session, puis le brouillon de rattrapage de la
//             page de fin est proposé à l'ouverture de l'app.
//
// `openAppWhenRun = true` : l'app passe au premier plan, ce qui garantit que
// le moteur Flutter tourne et que la Live Activity peut démarrer (ActivityKit
// l'exige au premier plan). Passer à `false` = « zéro écran » : à tester sur
// appareil avant (le moteur Flutter démarre-t-il ? la commande est périmée
// après 90 s dans la file).
//
// IMPORTANT — target membership : ce fichier est compilé dans le target
// Runner ET dans LexDayWidgetExtensionExtension (le Centre de contrôle et le
// widget d'accueil référencent ces intents). Il ne doit donc dépendre d'aucun
// type propre à l'app (pas de WatchConnectivityManager) : il écrit directement
// dans l'App Group. Le provider Siri (AppShortcutsProvider) est dans
// LexDayShortcuts.swift, Runner uniquement.

import AppIntents
import Foundation

/// Écriture dans la file de commandes partagée (App Group). Utilisable depuis
/// l'app comme depuis l'extension widget.
enum ReadingSessionCommandQueue {
    static let appGroupId = "group.fr.lexday.app"
    /// Même clé que WatchConnectivityManager.queueKey.
    static let queueKey = "watchPendingCommands"
    /// Postée dans le process courant ; l'AppDelegate la relaie à Flutter
    /// (sans effet si perform() tourne dans l'extension : l'app, ouverte par
    /// `openAppWhenRun`, dépile la file au premier plan).
    static let relayNotification = Notification.Name("LexDayReadingCommandEnqueued")

    static func enqueue(_ command: String) {
        guard let d = UserDefaults(suiteName: appGroupId) else { return }
        var queue = d.array(forKey: queueKey) as? [[String: Any]] ?? []
        queue.append([
            "command": command,
            "sessionId": "",
            "timestamp": Date().timeIntervalSince1970,
            "id": UUID().uuidString,
        ])
        d.set(queue, forKey: queueKey)
        NotificationCenter.default.post(name: relayNotification, object: nil)
    }
}

@available(iOS 17.0, *)
struct StartReadingIntent: AppIntent {
    static var title: LocalizedStringResource = "Commencer à lire"
    static var description = IntentDescription(
        "Démarre une session de lecture sur ton livre en cours."
    )
    static var openAppWhenRun: Bool = true

    func perform() async throws -> some IntentResult {
        ReadingSessionCommandQueue.enqueue("start")
        return .result()
    }
}

@available(iOS 17.0, *)
struct StopReadingIntent: AppIntent {
    static var title: LocalizedStringResource = "Terminer la lecture"
    static var description = IntentDescription(
        "Termine la session de lecture en cours et l'enregistre."
    )
    static var openAppWhenRun: Bool = true

    func perform() async throws -> some IntentResult {
        ReadingSessionCommandQueue.enqueue("stop")
        return .result()
    }
}
