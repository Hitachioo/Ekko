import SwiftUI

@main
struct ProyectoCompletoApp: App {
    @StateObject private var themeManager = ThemeManager.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(themeManager.current.colorScheme)
                .environmentObject(themeManager)
        }
    }
}
