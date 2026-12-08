# Round 15 — diagnostic hook installation path and callback contract

This round continues from the verified original-APK method inventory and inspects the actual plugin Smali call path.

## Verified installation point

`DoubaoIMEStyleHook` invokes `InputTweaksHook.hookFontReplacement(classLoader)` during the target-package hook setup.

The existing method body is intentionally small:
1. invokes the existing private `installDrawTextFontHook(classLoader)`;
2. returns.

This is a suitable additive integration point: append a call to a new independent diagnostic installer after the existing font hook. The existing font-replacement callback and behavior should remain untouched.

## Verified helper contract

`HookTargets.hookMethodByNameOrSignature(Class, String, List<String>, XC_MethodHook, String, boolean)`:
- scans only `Class.getDeclaredMethods()`;
- compares the exact method name;
- calls `signatureMatches` against the supplied parameter token list;
- makes the exact method accessible and registers it through `XposedBridge.hookMethod`;
- if the final boolean is true, a later fallback path can perform signature-only registration.

**All diagnostic registrations must pass false.**

The signature matcher first requires exact parameter count, then checks every parameter in order. Fully qualified object names and primitive names are supported by the previously audited `paramMatches` implementation.

## Callback contract

Implement one independent callback type per drawing method (or one callback with an immutable channel label), with these invariants:

- Use `afterHookedMethod` for observation only.
- Never change `param.args`, result, Canvas state, or view state.
- Read `param.getArgs()`; do not retain the returned array or `param`.
- Never log actual text contents. For String arguments, log null/non-null and length only.
- For Rect arguments, log null status and left/top/right/bottom values only.
- Log numeric parameters by index; for gradient text, record the two gradient colors as distinct values.
- Avoid logging arbitrary object `toString()` values.
- Use a process-wide atomic counter and a hard maximum of 200 records, with one final cap marker.
- Catch all callback-side Throwables so diagnostics cannot break keyboard drawing.
- Include method/channel, overload, counter, thread name, and `identityHashCode(thisObject)`; do not retain the view object.

## Preference gate

At installer entry:
1. Read `SwipeConfig.INSTANCE`.
2. Call `getPrefs$app()`.
3. If null, return without registering anything.
4. Read `getBoolean("diag_draw_trace", false)`.
5. If false, return without registering anything.
6. Catch any Throwable and fail closed.

The setting is intentionally opt-in and default-off. No diagnostic callback is registered if preferences cannot be read.

## Exact registration signatures

- `drawRect`: `int,int,int,int,int,int,float`
- `drawText` (10 args): `java.lang.String,android.graphics.Typeface,int,int,int,boolean,float,float,android.graphics.Rect,boolean`
- `drawText` (9 args): `java.lang.String,android.graphics.Typeface,int,int,boolean,float,float,android.graphics.Rect,boolean`
- `drawLinerGradientText`: `java.lang.String,android.graphics.Typeface,int,int,int,int,int,boolean,float,float,android.graphics.Rect,boolean`

Each is registered by exact name and ordered tokens; final fallback flag is false.

## Remaining implementation gate

This is an implementation contract, not yet an executable patch. Before adding executable Smali, the callback class must be assembled and round-trip checked by the repository workflow. The workflow's prior successful round-trip artifact was unmodified test output and must not be installed. This round makes no claim that runtime trace output has been collected.
