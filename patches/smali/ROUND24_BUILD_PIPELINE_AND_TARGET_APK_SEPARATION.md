# ROUND24 — build-pipeline and target-APK separation audit

## Scope

This round checks whether the current `doubao-style-work` branch contains a usable build pipeline and whether that pipeline can supply the missing original-input-method class definitions required by ROUND23.

## Confirmed repository state

The branch contains:
- `.github/workflows/doubao-plugin-roundtrip.yml`
- `patches/scripts/prepare_debug_clone.py`
- `patches/smali/com/hook/doubaoime/style/DrawTraceHook.smali`
- `patches/smali/com/hook/doubaoime/style/DrawTraceInstaller.smali`
- `patches/smali/com/hook/doubaoime/style/DrawTraceSettings.smali`

The workflow is an active GitHub Actions workflow named **Doubao plugin DEX round-trip validation**.

## What the existing workflow actually builds

The workflow downloads a Release asset from this repository:
- Release tag default: `input-plugin-2.10.12`
- Asset default: `doubao-beautification-2.10.12.apk`

It then disassembles the plugin APK's DEX, overlays reviewed Smali from `patches/smali/`, assembles and disassembles the DEX again for validation, creates an original-identity test APK and a side-by-side debug clone, and uploads test artifacts.

This is a build path for the **LSPosed beautification plugin**, not a pipeline for obtaining or decompiling the **Doubao input-method 1.5.8 target APK**.

The workflow does not download the target input-method APK, does not extract its `classes2.dex`, and does not inspect the target `KeyboardView` class. Its successful round-trip validation therefore cannot prove any target-app method signature.

## Relationship to ROUND23

ROUND23 still blocks executable background-draw hooks until the exact target class is inspected. The known shadow descriptors remain derived from the recorded Java parameter lists, while the three `fillRect` overload descriptors and all method-body semantics remain unverified.

No new hook was added in this round. Existing DrawTrace classes and behavior were not changed.

## Safe next step

Use the original Doubao input-method 1.5.8 APK already used for the earlier inventory, if it can be recovered from the user's device or an accessible prior attachment. Export only:
- the complete `Lcom/bytedance/android/input/keyboard/KeyboardView;` Smali class from the matching APK's `classes2.dex`; or
- the exact method declarations and bodies for all three `fillRect` overloads, `drawShadow`, and `drawXYAxisShadow`.

Do not substitute the 2.10.12 plugin APK, a different Doubao input-method version, or the public 1.5.2 reverse-engineering report. Do not guess overload signatures or add executable hooks until the exact target methods are available.

## Result

Build infrastructure for the plugin exists. The missing evidence is specifically the target input-method 1.5.8 `KeyboardView` class, not the plugin build toolchain.
