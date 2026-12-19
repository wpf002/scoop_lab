import SwiftUI

struct RootView: View {
    @AppStorage("hasOnboarded") private var hasOnboarded = false
    @AppStorage("appearance") private var appearanceRaw = AppearanceChoice.system.rawValue

    private var preferredScheme: ColorScheme? {
        AppearanceChoice(rawValue: appearanceRaw)?.colorScheme
    }

    var body: some View {
        Group {
            if hasOnboarded { MainTabs() } else { OnboardingView() }
        }
        .preferredColorScheme(preferredScheme)
    }
}

enum AppTab: String {
    case lab, library, favorites, settings
}

private struct MainTabs: View {
    @SceneStorage("selectedTab") private var selectedTab: AppTab = .lab

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack { GeneratorView(onOpenSettings: { selectedTab = .settings }) }
                .tabItem { Label("Lab", systemImage: "testtube.2") }
                .tag(AppTab.lab)
            NavigationStack { LibraryView() }
                .tabItem { Label("Library", systemImage: "books.vertical") }
                .tag(AppTab.library)
            NavigationStack { FavoritesView(onOpenLab: { selectedTab = .lab }) }
                .tabItem { Label("Favorites", systemImage: "heart") }
                .tag(AppTab.favorites)
            NavigationStack { SettingsView() }
                .tabItem { Label("Settings", systemImage: "gear") }
                .tag(AppTab.settings)
        }
    }
}
