// LexDayShortcuts.swift
// Expose StartReadingIntent / StopReadingIntent à Siri, à Raccourcis et au
// choix « Bouton Action ». Target : Runner UNIQUEMENT (un seul
// AppShortcutsProvider par app — ne pas l'ajouter à l'extension widget).
// Chaque phrase DOIT contenir le nom de l'app.

import AppIntents

@available(iOS 17.0, *)
struct LexDayShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: StartReadingIntent(),
            phrases: [
                "Commencer à lire avec \(.applicationName)",
                "Je commence à lire avec \(.applicationName)",
                "Lancer une lecture avec \(.applicationName)",
                "Start reading with \(.applicationName)",
                "Empezar a leer con \(.applicationName)",
                "Voy a leer con \(.applicationName)",
                "Lesen starten mit \(.applicationName)",
                "Inizia a leggere con \(.applicationName)",
                "Começar a ler com \(.applicationName)",
            ],
            shortTitle: "Commencer à lire",
            systemImageName: "book.fill"
        )
        AppShortcut(
            intent: StopReadingIntent(),
            phrases: [
                "Terminer la lecture avec \(.applicationName)",
                "J'arrête de lire avec \(.applicationName)",
                "Stop reading with \(.applicationName)",
                "Terminar de leer con \(.applicationName)",
                "Lesen beenden mit \(.applicationName)",
                "Termina la lettura con \(.applicationName)",
                "Terminar a leitura com \(.applicationName)",
            ],
            shortTitle: "Terminer la lecture",
            systemImageName: "book.closed.fill"
        )
    }
}
