# ROUND18_SAFE_TEST_SWITCH_AUDIT

## Scope
Audit the safest way to run the opt-in draw-trace diagnostic build without overwriting the user's installed release-signed LSPosed module.

## Verified facts from the original 2.10.12 plugin DEX
- The module application ID is `com.hook.doubaoime.style`.
- `META-INF/xposed/scope.list` targets `com.bytedance.android.doubaoime`.
- `DoubaoStyleModule.MODULE_PKG` is a compile-time string constant for `com.hook.doubaoime.style`.
- `DoubaoStyleModule.onModuleLoaded()` obtains `getRemotePreferences("config")`; the framework associates this with the module package identity.
- `SwipeConfig.hostPrefs()` hardcodes `com.hook.doubaoime.style` for its XSharedPreferences fallback.
- Static inspection found 21 package-identity string literals across 8 Smali files. They include the hostPrefs XSharedPreferences package, module-package constants, package-qualified content-provider URIs (activation/config/blob), and broadcast actions/extras (DEBUG, STYLE_CONFIG_UPDATED, STYLE_AGENTS_UPDATED). A side-by-side package clone would therefore require coordinated changes to the manifest package and provider authority, all relevant DEX string constants, module identity references, and configuration-provider consumers. Changing only the manifest package or scope list is insufficient.
- The SettingsActivity backup action calls `saveConfig()`, then creates a JSON document named `doubao_backup_<timestamp>.json`.
- `doBackup(Uri)` serializes values from the app's `config` SharedPreferences, supporting Integer, Boolean, String, Float, and Long values.
- It does not copy private files or assets referenced by preference values (for example, imported media/font files); the JSON backup alone is not a full app-data backup.
- `doRestore(Uri)` clears the destination `config` preferences before repopulating supported JSON primitive types. Restore should only be used after confirming the correct module instance and preserving the original JSON file.

## Safety conclusion
1. Do not install the temporary test-signed APK over the release-signed package. Android package signature verification will reject the update.
2. Do not uninstall the existing module based only on the JSON backup; it does not include the module's private files.
3. A side-by-side clone is possible only after a full package-identity audit and coordinated provider/authority changes. It is not yet safe to produce an installable clone.
4. Preferred next route: preserve the installed module's complete private data directory with root-level file backup (including files, databases, shared_prefs, and app-specific assets), then do a controlled remove/install/restore cycle only after validating the backup archive and confirming the module manager can re-enable the test build. If complete private-data preservation cannot be verified, do not uninstall.
5. Continue static work independently: make the diagnostic patch output easy to retrieve and document exact log filters/collection steps before asking the user to change the installed module.

## Current status
- DrawTraceHook / DrawTraceInstaller / DrawTraceSettings are assembled and passed the round-trip build checks in run 11.
- The run-11 APK is test-signed and explicitly marked TEST-ONLY.
- No Nijing visual skin patch is included in that artifact.
- No user-side uninstall or test installation has been performed as part of this audit.
