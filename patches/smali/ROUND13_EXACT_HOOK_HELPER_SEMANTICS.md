# Round 13 — exact helper semantics and fail-closed registration rules

This round reads the actual Smali bodies of `HookTargets`, `SwipeConfig`, and `XC_MethodHook$MethodHookParam` from the round-trip artifact.

## Name-aware helper behavior

The exact method is:

`hookMethodByNameOrSignature(Class, String, List<String>, XC_MethodHook, String, boolean)`

Its implementation:
1. Calls `Class.getDeclaredMethods()`.
2. Checks `Method.getName()` against the supplied method name.
3. Calls `signatureMatches(Method, List<String>)`.
4. Hooks the first matching method.
5. If no exact match exists and the final boolean is true, falls back to `hookMethodsBySignature()`, which can hook unrelated method names.

**Critical rule:** the final boolean must be passed as `false` for diagnostic registrations. This prevents the broad fallback and ensures a missing exact overload remains unregistered.

The method uses declared methods only; it does not walk superclasses. That is acceptable only if the target methods are declared directly on the resolved KeyboardView class. This must be checked against the original target DEX before implementation.

## Exact parameter token rules

The `paramMatches(Class, String)` implementation accepts:
- `@any`: any parameter type;
- `@ref`: any non-primitive parameter;
- primitive names `short`, `float`, `boolean`, `long`, `char`, `byte`, `int`, `double`;
- otherwise, a reference type matched by full class name, suffix after a package dot, or simple class name.

Thus safe explicit token lists can use `int`, `float`, `boolean`, `java.lang.String`, `android.graphics.Typeface`, and `android.graphics.Rect`. Prefer fully qualified reference names to reduce accidental matches.

## Effective preferences

`SwipeConfig.getPrefs$app()` returns appPrefs immediately if initialized. Otherwise it checks host preferences, attempts migration into remote preferences, and returns a merged host/remote view or whichever source is available. It can return null when no source exists.

The diagnostic gate must:
- fetch `SwipeConfig.INSTANCE`;
- call `getPrefs$app()`;
- return without registering if the result is null;
- read `getBoolean("diag_draw_trace", false)`;
- return if false;
- catch any Throwable and fail closed.

The getter does not itself guarantee that a key exists or is enabled.

## Callback parameter API

The actual `MethodHookParam` exposes public `getArgs()`, `getThisObject()`, and `getMethod()`. No direct field access is needed. The callback should copy primitive values and Rect coordinates immediately and never retain the parameter or mutable Android objects.

## Registration shape

For a safe first implementation:
- resolve `com.bytedance.android.input.keyboard.KeyboardView` with the host ClassLoader;
- register each method by exact name and exact parameter list;
- pass `false` for the helper's final fallback flag;
- keep 9-parameter and 10-parameter `drawText` registrations separate;
- do not register the gradient overload until its Java reflection parameter list is read from the original host DEX;
- log a one-time registration summary with success/failure counts, without any user text.

## Status

The helper semantics and preference fail-closed behavior are now source-verified. No executable callback class has been added in this round. The next step is to read the exact KeyboardView class definition and target overloads from the original APK DEX, then implement only signatures proven by that class metadata.
