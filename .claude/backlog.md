# ScoopLab v1 backlog

Grouped by phase. Pick top of each phase.

## P0 — Ship blockers

- [ ] Set DEVELOPMENT_TEAM in project.pbxproj to real team ID (do this in Xcode UI, not by hand).
- [x] Replace placeholder AppIcon.png with real 1024×1024 designed icon.
- [x] Add a proper LaunchScreen (right now Info.plist has an empty `UILaunchScreen` dict).
- [ ] Host `docs/privacy.md` at scooplab.app/privacy (draft written; SettingsView links there).
- [ ] Host `docs/terms.md` at scooplab.app/terms (draft written; SettingsView links there).
- [ ] Create the support@scooplab.app mailbox (Settings → Contact Support).
- [ ] Verify Keychain round-trip on a real device (not just simulator).
- [x] Add StoreKit "Rate this app" prompt after 5th favorite saved.

## P1 — Polish before TestFlight

- [x] Install Fraunces + DM Sans; add to Info.plist `UIAppFonts`; verify all AppTheme.display/body calls render.
- [x] Add haptics on favorite toggle (currently only on cone tap).
- [x] Empty-state illustration in FavoritesView (not just SF Symbol).
- [x] Settings → "Rate on App Store" row (SKStoreReviewController).
- [x] Settings → "Contact Support" mailto row.
- [x] Accessibility pass: VoiceOver labels on ConeView, dynamic type on FlavorCardView.
- [x] Add a test that mocks URLSession to return 429 and asserts the rate-limited error case fires.
- [x] Verify timeout on generator request works when the network stalls.

## P2 — Post-launch

- [ ] iCloud sync for favorites (CKSyncEngine).
- [ ] Recipe PDF export.
- [ ] "Shuffle" button that re-rolls the current flavor in AI mode with same seed.
- [ ] Share card variants (square for IG post, 4:5 for feed).
- [ ] Localized strings — currently English-only hardcoded.
- [ ] Widget: daily flavor on home screen.
- [ ] iPad: NavigationSplitView.

## Backend evolution (defer until proven demand)

- [ ] Proxy service so users don't BYOK; monthly sub.
- [ ] Analytics: which curated flavors get favorited most, what AI seeds people type.
- [ ] Shareable deep links (claude.ai/flavor/<id> style).
