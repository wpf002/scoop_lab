import SwiftUI

struct GeneratorView: View {
    enum Mode: String, CaseIterable, Identifiable {
        case curated = "Curated"
        case ai = "AI Lab"
        var id: String { rawValue }
    }

    var onOpenSettings: () -> Void = {}

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @SceneStorage("generatorMode") private var mode: Mode = .curated
    @State private var deck = CuratedDeck(count: CuratedFlavors.all.count)
    @State private var current: Flavor?
    @State private var isPressed = false
    @State private var seedText = ""
    @State private var isGenerating = false
    @State private var generationError: String?
    @State private var showKeyPrompt = false

    private let generator = FlavorGeneratorService()

    var body: some View {
        ScrollView {
            VStack(spacing: AppTheme.spacing5) {
                modePicker
                if mode == .curated { curatedCounter }
                if mode == .ai { aiSeedField }
                cone
                if let current { card(for: current) }
                if let generationError { errorBanner(generationError) }
            }
            .padding(.horizontal, AppTheme.spacing4)
            .padding(.bottom, AppTheme.spacing7)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(AppTheme.pageBackground.ignoresSafeArea())
        .navigationTitle("Scoop Lab")
        .onChange(of: mode) { _, _ in generationError = nil }
        .alert("Add an API Key", isPresented: $showKeyPrompt) {
            Button("Open Settings") { onOpenSettings() }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("The AI Lab needs your Anthropic API key.")
        }
    }

    private var modePicker: some View {
        Picker("Mode", selection: $mode) {
            ForEach(Mode.allCases) { mode in Text(mode.rawValue).tag(mode) }
        }
        .pickerStyle(.segmented)
        .padding(.top, AppTheme.spacing3)
    }

    private var curatedCounter: some View {
        VStack(spacing: AppTheme.spacing2) {
            Text("\(deck.revealedCount) of \(deck.count) Revealed")
                .font(AppTheme.body(size: 12, weight: .medium, relativeTo: .caption))
                .monospacedDigit()
                .foregroundStyle(.secondary)
            ProgressView(value: Double(deck.revealedCount), total: Double(deck.count))
                .tint(current?.palette.scoopBottom.darkColor ?? .accentColor)
                .accessibilityLabel("Flavors revealed")
                .accessibilityValue("\(deck.revealedCount) of \(deck.count)")
        }
    }

    private var aiSeedField: some View {
        VStack(alignment: .leading, spacing: AppTheme.spacing2) {
            Text("Direction")
                .font(AppTheme.body(size: 12, weight: .semibold, relativeTo: .caption))
                .foregroundStyle(.secondary)
            TextField("savory and Japanese", text: $seedText, axis: .vertical)
                .lineLimit(1 ... 3)
                .textFieldStyle(.roundedBorder)
                .font(AppTheme.body(size: 15))
                .submitLabel(.done)
                .accessibilityLabel("Direction")
                .accessibilityHint("Optional. Steers what the AI Lab invents.")
        }
    }

    private var cone: some View {
        Button(action: tap) {
            VStack(spacing: AppTheme.spacing3) {
                ConeView(
                    palette: current?.palette ?? CuratedFlavors.all[0].palette,
                    isPressed: isPressed
                )
                .frame(maxWidth: 220, maxHeight: 300)
                .frame(maxWidth: .infinity)
                .animation(reduceMotion ? nil : .easeInOut(duration: 0.45), value: current?.id)

                if isGenerating {
                    HStack(spacing: AppTheme.spacing2) {
                        ProgressView().controlSize(.small)
                        Text("Inventing…")
                            .font(AppTheme.body(size: 13, weight: .medium, relativeTo: .footnote))
                            .foregroundStyle(.secondary)
                    }
                } else {
                    Text(hintText)
                        .font(AppTheme.body(size: 13, weight: .medium, relativeTo: .footnote))
                        .foregroundStyle(.secondary)
                }
            }
        }
        .buttonStyle(.plain)
        .disabled(isGenerating)
        .accessibilityLabel(mode == .curated ? "Reveal a Flavor" : "Invent a Flavor")
        .accessibilityHint(hintText)
    }

    private var hintText: String {
        switch mode {
        case .curated:
            if deck.revealedCount == 0 { return "Tap the cone" }
            if deck.isExhausted { return "All revealed. Tap to reshuffle." }
            return "\(deck.remaining) left"
        case .ai:
            return "Tap to invent"
        }
    }

    private func card(for flavor: Flavor) -> some View {
        FlavorCardView(flavor: flavor, ordinal: mode == .curated ? deck.revealedCount : nil)
            .transition(
                reduceMotion
                    ? .opacity
                    : .asymmetric(
                        insertion: .scale(scale: 0.92).combined(with: .opacity),
                        removal: .opacity
                    )
            )
            .id(flavor.id)
    }

    private func errorBanner(_ message: String) -> some View {
        HStack(alignment: .top, spacing: AppTheme.spacing2) {
            Image(systemName: "exclamationmark.triangle.fill")
                .accessibilityHidden(true)
            Text(message)
                .font(AppTheme.body(size: 13, relativeTo: .footnote))
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .foregroundStyle(Color(hex: "#8a4b00"))
        .padding(AppTheme.spacing3)
        .background(
            RoundedRectangle(cornerRadius: AppTheme.radiusM)
                .fill(Color.orange.opacity(0.14))
        )
        .accessibilityElement(children: .combine)
    }

    private func tap() {
        Haptics.tap()
        pressCone()
        switch mode {
        case .curated: revealCurated()
        case .ai: Task { await revealAI() }
        }
    }

    private func pressCone() {
        guard !reduceMotion else { return }
        withAnimation(.easeOut(duration: 0.18)) {
            isPressed = true
        } completion: {
            isPressed = false
        }
    }

    private func revealCurated() {
        let index = deck.next()
        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.4)) {
            current = CuratedFlavors.all[index]
        }
    }

    private func revealAI() async {
        generationError = nil
        guard KeychainService.read() != nil else {
            showKeyPrompt = true
            return
        }
        isGenerating = true
        defer { isGenerating = false }
        do {
            let flavor = try await generator.generate(seed: seedText)
            withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.4)) { current = flavor }
            Haptics.success()
        } catch {
            generationError = (error as? LocalizedError)?.errorDescription
                ?? "Something went wrong. Try again."
            Haptics.error()
        }
    }
}
