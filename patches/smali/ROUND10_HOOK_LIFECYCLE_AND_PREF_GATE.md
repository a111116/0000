# Round 10 — lifecycle and preference-gate verification

This round expands the inspection from the exported hook classes to the complete `plugin-smali-source.zip` and checks the real call graph.

## Actual registration call site

The full DEX Smali contains `DoubaoIMEStyleHook.smali`, which was not included in the earlier four-class export.

Inside its package-ready hook sequence, the module calls:

1. `InputTweaksHook.hookClipTracking(classLoader)`
2. `InputTweaksHook.hookInputViewDivider(classLoader)`
3. `InputTweaksHook.hookPinyinOffset(classLoader)`
4. `InputTweaksHook.hookFontReplacement(classLoader)`

The font hook is therefore live: it is not an orphaned public method. Its invocation occurs late in the package-ready setup, after the earlier view and keyboard hooks.

## Preference initialization order

The complete `DoubaoStyleModule.smali` shows `onModuleLoaded()` obtaining remote preferences and attaching them to both `XpCore` and `SwipeConfig`.

The package-specific hook sequence is in `DoubaoIMEStyleHook`, while remote preferences are attached during module initialization. This supports reading `SwipeConfig.INSTANCE.getPrefs$app()` in the package-ready hook path, with defensive null/error handling retained.

The `getPrefs$app()` implementation has a fallback chain:
- returns app preferences immediately when present;
- otherwise checks host preferences and remote preferences and merges/migrates values.

Therefore the diagnostic gate should use the same effective preference source as the rest of the plugin, not access a raw SharedPreferences file directly.

## Concrete safe insertion point

The least disruptive insertion point is adjacent to the existing call:

```smali
invoke-virtual {p1, p2}, Lcom/hook/doubaoime/style/InputTweaksHook;->hookFontReplacement(Ljava/lang/ClassLoader;)V
```

Add a separate call such as `InputTweaksHook.hookDrawTraceDiagnostics(classLoader)` immediately after it. The diagnostic installer itself must:
- read `diag_draw_trace` from `SwipeConfig.INSTANCE.getPrefs$app()`;
- call `SharedPreferences.getBoolean("diag_draw_trace", false)`;
- return without registering anything when false, null, or on exception;
- register its own callbacks only when explicitly enabled.

This keeps font replacement unchanged and ensures the diagnostic is default-off. No new preference UI is added in this round; the key can be provisioned through the existing plugin preference channel for controlled testing.

## Smali implementation constraints

- Do not edit the existing `replaceTypeface` callback.
- Keep the 9-parameter and 10-parameter `drawText` methods distinct.
- The 10-parameter method has an explicit color argument at index 4 and Rect at index 8.
- The 9-parameter method has no equivalent color argument.
- `drawRect` and `drawLinerGradientText` must be looked up by their exact primitive/reference signatures.
- A callback must not retain a `MethodHookParam`, `View`, `Rect`, or text object after the callback returns; emit a compact immutable log line only.
- Never log the text value itself.
- The event cap should be process-global across all three channels, not one independent cap per callback.

## Status

This round verifies the real call graph and identifies a concrete insertion point. It does not yet add executable Smali. The next patch should be implemented and assembled as one isolated change, then inspected from the generated artifact before it is considered safe to install.
