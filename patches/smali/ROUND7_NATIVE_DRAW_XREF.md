# Round 7 — native JNI draw-call cross-reference

Re-examined the original APK's `libime_ui_android_platform.so` with ARM64 disassembly.

## Confirmed native call sites

In the native function beginning at `0x4bd40` (symbol `ui::ReportKeyPressedDrawnEmb`):

- At `0x4c610–0x4c624`, code resolves the Java method name `drawText` and its JNI signature, then invokes the method through the KeyboardView-like object's vtable bridge.
- At `0x4ca50–0x4ca68`, code resolves `drawLinerGradientText` and its JNI signature, then invokes that method through a Java object loaded from a context structure.
- Both call sites are in the same native function, but they use different native context registers/structures at their respective call sites. Static disassembly alone does not prove that the Java receiver identity is equal for those two calls in every execution.

This confirms the gradient bridge is not merely a dead Java declaration: native code contains an actual invocation path. It does not yet prove that this path paints ordinary pinyin key labels; the containing function name suggests a pressed-key reporting/drawing path, so it may be associated with a pressed-key visual or another transient overlay.

## Implications

- A diagnostic that observes only `drawText` would miss at least some native `drawLinerGradientText` calls.
- Both methods should be independently observed, and their actual `thisObject` identity should be recorded at runtime.
- Do not assume the gradient method is the normal label renderer until the call's semantic role is established.
- The JNI calls are Java bridge calls, so observing them at the Java KeyboardView method boundary remains less invasive than patching native machine code.

## Still unproven

This disassembly does not establish that `drawRect`, `drawText`, and `drawLinerGradientText` share one coordinate transform or one Canvas save/restore scope. It also does not prove that a Rect argument is a glyph's tight bounds rather than a clipping/layout rectangle.

No executable patch was applied.
