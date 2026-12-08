# Round 11 — callback API and signature-matching verification

This round verifies the plugin's reusable hook helper and the callback parameter API from the actual Smali.

## Verified callback API

`XC_MethodHook$MethodHookParam` exposes:
- `getArgs(): Object[]`
- `getThisObject(): Object`
- `getMethod(): Member`

The callback can therefore read the receiver and arguments without reflection into private fields. It must only read them and must not call any setters.

## Verified registration helper

`HookTargets.hookMethodsBySignature(Class, List<String>, XC_MethodHook, String)`:
1. Enumerates declared methods on the target class.
2. Compares parameter count.
3. Compares each parameter type through its internal `paramMatches`.
4. Registers each matching Method using the plugin's own Xposed bridge.
5. Returns a boolean registration result.

This is preferable to hand-writing several independent reflective lookups, provided the exact accepted type-name tokens are taken from `paramMatches` and tested. The helper compares parameter types, not return type or method name; callers must account for that and filter/target the method name separately if necessary.

## Signature correction

The Java drawRect overload used by the existing plugin is seven parameters:
`drawRect(int, int, int, int, int, int, float)`

Its JVM descriptor is:
`(IIIIIIF)V`

The 10-argument drawText descriptor is:
`(Ljava/lang/String;Landroid/graphics/Typeface;IIIZFFLandroid/graphics/Rect;Z)V`

The 9-argument drawText descriptor is:
`(Ljava/lang/String;Landroid/graphics/Typeface;IIZFFLandroid/graphics/Rect;Z)V`

The gradient method must not be registered until its complete reflected parameter list is verified from the target class metadata. Prior native call-site evidence alone is not sufficient to safely guess its Java reflection signature.

## Implementation decision

Use a dedicated callback object with a shared process-wide counter and a hard cap of 200 events. The callback logs only:
- channel/method label;
- receiver identity hash;
- primitive drawing arguments;
- Rect bounds when the matching overload has a Rect;
- a monotonically increasing event index.

Do not log String contents, retain callback parameters, or mutate args/results. Each callback catches its own failures.

## Build gate

The available successful workflow artifact was a no-change round-trip test, not a diagnostic build. The local environment has no Smali assembler installed. Therefore this round does not claim an executable patch or APK. Before any device installation, the repository workflow must assemble the added classes and patched call site, and the resulting artifact must be inspected to confirm the new classes and invoke instructions are present.
