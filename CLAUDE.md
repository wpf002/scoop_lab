# ScoopLab — Agent Brief

Native iOS app, SwiftUI, iOS 17+, Swift 5.10, zero third-party SPM deps.
Owner: Will (Foti Ventures LLC). Target: paid-upfront $2.99 on the App Store.

## Non-negotiables

- Zero third-party Swift packages. Everything from the SDK.
- No code touches `ScoopLab.xcodeproj/project.pbxproj` by hand. New files are
  auto-discovered via `PBXFileSystemSynchronizedRootGroup`. Just create the
  `.swift` file under `ScoopLab/<folder>/` and it builds.
- API key only ever lives in Keychain (`KeychainService`). Never UserDefaults,
  never a plist, never printed to a log.
- Strict concurrency is on. `@MainActor` any view-model that touches UI.
- SwiftData `FavoriteFlavor` model is persisted — any schema change needs a
  migration or a wipe-on-launch fallback for pre-1.0.

## Features that must stay (App Store Guideline 4.2 defense)

1. SwiftData favorites
2. AI Lab generation
3. PNG share cards
4. Library search/filter
5. Settings + theming
6. Onboarding

## Workflow

- Branch per feature: `feat/<name>`, `fix/<name>`, `chore/<name>`.
- Before every PR: `/ship-check` must pass.
- CI at `.github/workflows/ci.yml` runs build + tests + SwiftFormat lint.

## Build/run cheatsheet

```
xcodebuild build -scheme ScoopLab -destination 'platform=iOS Simulator,name=iPhone 17,OS=latest'
xcodebuild test  -scheme ScoopLab -destination 'platform=iOS Simulator,name=iPhone 17,OS=latest'
open ScoopLab.xcodeproj    # for SwiftUI Previews, debugging, signing
```

## Visual verification

Xcode 26.3's Claude integration can capture SwiftUI Previews. For agent work
done from this CLI, verify visual changes by:

1. Running the app in simulator
2. `xcrun simctl io booted screenshot /tmp/shot.png`
3. Reading that PNG back

## File map (all auto-discovered)

```
ScoopLab/
  Models/         Flavor, FlavorPalette, FavoriteFlavor, CuratedDeck, AppearanceChoice
  Data/           CuratedFlavors (30 launch flavors)
  Services/       FlavorGeneratorService, FavoritesStore, KeychainService,
                  ShareImageRenderer, AppLinks
  Theme/          AppTheme, Color+Hex
  Views/
    Generator/    GeneratorView, ConeView, FlavorCardView, ShareCardCanvas
    Library/      LibraryView, FlavorRowView, FlavorDetailView
    Favorites/    FavoritesView
    Settings/     SettingsView
    Onboarding/   OnboardingView
    Common/       TagChip, FlowLayout, Haptics
  Resources/      Assets.xcassets, Info.plist, Fonts/
```

## Current state

- Builds with zero warnings; 23 Swift Testing tests pass; SwiftFormat lint clean.
- Fraunces + DM Sans bundled. Use `AppTheme.display`/`AppTheme.body`; DM Sans
  instances register as `DMSans-9ptRegular_<Weight>` (see `AppTheme.FontName`).
- App icon and launch logo are drawn by `tools/render_app_icon.swift`.
- Don't touch `UIAppearance` in `App.init`: it stops the accent color reaching
  the tab bar. Nav bar fonts are set in `AppDelegate`.
- Apple Developer team ID not yet set in build settings.
- Privacy and terms drafts live in `docs/`; not yet hosted at scooplab.app.

## v1 ship list

See `.claude/backlog.md`.
