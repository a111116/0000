# ROUND21 — runtime pinyin9 grid mapping

## Evidence set

Runtime logs supplied on 2026-12-09 from the diagnostic clone:
- target process: `com.bytedance.android.doubaoime`
- KeyboardView identity: `viewHash=35617476`
- channels: `drawRect`, `drawText9`, `drawText10`
- all coordinates below are the logged KeyboardView drawing coordinates.

Static layout evidence is preserved in:
- `patches/smali/ROUND3_PINYIN9_KEY_GEOMETRY.md`
- `docs/doubao-nijing-worklog.md`

The original `input_kbd_pinyin9.xml` defines a three-column central key grid and a bottom function row with width weights 45.5 + 134 + 45.5.

## Runtime geometry matching the XML

### Central 3x3 grid

Observed text Rects include:
- `drawText9 #6`: (233, 189)–(467, 368), size 234 × 179
- `drawText9 #7`: (233, 386)–(467, 564), size 234 × 178
- `drawText10 #17`: (733, 582)–(967, 761), size 234 × 179

These coordinates fit the central grid's repeated cell geometry:
- approximate cell width: 234
- approximate cell height: 179
- horizontal gap: about 16
- vertical gap: about 18
- central grid spans approximately x=233..967 and y=189..761.

Consequently, #6 is consistent with central-grid column 1, row 1; #7 with column 1, row 2; and #17 with column 3, row 3. These are geometry-based cell positions, not semantic key labels. The remaining cells still need their own text records before assigning labels.

### Bottom function row

Observed `drawText10` Rects:
- #18: (233, 779)–(369, 957), size 136 × 178
- #19: (385, 788)–(815, 966), size 430 × 178
- #20: (831, 779)–(967, 957), size 136 × 178

The measured widths are 136 : 430 : 136, or approximately 19.4% : 61.3% : 19.4% of their combined width. The original XML bottom-row weights are 45.5 : 134 : 45.5, or approximately 20.2% : 59.6% : 20.2%.

This close proportional match strongly supports the interpretation that #18, #19, and #20 are the bottom row's left function key, space key region, and right function key, respectively. The text Rects are not necessarily the complete background bounds; do not use them as background rectangles without confirming the drawing path.

## Side-column drawRect observations

Previously supplied drawRect records:
- #10: (13, 190)–(217, 762), transparent-white RGB value 0x00FFFFFF, radius 20
- #6: (13, 780)–(217, 958), transparent-white RGB value 0x00FFFFFF, radius 20
- #7: (983, 190)–(1187, 369), transparent-white RGB value 0x00FFFFFF, radius 20
- #8: (983, 387)–(1187, 565), transparent-white RGB value 0x00FFFFFF, radius 20
- #9: (983, 583)–(1187, 958), transparent-white RGB value 0x00FFFFFF, radius 20
- #11 and #12: left-side translucent black rectangles, each approximately 240 × 149, radius 0.

The value 0x00FFFFFF has alpha=0 and must not be described as a visible white fill without inspecting the implementation's paint/compositing path. These side-column shapes are spatially consistent with the XML's side columns, but their exact semantic controls are not yet identified.

## Text/background matches already confirmed

- `drawText9 #4` Rect (-5, 624)–(235, 773) nearly matches `drawRect #5` (-5, 625)–(235, 774).
- `drawText9 #5` Rect (13, 779)–(217, 957) nearly matches `drawRect #6` (13, 780)–(217, 958).

These are close geometric matches (one coordinate unit offset), but the text and background calls are still separate drawing operations. Do not pair other records by channel-local sequence number.

## Color observation

- `drawText10 #17/#18/#20`: color argument -16777216 = 0xFF000000.
- `drawText10 #19`: color argument -1946157056 = 0x8C000000 (alpha 0x8C, about 54.9% opacity black).

The different color on #19 may indicate a different text role or state, but its semantic meaning is not established by color alone.

## Important logging limitation

The four draw channels use independent counters. A record's `#n` is only local to its channel and cannot correlate it with another channel's `#n`. The diagnostic hook intentionally logs text length rather than the actual string; no user-entered text should be added to logs.

## Next evidence needed

Continue from the existing capture; no reinstall or new diagnostic build is required:
1. `drawText10 #1–#16` and #21 onward, to locate the remaining top-grid and side-column labels.
2. `drawText9 #1–#3` and #8 onward, to fill the missing cells and determine whether the two text overloads draw separate layers.
3. Remaining `drawRect` records after #12, if present, to identify the central grid's actual surface draw calls.
4. Any `drawLinerGradientText` records, which may represent special labels and need their own Rect matching.

## Patch boundary

Do not yet implement a global text-color change. First map the nine central cells and bottom function row, then distinguish side controls, candidate/toolbar text, and icon-font text. Keep the 9- and 10-argument drawText overloads separate: only the 10-argument overload has the explicit color argument at index 4. Gradient endpoint colors must be handled separately.
