# ROUND25 — Native fillRect callback mapping and diagnostic hooks

## Target and evidence

Target APK: Doubao IME 1.5.8 `doubaoime_v1.5.8_100508018_official_arm64_release.apk`
DEX class: `Lcom/bytedance/android/input/keyboard/KeyboardView;` in `classes2.dex`
Native library: `lib/arm64-v8a/libime_ui_android_platform.so`

The original DEX class-data and proto tables confirm these three declared Java methods:

| Java descriptor | DEX code item |
|---|---:|
| `fillRect(IIIIIFFFFZ)V` | `0x2325a0` |
| `fillRect(IIIIIFZ)V` | `0x232510` |
| `fillRect(IIIIIIZFFFF)V` | `0x232658` |

All three are public, non-native methods with code bodies.

## Native JNI GetMethodID mapping

AArch64 disassembly shows three independent JNI method lookups. In each sequence, x2 receives the `fillRect` name pointer (`0x1b027`), x3 receives the method-signature pointer, and the indirect call through the JNI function table performs the lookup.

| Native lookup sequence | Name pointer | Signature pointer | Resolved Java overload |
|---|---:|---:|---|
| around `0x4c420` | `0x1b027` | `0x1b030` | `(IIIIIIZFFFF)V` |
| around `0x4c4cc` | `0x1b027` | `0x1a6b8` | `(IIIIIFFFFZ)V` |
| around `0x4c578` | `0x1b027` | `0x1a7da` | `(IIIIIFZ)V` |

These signatures match the three original DEX declarations. This establishes Native-to-Java method lookup for all three overloads; it does not yet establish which overload draws the central 3x3 key backgrounds.

## Diagnostic implementation

The working branch now registers three exact overloads using the existing `HookTargets.hookMethodByNameOrSignature` helper:

- `fillRectPath`: `(IIIIIFFFFZ)V`
- `fillRectRound`: `(IIIIIFZ)V`
- `fillRectGradient`: `(IIIIIIZFFFF)V`

Each channel has its own `AtomicInteger` and 100-record cap. The existing trace callback logs only method arguments, view identity, and channel metadata. These overloads contain numeric/boolean drawing parameters; no input text is read or logged. The callback is after-hook only and does not modify arguments or return values.

## Validation boundary

The repository workflow is configured to assemble and disassemble the plugin DEX and assert the three new channel counters. That workflow builds the beautification plugin/debug clone, not the original input-method APK. A successful build validates Smali assembly and packaging only.

Runtime invocation counts and geometry still require a user-side debug18 run with the temporary drawing-diagnostics switch enabled. No claim is made yet that any specific overload owns the central key backgrounds.
