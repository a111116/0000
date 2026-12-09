# ROUND23 — background-method signature verification gate

## Scope

This round continues the central pinyin9 key-background investigation after the complete LSPosed trace audit.

Repository sources inspected:
- `ROUND14_ORIGINAL_KEYBOARDVIEW_METHOD_INVENTORY.md`
- `ROUND15_DIAGNOSTIC_INSTALL_AND_CALLBACK_CONTRACT.md`
- `ROUND16_RUNTIME_CALLBACK_API_VERIFICATION.md`
- `ROUND22_COMPLETE_LSPOSED_LOG_AUDIT.md`
- `com/hook/doubaoime/style/DrawTraceInstaller.smali`
- `com/hook/doubaoime/style/DrawTraceHook.smali`

## Confirmed facts

The original-APK inventory identifies these additional methods as declared directly on
`com.bytedance.android.input.keyboard.KeyboardView`:
- `drawShadow(int, int, int, int, float, float, float, float, int, float)`
- `drawXYAxisShadow(int, int, int, int, float, float, float, float, int, float, float)`
- three `fillRect` overloads.

The inventory gives the Java-level parameter types for the two shadow methods, but does
not provide JVM descriptors or the parameter lists of the three `fillRect` overloads.
The existing DrawTraceInstaller registers only drawRect/drawText/drawLinerGradientText;
it contains no fillRect or shadow registrations.

The callback framework supports exact declared-method matching and must continue to use
the final fallback argument `false`. Existing drawing trace callbacks are observational
and have bounded independent counters.

## Evidence gap

The original APK/DEX is not present in the current repository tree. A search of the
available Library entries found the previously prepared theme-resource documentation,
but did not return the original APK. Therefore this round cannot independently inspect
the KeyboardView DEX method table or confirm the three fillRect overload descriptors.

A Java-style parameter list in an inventory is not a substitute for an exact DEX/JVM
descriptor. Do not guess fillRect overload signatures, parameter ordering, or argument
meaning. Do not add executable hooks until the exact signatures are read from the
original target class.

## Next safe step

Obtain the original APK's `classes2.dex` (or a complete decompiled KeyboardView.smali
for the exact app version), then inspect the declared method definitions for:
1. all three `fillRect` overloads;
2. `drawShadow`;
3. `drawXYAxisShadow`.

Record each exact descriptor and method body/argument semantics. Only then add a
separate opt-in, after-hook diagnostic channel with:
- one independent atomic counter per method/overload;
- a hard record cap and one cap marker;
- scalar geometry/color/radius/paint metadata only;
- no text strings, no argument mutation, no Canvas/view mutation;
- isolated registration try/catch blocks and exact signature matching with fallback off.

No executable Smali, APK, or functional skin behavior is changed in this round.
