# Round 7 — native JNI draw-call cross-reference

**Correction:** The original Round 7 symbol mapping was wrong. See [ROUND8_NATIVE_DRAW_SYMBOL_CORRECTION.md](ROUND8_NATIVE_DRAW_SYMBOL_CORRECTION.md). The corrected mapping is `0x4c610 = drawRect`, `0x4ca50 = drawText`, and `0x4cc40 = drawLinerGradientText`.

Re-examined the original APK's `libime_ui_android_platform.so` with ARM64 disassembly.

## Corrected call sites

In the native function beginning at `0x4bd40` (symbol `ui::ReportKeyPressedDrawnEmb`):

- At `0x4c610–0x4c624`, code resolves the Java method name `drawRect` (string address `0x1998b`) and invokes it through the Java object's vtable bridge.
- At `0x4ca50–0x4ca68`, code resolves `drawText` (string address `0x1b18c`) and invokes it through the Java object's vtable bridge.
- At `0x4cc40–0x4cc58`, code resolves `drawLinerGradientText` (string address `0x1ae6f`) and invokes it through the Java object's vtable bridge.

The exact string table offsets and JNI signatures are recorded in Round 8.

## Implications

- A diagnostic that observes only `drawText` would miss calls to `drawLinerGradientText` and the rectangle channel.
- Each method should be independently observed, recording the actual `thisObject` identity, arguments, and call order.
- Do not assume the gradient method is the normal key-label renderer until its semantic role is established.
- The JNI calls are Java bridge calls, so observing the Java KeyboardView method boundary remains less invasive than patching native machine code.

## Still unproven

This disassembly does not establish that `drawRect`, `drawText`, and `drawLinerGradientText` share one coordinate transform or one Canvas save/restore scope. It also does not prove that a Rect argument is a glyph's tight bounds rather than a clipping/layout rectangle.

No executable patch was applied.
