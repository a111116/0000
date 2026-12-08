# Round 8 — correction to native draw-call symbol mapping

A direct re-check of the original `libime_ui_android_platform.so` string table and the ARM64 instructions corrects the symbol mapping recorded in Round 7.

## Exact string offsets

The ELF string table contains:

- `drawRect` at file/virtual offset `0x1998b`
- `drawImage` at `0x1a143`
- `drawLinerGradientText` at `0x1ae6f`
- `drawText` at `0x1b18c`

## Corrected call-site mapping

- At `0x4c610–0x4c624`, the code constructs the string address `0x1998b`, i.e. **drawRect**, and resolves the JNI signature at `0x1b03f`. This is not drawText.
- At `0x4ca50–0x4ca68`, the code constructs the string address `0x1b18c`, i.e. **drawText**, and resolves the JNI signature at `0x1b896`. This is not drawLinerGradientText.
- At `0x4cc40–0x4cc58`, the code constructs the string address `0x1ae6f`, i.e. **drawLinerGradientText**, and resolves its JNI signature at `0x19248`.

All three are calls through the Java object's vtable bridge at offset `0x108` in the inspected native function.

## What this changes

Round 7's claim that `0x4c610` calls `drawText` and `0x4ca50` calls `drawLinerGradientText` was incorrect. The corrected mapping is:

| Native call site | Java method |
|---|---|
| `0x4c610` | `drawRect` |
| `0x4ca50` | `drawText` |
| `0x4cc40` | `drawLinerGradientText` |

The three methods are all present in this native function's invocation path. This still does not establish that every invocation corresponds to ordinary pinyin key labels, nor does it prove a shared coordinate transform. Runtime observation at the Java method boundary remains the safest way to establish actual receiver identity, argument values, and call ordering.

No executable patch was applied. This correction supersedes the symbol mapping in Round 7.
