Run the full pre-PR gate for ScoopLab:

1. `swiftformat --lint .` — report any violations.
2. `xcodebuild build -scheme ScoopLab -destination 'platform=iOS Simulator,name=iPhone 17,OS=latest' -quiet` — report any warnings/errors.
3. `xcodebuild test -scheme ScoopLab -destination 'platform=iOS Simulator,name=iPhone 17,OS=latest' -quiet` — report pass/fail per test.
4. If all pass, say "Ready to commit." If any fail, propose the fix and apply it.
