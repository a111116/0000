# Round 29 — Shadow-path diagnostic tracing

## Why
Round 28 device logs show the trace hook registered and captured 500 `fillRectRound` events plus 500 `drawRect` events. The log has zero `drawShadow` / `drawXYAxisShadow` events because the installer did not register those methods. The original APK DEX was parsed directly; the methods belong to `com.bytedance.android.input.keyboard.KeyboardView` with these exact signatures:
- `drawShadow(IIIIFFFFIF)V` — Java parameters: int,int,int,int,float,float,float,float,int,float.
- `drawXYAxisShadow(IIIIFFFFIFF)V` — Java parameters: int,int,int,int,float,float,float,float,int,float,float.

## Changes
- Register both methods in `DrawTraceInstaller` with the exact parameter type lists above.
- Add independent counters so each shadow channel has its own 500-event cap.
- Include all arguments starting at index 0 in logs (the previous trace formatter started at index 2 for non-rect methods).
- Do not modify shadow arguments or rendering behavior. This build is diagnostic only.
- Preserve the proven Round 26 fillRectRound before-hook and Round 27 palette mapping unchanged.

## Validation requirement
Build must assemble and round-trip the DEX. Runtime logs should show `channel=drawShadow` and/or `channel=drawXYAxisShadow` in the target main process. Their arguments can then be correlated with the visible gray strip before making a narrowly scoped rendering change.
