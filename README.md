# ScoopLab — iOS

> Native SwiftUI experimental ice-cream flavor designer.
> 30 hand-curated launch flavors plus an AI lab that invents new ones on demand.

[![CI](https://github.com/wpf002/scoop_lab/actions/workflows/ci.yml/badge.svg)](https://github.com/wpf002/scoop_lab/actions/workflows/ci.yml)
[![Swift 5.10](https://img.shields.io/badge/Swift-5.10-orange)](https://swift.org)
[![iOS 17+](https://img.shields.io/badge/iOS-17.0+-blue)](https://www.apple.com/ios/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## Quick start

Requires Xcode 16 or later (tested on Xcode 27.3) and `brew install swiftformat`.

```bash
git clone https://github.com/wpf002/scoop_lab.git && cd scoop_lab
open ScoopLab.xcodeproj
```

Then in Xcode: set your team in **Signing & Capabilities** → ⌘R.

From the command line:

```bash
xcodebuild test -project ScoopLab.xcodeproj -scheme ScoopLab -destination 'platform=iOS Simulator,name=iPhone 17'
swiftformat --lint .
```

To enable the AI Lab tab, paste an Anthropic API key (from
[console.anthropic.com](https://console.anthropic.com)) into the app's
Settings screen. Stored in the iOS Keychain, never in `UserDefaults`.

## Working with Claude Code

From the repo root:

```bash
claude
```

`CLAUDE.md` loads automatically every session — it carries the agent brief,
non-negotiables, file map, and build commands. The `.claude/` folder adds:

- **`backlog.md`** — prioritised v1 ship list (P0 → P2).
- **`commands/ship-check.md`** — `/ship-check` runs lint + build + tests.
- **`commands/add-flavor.md`** — `/add-flavor <description>` appends a new curated flavor.
- **`commands/screenshot.md`** — `/screenshot` captures all four tabs for App Store submission.
- **`settings.json`** + **`hooks/`** — auto-formats Swift files on write, blocks `project.pbxproj` edits.

First five prompts to try in order:

1. `/ship-check` — lint, build and test.
2. Walk the open P0 items in `.claude/backlog.md`; the remaining ones need an Apple Developer account or hosting.

## What this is

Three things stacked:

1. **A library of 30 hand-curated experimental ice-cream flavors** — each with
   full recipe spec: base, primary flavor, "disruptor" (the contrast element),
   texture, aroma, and the food-science rationale.
2. **An AI Lab** that generates brand-new flavors on demand using the user's
   own Anthropic API key (BYOK — no backend to operate).
3. **Persistence + sharing** — favorites stored locally in SwiftData,
   9:16 share cards rendered as PNG via `ImageRenderer`.

This scope matters: a 30-flavor random picker on its own would get rejected
under App Store Guideline 4.2 ("minimum functionality"). Persistent favorites
+ AI generation + share-image rendering clears that bar.

## Tech stack

| Layer        | Choice                                          |
|--------------|-------------------------------------------------|
| Language     | Swift 5.10+                                     |
| UI           | SwiftUI (iOS 17 minimum)                        |
| Persistence  | SwiftData                                       |
| Networking   | `URLSession` + async/await                      |
| Secrets      | iOS Keychain (`Security` framework)             |
| Image gen    | `ImageRenderer` (built-in, iOS 16+)             |
| Fonts        | Fraunces + DM Sans (OFL, bundled)               |
| Tests        | Swift Testing (`Testing` framework, Xcode 16+)  |
| Dependencies | **Zero third-party Swift packages** by design   |

## Project layout

```
scooplab-handoff/
├── ScoopLab.xcodeproj/           ← open this in Xcode
├── CLAUDE.md                     ← agent brief (auto-loaded by Claude Code)
├── .claude/                      ← commands, hooks, backlog
├── README.md
├── LICENSE
├── CHANGELOG.md
├── .gitignore .editorconfig .swift-version .swiftformat
├── .github/workflows/ci.yml      ← build + test + lint on push
├── docs/                         ← privacy policy and terms (host at scooplab.app)
├── tools/
│   ├── generate_xcodeproj.py     ← regenerates .xcodeproj from scratch (rarely needed)
│   └── render_app_icon.swift     ← redraws AppIcon + LaunchLogo from the cone geometry
├── ScoopLab/                     ← app source (auto-discovered by Xcode)
│   ├── ScoopLabApp.swift         ← @main entry, SwiftData container
│   ├── RootView.swift
│   ├── Models/
│   ├── Data/
│   ├── Services/
│   ├── Theme/
│   ├── Views/
│   └── Resources/
└── ScoopLabTests/
```

## Adding files

Xcode 16's `PBXFileSystemSynchronizedRootGroup` means any `.swift` file
under `ScoopLab/` is picked up automatically. No project file edits, no
XcodeGen regen. This is the single biggest reason iOS repos usually have
`.pbxproj` merge conflicts — eliminated by design here.

## App Store submission checklist

Covered in `.claude/backlog.md` → **P0 — Ship blockers**. Hits: team ID,
real icon, launch screen, privacy policy URL, terms URL, StoreKit review
prompt, real-device Keychain verification.

## Monetisation

Recommended for v1: **paid upfront $2.99**, BYOK for AI. Validate demand
before building a backend. Options:

| Model                                                     | Pros                            | Cons                                           |
|-----------------------------------------------------------|---------------------------------|------------------------------------------------|
| Paid upfront ($2.99)                                      | Simple, no IAP code             | Conversion is brutal in 2026                   |
| Free + IAP unlock AI Lab                                  | Try the curated lib free        | Adds StoreKit complexity                       |
| Free + subscription ($1.99/mo, no BYOK)                   | Recurring revenue               | You operate a backend + eat inference cost     |

## License

MIT — see [LICENSE](LICENSE).
