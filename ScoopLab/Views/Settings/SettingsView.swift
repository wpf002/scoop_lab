import StoreKit
import SwiftUI

struct SettingsView: View {
    @AppStorage("appearance") private var appearanceRaw = AppearanceChoice.system.rawValue
    @Environment(\.requestReview) private var requestReview
    @State private var apiKeyDraft = ""
    @State private var hasStoredKey = KeychainService.read() != nil
    @State private var keyStatus: KeyStatus?

    private enum KeyStatus: Equatable {
        case saved, cleared
        case failed(String)
    }

    private var trimmedDraft: String {
        apiKeyDraft.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var body: some View {
        Form {
            apiKeySection

            Section("Appearance") {
                Picker("Theme", selection: $appearanceRaw) {
                    ForEach(AppearanceChoice.allCases) { choice in
                        Text(choice.rawValue).tag(choice.rawValue)
                    }
                }
            }

            Section("Support") {
                Button("Rate Scoop Lab") { requestReview() }
                Link("Contact Support", destination: AppLinks.support)
            }

            Section("About") {
                LabeledContent("Version", value: Bundle.main.appVersion)
                LabeledContent("Build", value: Bundle.main.appBuild)
                Link("Privacy Policy", destination: AppLinks.privacyPolicy)
                Link("Terms of Use", destination: AppLinks.terms)
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.pageBackground.ignoresSafeArea())
        .navigationTitle("Settings")
    }

    private var apiKeySection: some View {
        Section {
            if hasStoredKey {
                LabeledContent("Anthropic Key") {
                    Label("Saved", systemImage: "checkmark.seal.fill")
                        .foregroundStyle(AppTheme.labTint)
                }
            }
            SecureField(hasStoredKey ? "Replace key" : "sk-ant-…", text: $apiKeyDraft)
                .textContentType(.password)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .font(AppTheme.body(size: 15))
                .accessibilityLabel("Anthropic API Key")
            Button("Save Key", action: saveKey)
                .disabled(trimmedDraft.isEmpty)
            if hasStoredKey {
                Button("Remove Key", role: .destructive, action: clearKey)
            } else {
                Link("Get a Key", destination: AppLinks.anthropicConsole)
            }
            if let keyStatus { statusText(keyStatus) }
        } header: {
            Text("AI Lab")
        } footer: {
            Text("Stored in the iOS Keychain. Sent only to Anthropic.")
        }
    }

    @ViewBuilder
    private func statusText(_ status: KeyStatus) -> some View {
        switch status {
        case .saved:
            Text("Key saved.").foregroundStyle(AppTheme.labTint)
        case .cleared:
            Text("Key removed.").foregroundStyle(.secondary)
        case let .failed(message):
            Text(message).foregroundStyle(.red)
        }
    }

    private func saveKey() {
        do {
            try KeychainService.save(trimmedDraft)
            apiKeyDraft = ""
            hasStoredKey = true
            keyStatus = .saved
            Haptics.success()
        } catch {
            keyStatus = .failed("Couldn't save to the Keychain. Restart the app and try again.")
            Haptics.error()
        }
    }

    private func clearKey() {
        do {
            try KeychainService.delete()
            hasStoredKey = false
            keyStatus = .cleared
        } catch {
            keyStatus = .failed("Couldn't remove the key. Try again.")
        }
    }
}

extension Bundle {
    var appVersion: String { infoDictionary?["CFBundleShortVersionString"] as? String ?? "—" }
    var appBuild: String { infoDictionary?["CFBundleVersion"] as? String ?? "—" }
}
