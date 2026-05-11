import SwiftUI
import Combine

enum Tab { case home, scan, info, map }

class AppState: ObservableObject {
    static let shared = AppState()
    @Published var selectedTab: Tab = .home
    @Published var recycledKg: Double = 2.3
    @Published var bottleCount: Int = 12
    @Published var deepLinkMaterial: DeepLinkMaterial? = nil

    enum DeepLinkMaterial { case pet, latas }

    @MainActor
    func navigateTo(tab: Tab, material: DeepLinkMaterial? = nil) {
        deepLinkMaterial = nil
        selectedTab = tab
        if let material {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                self.deepLinkMaterial = material
            }
        }
    }
}

struct ContentView: View {
    @StateObject private var appState = AppState.shared
    @StateObject private var languageManager = LanguageManager.shared

    var body: some View {
        let _ = languageManager.currentLanguage 
        TabView(selection: $appState.selectedTab) {
            HomeView()
                .tabItem { Label(L("tab_home"), systemImage: "house.fill") }
                .tag(Tab.home)

            ScanView()
                .tabItem { Label(L("tab_scan"), systemImage: "camera.viewfinder") }
                .tag(Tab.scan)

            InfoView()
                .tabItem { Label(L("tab_info"), systemImage: "magnifyingglass") }
                .tag(Tab.info)

            MapView()
                .tabItem { Label(L("tab_map"), systemImage: "location") }
                .tag(Tab.map)
        }
        .accentColor(EKKOColors.primary)
        .environmentObject(appState)
        .environmentObject(languageManager)
    }
}

#Preview { ContentView() }
