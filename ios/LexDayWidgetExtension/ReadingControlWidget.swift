// ReadingControlWidget.swift
// Bouton « Commencer à lire » pour le Centre de contrôle, l'écran verrouillé
// (remplace la lampe torche / l'appareil photo) et le Bouton Action (iOS 18+).
// Exécute StartReadingIntent (voir Runner/ReadingSessionIntents.swift, compilé
// aussi dans cette extension).

import AppIntents
import SwiftUI
import WidgetKit

@available(iOS 18.0, *)
struct StartReadingControl: ControlWidget {
    static let kind = "fr.lexday.app.control.startReading"

    var body: some ControlWidgetConfiguration {
        StaticControlConfiguration(kind: Self.kind) {
            ControlWidgetButton(action: StartReadingIntent()) {
                Label("Lire", systemImage: "book.fill")
            }
        }
        .displayName("Commencer à lire")
        .description("Démarre une session sur ton livre en cours.")
    }
}
