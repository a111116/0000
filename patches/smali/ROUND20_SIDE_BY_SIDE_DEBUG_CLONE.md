# ROUND20_SIDE_BY_SIDE_DEBUG_CLONE

## Goal
Provide a diagnostic LSPosed module that can be installed beside the existing release-signed module, so no uninstall or data backup is required.

## Package identity plan
- New application ID: com.hook.doubaoime.style.debug.
- Keep implementation class descriptors under com.hook.doubaoime.style; keep META-INF/xposed/java_init.list unchanged.
- Keep META-INF/xposed/scope.list targeting com.bytedance.android.doubaoime.
- Rewrite all 28 package-identity string occurrences across the eight Smali files, including BuildConfig.APPLICATION_ID, MODULE_PKG, host XSharedPreferences identity, provider URIs, and broadcast actions/extras.
- Rewrite the binary AndroidManifest package attribute and both authorities: .agents and .XposedService. The manifest rewriter preserves string indices and rebuilds the UTF-16 string pool; the original manifest has no styled strings.
- Change the visible application label to 豆包美化（诊断副本）.

## Signature check
The original module pins its release signing certificate SHA-256 in SwipeConfig.verifySignature(Context). A temporary CI test key cannot satisfy that pin. The clone preparation script replaces only this method in the debug clone with a true-returning implementation and sets signatureVerified=true. The original plugin APK and its DEX are not modified by this bypass.

## Build changes
- Added patches/scripts/prepare_debug_clone.py.
- Updated the round-trip workflow to assemble the normal test artifact and a separate debug-clone artifact.
- The workflow validates the four per-channel counters after DEX re-disassembly and validates the clone's package identity, unchanged scope list, and unchanged java_init class.
- The debug clone is signed with the temporary CI test key and is explicitly TEST-ONLY.

## Safe use
- Install the debug clone alongside the existing release module; do not uninstall the original and do not clear its app data.
- In LSPosed, temporarily disable the original module for the Doubao target and enable the debug clone, avoiding duplicate visual hooks. Re-enable the original after diagnosis.
- Open the debug clone's settings, enable 绘制诊断（临时）, then restart the Doubao target process so the opt-in hooks are installed.
- Filter LSPosed/Xposed logs for [DoubaoDrawTrace]. Each draw channel has an independent cap of 100 records.
- The clone's preferences are separate from the original module's preferences.

## Validation status
- Local static preparation test passed: 28 Smali identity replacements; manifest package and both provider authorities rewritten; old exact manifest package identity absent; debug-only signature bypass inserted.
- The workflow has been updated but has not yet been run for this round. Do not install any artifact until the next workflow run succeeds and the APK is checked.
- No backup, uninstall, or data-clearing step is required by this approach.