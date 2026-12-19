Boot the iPhone 17 simulator (if not already running), launch ScoopLab, and capture a screenshot of each tab for App Store submission:

1. `xcrun simctl boot "iPhone 17"` (ignore error if already booted)
2. `open -a Simulator`
3. Build the app: `xcodebuild -scheme ScoopLab -destination 'platform=iOS Simulator,name=iPhone 17' build`
4. Install: `xcrun simctl install booted <built app path>`
5. Launch: `xcrun simctl launch booted com.scooplab.ScoopLab`
6. For each of Lab, Library, Favorites, Settings: wait 1s, screenshot to `screenshots/<tabname>.png`, switch tab via accessibility inspector or coordinates.
7. Report where the files landed.
