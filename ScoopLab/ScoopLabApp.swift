import OSLog
import SwiftData
import SwiftUI

@main
struct ScoopLabApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    private let sharedModelContainer = ScoopLabApp.makeModelContainer()

    var body: some Scene {
        WindowGroup { RootView() }
            .modelContainer(sharedModelContainer)
    }

    /// Pre-1.0 fallback: if the on-disk store can't be opened (schema changed
    /// without a migration), wipe it and start fresh instead of crashing.
    private static func makeModelContainer() -> ModelContainer {
        let schema = Schema([FavoriteFlavor.self])
        let configuration = ModelConfiguration(schema: schema)
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            Logger(subsystem: "com.scooplab.ScoopLab", category: "storage")
                .error("Resetting unreadable store: \(error)")
            removeStore(at: configuration.url)
        }
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Failed to create ModelContainer after reset: \(error)")
        }
    }

    private static func removeStore(at url: URL) {
        let logger = Logger(subsystem: "com.scooplab.ScoopLab", category: "storage")
        for suffix in ["", "-shm", "-wal"] {
            let file = URL(fileURLWithPath: url.path + suffix)
            guard FileManager.default.fileExists(atPath: file.path) else { continue }
            do {
                try FileManager.default.removeItem(at: file)
            } catch {
                logger.error("Couldn't remove \(file.lastPathComponent): \(error)")
            }
        }
    }
}

final class AppDelegate: NSObject, UIApplicationDelegate {
    /// Set here, not in App.init: touching UIAppearance that early stops the
    /// asset-catalog accent color from reaching the tab bar.
    func application(
        _: UIApplication,
        didFinishLaunchingWithOptions _: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        let largeTitle = UIFontMetrics(forTextStyle: .largeTitle)
        let headline = UIFontMetrics(forTextStyle: .headline)
        let appearance = UINavigationBar.appearance()
        if let fraunces = UIFont(name: AppTheme.FontName.fraunces(.semibold), size: 34) {
            appearance.largeTitleTextAttributes = [.font: largeTitle.scaledFont(for: fraunces)]
        }
        if let fraunces = UIFont(name: AppTheme.FontName.fraunces(.semibold), size: 17) {
            appearance.titleTextAttributes = [.font: headline.scaledFont(for: fraunces)]
        }
        return true
    }
}
