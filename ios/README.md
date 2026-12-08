# QBB native iOS widget prototype

This branch adds a separate SwiftUI companion app and WidgetKit extension. It does not replace the existing GitHub Pages PWA or change its storage. The journal currently stores entries in browser localStorage; do not uninstall it or assume a native app can see those records. Export a backup before any future migration. The companion opens the existing web URL, but Safari may have separate storage from the installed PWA.

## Build on a Mac

1. Install Xcode (with an iOS SDK supporting iOS 17 or later) and XcodeGen.
2. In this directory run `xcodegen generate`.
3. Open QBB.xcodeproj. Select a development team and unique bundle identifiers for both targets if necessary.
4. Run the QBB scheme on a simulator or signed iPhone. Open it once, then add QBB Daily Thought to the Home or Lock Screen.
5. For TestFlight/App Store distribution, configure Apple Developer signing, app icon, archive and upload; a signed build and Apple review are not supplied by this branch.

## Behaviour and checks

- Uses the 100 existing app.js daily thoughts in their original order and the same local-calendar Unix day index.
- Seven future dates are scheduled, allowing offline display; iOS controls actual refresh timing.
- The Lock Screen uses the system rendering style and may shorten long thoughts; tapping opens the native companion with the complete thought and journal link.
- Verify day rollover, timezone changes, short and long thoughts, all widget sizes, tint modes and physical device installation before distribution.
- DailyThought.swift is a snapshot of app.js; regenerate it if the web collection changes.
- No journal data is copied or uploaded. A full native journal and safe import/sync are separate future work.
- Prototype source only: not compiled or device-tested here.
