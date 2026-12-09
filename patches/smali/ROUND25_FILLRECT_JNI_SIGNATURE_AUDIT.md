# ROUND25 — fillRect JNI callback signature audit

## Scope

Read-only audit of the user-provided original Doubao IME 1.5.8 APK:
- APK: `doubaoime_v1.5.8_100508018_official_arm64_release.apk`
- DEX target: `classes2.dex`
- Native library: `lib/arm64-v8a/libime_ui_android_platform.so`

This round verifies the native JNI method lookups for three `fillRect` overloads. It does not add or enable runtime hooks.

## Verified native JNI lookup sites

AArch64 disassembly shows three call sites invoking the JNI function-table entry at byte offset `0x108` (the `GetMethodID` slot), with method name `fillRect` and the following descriptor pointers:

| Lookup call site | Descriptor address | Exact descriptor |
|---|---:|---|
| `0x4c42c` | `0x1b030` | `(IIIIIIZFFFF)V` |
| `0x4c4dc` | `0x1a6b8` | `(IIIIIFFFFZ)V` |
| `0x4c584` | `0x1a7da` | `(IIIIIFZ)V` |

The method-name pointer at `0x1b027` resolves to the NUL-terminated string `fillRect`. The descriptor pointers resolve to the exact strings shown above.

At each site, the code passes:
- `x0 = [context + 0x8]` (the class/object reference used as the first JNI `GetMethodID` argument);
- `x1 = [context + 0x18]` (JNI environment);
- `x2 = "fillRect"`;
- `x3 = descriptor`.

The JNI lookup result is then used as a method ID in subsequent callback/drawing code.

## Important scope limitation

The disassembly proves that these three descriptors are looked up by name through JNI. This is strong evidence of native-to-managed callback dispatch, but this round has not yet traced the context object's initialization far enough to independently prove that its class reference is specifically `com/bytedance/android/input/keyboard/KeyboardView` at all three sites.

The earlier statement that the class association was already conclusively established should therefore be treated as provisional until the context construction/class-global-reference path is traced.

## Correct descriptors for future hook registration

The exact parameter lists implied by the native strings are:

1. `fillRect(int,int,int,int,int,int,boolean,int,int,int,int)`
2. `fillRect(int,int,int,int,int,int,int,int,int,int,boolean)`
3. `fillRect(int,int,int,int,int,float,boolean)`

These descriptors must be independently matched against the original `KeyboardView` DEX declared-method table before any hook is registered. Do not substitute descriptors previously guessed from method behavior.

## Next safe step

Trace the native context object's class reference initialization and compare the three descriptors against the exact `KeyboardView` DEX method definitions. Only after both checks agree should a diagnostic-only LSPosed hook be added. The diagnostic callback must leave all arguments and results unchanged and log bounded numeric metadata only.

## Result

Three real `GetMethodID` lookups for `fillRect` and their exact descriptors are verified from the original native library. The target-class association and runtime invocation behavior remain open validation items. No APK, module, or existing hook source was modified in this round.
