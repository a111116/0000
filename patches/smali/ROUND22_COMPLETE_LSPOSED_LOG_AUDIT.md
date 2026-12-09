# ROUND22 — complete LSPosed draw-trace ZIP audit

## Source and scope

Audited the user-uploaded `LSPosed_20261209_010835.zip`, specifically:
- `log/modules_2026-12-09T00:58:52.561742.log`
- `log/verbose_2026-12-09T00:58:52.561486.log`
- `full.log` for general process context.

Relevant target:
- package: `com.bytedance.android.doubaoime`
- diagnostic module: `com.hook.doubaoime.style.debug18`
- process PID: `25722`
- KeyboardView identity hash: `35617476`
- trace timestamp window: approximately `00:59:16.753–00:59:16.913`.

This is a full audit of the supplied export, not an assertion that every runtime draw call was captured. Each trace channel reached its independent 100-record cap.

## Trace counts and limits

| Channel | Records | Unique signatures | Cap |
|---|---:|---:|---|
| drawRect | 100 | 9 | reached |
| drawText9 | 100 | 23 | reached |
| drawText10 | 100 | 24 | reached |
| drawLinerGradientText | 0 | 0 | no records |

The 100 records in each channel include repeated redraws. drawText9 and drawText10 show the same stable layout repeated several times. The three counters are independent; record numbers across channels are not call-pair identifiers.

The module log contains cap markers for drawText9, drawText10, and drawRect. There is no gradient-text trace in this export.

## 1. Complete central 3 × 3 text geometry

The first layout cycle in drawText10 records the following nine main text rectangles:

| Row | Column 1 | Column 2 | Column 3 |
|---|---|---|---|
| 1 | (233,189)–(467,368) | (483,189)–(717,368) | (733,189)–(967,368) |
| 2 | (233,386)–(467,564) | (483,386)–(717,564) | (733,386)–(967,564) |
| 3 | (233,582)–(467,761) | (483,582)–(717,761) | (733,582)–(967,761) |

Approximate dimensions:
- each cell: 234 px wide × 178–179 px high;
- horizontal gap: 16 px;
- vertical gap: 18 px.

This runtime geometry supports the original pinyin9 XML's central three-column, three-row layout. It identifies cell positions, not the semantic key labels.

### Additional overlapping middle-row text

There is a second text rectangle within the lower portion of each middle-row cell:
- column 1: (233,504)–(467,564)
- column 2: (483,504)–(717,564)
- column 3: (733,504)–(967,564)

These entries use args[2]=20, args[3]=37, args[5]=0.0, args[6]=0.0 and final boolean=true on the 10-argument overload. They overlap the main middle-row text region and appear to be a distinct secondary/small text layer. The trace intentionally omits actual text, so their displayed content cannot be identified.

## 2. Bottom function row

The text geometry is:
- left: (233,779)–(369,957), width 136;
- center: (385,788)–(815,966), width 430;
- right: (831,779)–(967,957), width 136.

The measured width ratio 136:430:136 closely matches the XML's bottom-row width weights 45.5:134:45.5. This strongly supports the identification as left function key / space region / right function key, but does not reveal their actual labels.

Notable repeated calls:
- right region has two identical-bounds one-character text calls in drawText9;
- drawText10 #20 and #21 use the same Rect but different color values, -16777216 and 1275068416. This likely represents two text draw layers or states, but the log does not establish why.

## 3. Side-column text regions and exact drawRect matches

### Left side

Text rectangles:
- (−5,177)–(235,326)
- (−5,326)–(235,475)
- (−5,475)–(235,624)
- (−5,624)–(235,773)
- bottom: (13,779)–(217,957)

Matching drawRect rectangles:
- (−5,178)–(235,327)
- (−5,327)–(235,476)
- (−5,476)–(235,625)
- (−5,625)–(235,774)
- bottom rounded region: (13,780)–(217,958)

Each pair differs by approximately one coordinate unit. These are strong geometric matches between text bounds and background draw calls.

There is also a larger rounded drawRect at (13,190)–(217,762), which overlaps the four left stacked regions. Treat it as a container/overlay candidate, not as one single key.

### Right side

Text rectangles:
- (983,189)–(1187,368)
- (983,386)–(1187,564)
- (983,582)–(1187,957)

Matching drawRect rectangles:
- (983,190)–(1187,369)
- (983,387)–(1187,565)
- (983,583)–(1187,958)

These also match to within approximately one coordinate unit.

## 4. Complete unique drawRect inventory

Only nine unique drawRect geometries occur in the 100 records; the remainder are repeated redraws.

| Bounds | Color | Radius | Interpretation |
|---|---|---:|---|
| (13,190)–(217,762) | 0x00FFFFFF | 20 | large left-side rounded container/overlay candidate |
| (−5,178)–(235,327) | 0x26000000 | 0 | left stacked region 1 |
| (−5,327)–(235,476) | 0x26000000 | 0 | left stacked region 2 |
| (−5,476)–(235,625) | 0x26000000 | 0 | left stacked region 3 |
| (−5,625)–(235,774) | 0x26000000 | 0 | left stacked region 4 |
| (13,780)–(217,958) | 0x00FFFFFF | 20 | left bottom rounded region |
| (983,190)–(1187,369) | 0x00FFFFFF | 20 | right region 1 |
| (983,387)–(1187,565) | 0x00FFFFFF | 20 | right region 2 |
| (983,583)–(1187,958) | 0x00FFFFFF | 20 | right region 3 |

Color caution:
- `0x26000000`: alpha 0x26, translucent black.
- `0x00FFFFFF`: alpha is zero. Do not call this a visible white fill without verifying the drawRect implementation and compositing path.

## 5. Critical negative finding: central key surfaces are absent from drawRect

The 100 drawRect records contain no rectangles at any of the nine central key-cell bounds. The central grid is clearly present in drawText9/drawText10, but its key backgrounds are not represented in this drawRect capture.

Therefore:
- do not implement the central white rounded key surfaces by assuming drawRect is their drawing entry;
- do not use the side-column drawRect list as a complete inventory of keyboard keys;
- investigate the other drawing methods already found on KeyboardView, especially the three `fillRect` overloads, `drawShadow`, and `drawXYAxisShadow`;
- inspect any image/bitmap or native drawing path if those methods do not expose the key surfaces.

The original method inventory is documented in `ROUND14_ORIGINAL_KEYBOARDVIEW_METHOD_INVENTORY.md`. The next diagnostic should add no-op logging for the relevant background methods, with exact signatures and Rect/bounds/paint arguments, while preserving the existing drawText hooks.

## 6. Text colors observed in drawText10

- `-16777216 = 0xFF000000`: opaque black; used by most labels.
- `-1946157056 = 0x8C000000`: alpha 0x8C black; used in the center bottom-row text region.
- `1275068416 = 0x4C000000`: alpha 0x4C black; appears as an additional draw call over the right bottom text bounds.
- `-1 = 0xFFFFFFFF`: opaque white; appears in the bottom right-side region.

These differences should be preserved during the audit. They may represent distinct label roles or visual states. Do not globally overwrite all text colors until the role of the secondary/overlapping calls and icon text is understood.

The 9-argument overload has no explicit color parameter at the same argument index. Any future color hook must remain limited to the exact 10-argument overload's verified color argument index 4.

## 7. LSPosed load and unrelated warnings

The export shows debug18 loaded into the target process and the draw-trace installer reached `INSTALL_BEGIN` and `KEYBOARD_VIEW_LOADED`. The hook status line reports `DoubaoDrawTrace` as installed.

Other status issues in the same process include:
- `kbview.shadow` target not found for the configured signature;
- `wordseg.data` class not found, so clipboard text-limit hook failed;
- an attempted hook of an abstract Vibrator method failed;
- an `after onCreate` InvocationTargetException was logged.

These are separate module diagnostics. The draw trace itself demonstrably ran and reached its per-channel caps; the warnings should not be conflated with failure of the draw-trace hook.

## 8. What this export proves and what it does not

Proves:
- the full central 3×3 text geometry;
- the bottom row's 136:430:136 layout proportions;
- strong one-unit matches between left/right side text bounds and their drawRect bounds;
- no central key background rectangle was captured through drawRect;
- no gradient-text call was captured in this export.

Does not prove:
- actual text strings or semantic labels, because only text length is logged;
- the drawing implementation for central key surfaces;
- whether the extra middle-row text is a phonetic hint, sublabel, or another glyph role;
- why some bottom/right text bounds are drawn more than once with different colors;
- that the 100-record cap represents all runtime calls.

## Next implementation step

Extend the opt-in diagnostic to the original KeyboardView background methods:
1. inspect and hook the exact three `fillRect` overloads;
2. inspect and hook `drawShadow` and `drawXYAxisShadow`;
3. log only geometry, color, radius, and primitive metadata—never actual user text;
4. retain separate method/channel counters and a bounded record cap;
5. use the new data to identify the central nine key surface drawing path before changing any visual output.

No functional skin patch is included in this round.
