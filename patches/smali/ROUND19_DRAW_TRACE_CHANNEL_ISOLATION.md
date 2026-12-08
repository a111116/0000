# ROUND19_DRAW_TRACE_CHANNEL_ISOLATION

## Why this round exists
The previous DrawTraceHook used one process-wide counter capped at 200 records. Because drawRect can be called much more frequently than text rendering, it could consume the entire allowance before drawText or drawLinerGradientText produced useful records.

## Change
- Replaced the shared counter with four independent AtomicInteger counters: drawRect, drawText10, drawText9, and drawLinerGradientText.
- Each channel now emits up to 100 records and one channel-specific cap marker.
- The hook still runs in afterHookedMethod, does not mutate args/result/canvas, does not log input text or Typeface objects, and preserves the existing argument policy:
  - drawRect logs all seven primitive arguments.
  - text/gradient channels start at argument index 2, omitting the input String and Typeface.
- Total upper bound is 400 records plus at most four cap markers per target process.

## Static verification already completed
- Original Doubao 1.5.8 KeyboardView directly declares all four exact method overloads.
- HookTargets.hookMethodByNameOrSignature checks declared methods, exact method name and exact parameter signature; the installer passes fallback=false.
- The four signatures in DrawTraceInstaller match the original DEX method descriptors.
- SettingsActivity obtains its config SharedPreferences and passes it to SwipeConfig.setAppPrefs before bindViews. The injected diagnostic Switch writes the same config/diag_draw_trace key.
- DoubaoStyleModule attaches getRemotePreferences(config) during onModuleLoaded before the target-package hook lifecycle invokes InputTweaksHook.hookFontReplacement.
- The diagnostic installer is called after the existing font-hook installer. It reads the preference once at target-process hook setup; toggling the switch therefore requires restarting the Doubao target process before the hook state changes.
- SwipeConfig's merged preferences select a host key only when that key exists there; otherwise they fall back to the module's remote config. The new diag_draw_trace key is written by the module SettingsActivity into config and is therefore available through that remote-preference path after a target-process restart.
- The log field is named viewHash: it is System.identityHashCode(KeyboardView), not Android View.getId().

## Remaining validation
- This source change has not yet been assembled into a new APK. The run-11 artifact predates this per-channel cap change and must not be used as proof of this round.
- The next DEX round-trip build must verify the revised DrawTraceHook class assembles and disassembles cleanly.
- Runtime validation still requires a test build loaded by the module framework. Do not overwrite the release-signed installed module with the temporary test-signed APK; package-signature mismatch prevents an in-place update.
- No uninstall, data clearing, or backup operation is part of this round.

## Expected log format
Filter LSPosed/Xposed logs for [DoubaoDrawTrace].
Each channel has its own #1 through #100 sequence and a channel-specific CAP reached marker.
