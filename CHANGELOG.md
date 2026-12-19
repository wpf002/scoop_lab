# Changelog

All notable changes documented here. Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added
- Fraunces + DM Sans bundled and wired through `AppTheme`, including nav bar titles
- App icon and launch screen drawn from the cone geometry (`tools/render_app_icon.swift`)
- StoreKit review prompt after the 5th saved favorite; Rate and Contact Support rows in Settings
- Haptics and a press pulse on the favorite toggle
- VoiceOver labels and Dynamic Type on the Lab, card and Settings screens; Reduce Motion honored
- Cone illustration and Open the Lab action on the empty Favorites screen
- Generator tests with a mocked `URLSession`: 429, 401, 5xx, timeout, offline, refusal, bad palette
- Privacy policy and terms drafts in `docs/`

### Changed
- AI Lab model is `claude-opus-5-5`; distinct errors for invalid key, timeout and offline
- Favorites logic moved into `FavoritesStore`; persistence errors surface instead of being dropped
- Keychain item uses `AfterFirstUnlockThisDeviceOnly`
- Share cards render at 1080 × 1920 instead of 2700 × 4800
- Warm-tinted page and card surfaces; AI tag uses the lab green instead of purple

### Fixed
- Build failure: synchronized group copied `Info.plist` into the bundle
- Curated mode showed "reset below" with no reset control; tapping now reshuffles
- Settings key state didn't refresh after save or clear
- Corrupt SwiftData store no longer crashes launch (wipe-and-retry before 1.0)

### Initial scaffold
- Initial scaffold: native SwiftUI app with 4 tabs (Lab, Library, Favorites, Settings)
- 30 hand-curated experimental ice-cream flavors ported from the original web prototype
- AI Lab tab using bring-your-own-key Anthropic API integration
- SwiftData persistence for favorites
- 9:16 share-card image rendering via `ImageRenderer`
- Three-page first-launch onboarding
- Light / dark / system theme override
- iOS Keychain storage for the API key
- Swift Testing unit test suite
- GitHub Actions CI: build, test, SwiftFormat lint
- CLAUDE.md agent brief + `.claude/` commands and hooks for Claude Code
- Rate-limit handling (HTTP 429) and 30s timeout on AI generation

## [0.1.0] — TBD

First TestFlight build.
