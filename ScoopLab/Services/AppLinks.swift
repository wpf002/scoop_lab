import Foundation

enum AppLinks {
    static let privacyPolicy = URL(string: "https://scooplab.app/privacy")!
    static let terms = URL(string: "https://scooplab.app/terms")!
    static let supportEmail = "support@scooplab.app"
    static let support = URL(string: "mailto:\(supportEmail)?subject=Scoop%20Lab%20Support")!
    static let anthropicConsole = URL(string: "https://console.anthropic.com")!
}
