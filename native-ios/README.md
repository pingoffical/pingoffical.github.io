# Ping iOS Alpha 0.1 — Entwicklungsgrundlage
Auf macOS mit Xcode und Node.js: npm install, npm run setup.
Add PingBiometrics.swift to the App target in Xcode. Register the plugin in a CAPBridgeViewController subclass via bridge?.registerPluginInstance(PingBiometrics()) and use that subclass in the storyboard. Add NSFaceIDUsageDescription to Info.plist.
The bundled web frontend still uses WebAuthn until the native bridge is integrated. Native push requires APNs configuration, entitlements, and backend integration; existing web push is not a substitute. Configure Supabase native authentication redirect URLs and test all flows before release. No signed iOS build is included.
