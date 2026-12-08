# Round 6 — native draw bridge and diagnostic hook placement

Inspected the shipped plugin Smali and the original 1.5.8 ARM64 platform library.

## Hook placement supported by evidence

The existing plugin already resolves `com.bytedance.android.input.keyboard.KeyboardView` and hooks its Java `drawText` overloads. The original native library contains JNI lookups for the KeyboardView drawing bridge, and the plugin's Xposed bridge copies modified callback arguments back into the chained invocation when arguments change.

This makes Java-level hooks on KeyboardView drawing methods the least invasive observation point: they observe the arguments after native code has selected them and before the Java Canvas bridge executes. No native library patch is needed for a first diagnostic.

## What can be correlated reliably

- `drawRect`, `drawText`, and `drawLinerGradientText` should each be hooked as separate Java methods on the same KeyboardView class.
- Each callback can capture `param.thisObject` identity and a monotonic sequence number.
- For plain `drawText`, the bounds object is argument 8; color is argument 4.
- For `drawLinerGradientText`, bounds are argument 10; gradient colors are arguments 4 and 5.
- For `drawRect`, bounds are arguments 0–3; fill color is argument 4; radius is argument 6.
- These callbacks can be correlated by the actual receiver object, without consulting the plugin's global `keyCornerRects` list.

## Coordinate-space limit

The Java bridge methods ultimately issue Canvas drawing operations, and the native library passes the draw arguments through JNI. However, the static evidence inspected here does not establish whether all three methods see an identical Canvas matrix/translation at every call site, nor whether a supplied text Rect is already transformed or is only a clipping/measurement bound. Do not yet perform point-in-rectangle matching across the methods.

## Diagnostic design recommendation

The first patch should be strictly observational:
1. Hook the exact `KeyboardView.drawRect` signature.
2. Hook the 10-parameter `drawText` signature.
3. Hook `drawLinerGradientText` with its exact 12-parameter signature.
4. In each callback, read only `thisObject`, scalar arguments, and Rect coordinates; do not modify arguments, return early, draw, or touch `keyCornerRects`.
5. Keep collection in memory with a small bounded ring buffer and log only a compact summary when an explicit diagnostic switch is enabled. Default off.
6. Register each hook in its own try/catch so an absent overload cannot prevent the other hooks or existing plugin features from loading.

The existing font-replacement hook is left untouched. No text color is changed. No functional Smali patch was applied in this round.
