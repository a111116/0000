# Round 16 — runtime callback API verification

This round inspects the actual plugin framework Smali rather than relying on API assumptions.

## Callback superclass and override

The bundled framework contains:
- `com.hook.doubaoime.style.xp.XC_MethodHook`
- public no-argument constructor `()V`
- overridable `afterHookedMethod(XC_MethodHook$MethodHookParam)V`

The callback parameter exposes:
- `getArgs()[Ljava/lang/Object;`
- `getThisObject()Ljava/lang/Object;`
- `getMethod()Ljava/lang/reflect/Member;`

This confirms the intended observation-only callback can be implemented without relying on external Xposed classes.

## Logging API

The bundled `XposedBridge` exposes:
- `XposedBridge.log(Ljava/lang/String;)V`

This is available inside the plugin's own framework namespace. Diagnostic output does not need Android Log or an additional dependency.

## Preferences API

The bundled `SwipeConfig.getPrefs$app()` returns `android.content.SharedPreferences`. The existing plugin already invokes this getter from hook callbacks, confirming it is a real method in the packaged plugin.

The installer must still guard:
- `SwipeConfig.INSTANCE` availability;
- null SharedPreferences;
- `getBoolean("diag_draw_trace", false)`;
- any Throwable during the read.

## Implementation decision

The runtime pieces required for a self-contained callback are present:
1. local XC_MethodHook base class;
2. MethodHookParam accessors;
3. local XposedBridge logger;
4. local SharedPreferences accessor;
5. previously verified exact-name hook registration helper.

No extra Maven dependency or Android logging dependency is needed for the callback itself.

## Remaining validation before a device build

The callback Smali still needs to be authored and assembled. It must be round-trip assembled by the repository workflow before any APK is offered. In particular, register allocation, invoke-range use, and exception handler ranges must be validated by the assembler. No APK from this round is intended for installation.
