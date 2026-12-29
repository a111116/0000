Car Hotspot Control — No Root

Target: Android 8.1/API 27 and compatible later Android versions.

This first no-root build contains no su execution, root detection, shell command, hidden Binder write transaction, or system-permission modification.

The app opens the system tethering settings page using the Android settings intent. If that page is unavailable, it falls back to wireless settings. The user performs the hotspot toggle in the system UI.

Important limitation: a regular third-party APK cannot assume it has the privileged tethering permissions required to switch the hotspot directly. This build therefore does not claim in-app direct switching. Direct control can only be added if a supported vendor service or authorized system interface is verified on the target head unit.
