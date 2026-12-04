# QBB — Quietly Becoming Better | v0.1.0

Local-first prototype, no build tools or external services needed. Test with sample data only. All features are free in this version. No account authentication, encryption, cross-device sync, analytics, subscriptions, payment handling, or backend access controls are implemented. Export makes an unencrypted JSON file; restore is not yet implemented. Journals save when you press Save reflection; navigation can discard unsaved drafts. The app icon is a provisional botanical mark, not the final QBB logo.

## GitHub Pages
1. Create a separate repository (e.g. QBB), not LifeVault.
2. Unzip this package and upload the contents into the repository root, including index.html, styles.css, app.js, sw.js, manifest.webmanifest, and both PNG icons. Commit.
3. In Settings > Pages, deploy from a branch, choose main and / (root), then Save.
4. Open the Pages URL shown by GitHub. On iPhone in Safari, Share > Add to Home Screen. The service worker needs HTTPS; installation and offline behaviour depend on browser support and a successful first load.
5. Test creation/editing of sample journal entries, closing/reopening, garden rewards, and update checking before inviting testers.

## What's included
- Seven starter journals and nine page templates, custom covers, local entry creation/editing/deletion.
- Daily mood check-in and motivational messages.
- Four original text-guided meditation sessions with optional device speech synthesis, one-minute breathing exercise, quiet timer.
- Daily word scramble, riddle, and memory match. Starter puzzles repeat after a small rotating collection.
- Seed rewards, garden shop, six plant/decor types, six recovered QBB challenge titles (descriptions adapted where needed).
- Local JSON export, reset, service worker and manifest, app update button.
- Future access policy hook in app.js. Actual premium gating must be enforced by the backend; the local hook is not security.

Next: review the complete 100 challenge master, encrypted storage/appropriate privacy architecture and authentication, safe account deletion, data restore, accessibility and device testing, expanded games and original recorded meditation audio, then commercial entitlements.
