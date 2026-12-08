# Round 3 — original pinyin9 geometry and key-only matching

Source inspected directly: original 1.5.8 APK, `assets/skin/default/layout/input_kbd_pinyin9.xml`.

## Exact layout evidence

The top-level horizontal layout uses width weights:
- left symbol/filter column: 66
- central key grid: 225
- right action column: 66
- total: 357

The central top grid uses height_weight 154.5 and the bottom function row uses 51.5, total 206. The top grid therefore occupies 75% of the central column's height; the bottom row occupies 25%.

The central top grid has three equal columns, each width_weight 77. Each column contains three stacked keys. Therefore the nine primary alphanumeric key cells each have a nominal box of:
- width = 77 / 357 = 21.57% of the full keyboard view width
- height = (154.5 / 3) / 206 = 25% of the central keyboard view height

The lower function row has widths 45.5 + 134 + 45.5 = 225:
- left and right function buttons are each 45.5 / 357 = 12.75% of full keyboard width
- space container is 134 / 357 = 37.54% of full keyboard width

The side columns are each 66 / 357 = 18.49% of full keyboard width. Their top controls are not equivalent to the three central columns.

## What this proves / does not prove

- These are layout weights, not measured runtime pixel rectangles. Margins, padding, adaptive scaling, and child intrinsic sizing can change the actual drawn bounds.
- The nine central alphanumeric key cells have a strong nominal geometry signature: about 21.6% view width × 25% view height.
- Function controls and side controls have different nominal widths. A filter based only on the central 21.6% width would omit many real keys.
- The original XML includes ButtonPinyin9Symbol (@#), eight ButtonChar letter keys, a ButtonSpace, ButtonSwitchChineseEnglish, ButtonBackspace, ButtonReset, ButtonEnter, and ButtonSwitchBoard controls. The rectangle tracker does not receive XML node names, so geometry alone cannot reliably label every one of these.
- The current corner list is therefore useful as a spatial candidate list, but it is not a semantic inventory of keyboard buttons.

## Safe text-color scope

A future first-pass tint can conservatively target only text whose bounds center lies well inside a stored rectangle whose normalized width is approximately 0.19–0.24 of view width and normalized height approximately 0.22–0.28 of view height. This is specifically the nine central letter-key cells, not all function keys or side controls. Use an inset test (e.g. 10% of rectangle width/height) to avoid adjacent text. This remains a geometry heuristic and must be runtime-tested before enabling by default.

For full keyboard-wide recoloring, add separate geometry profiles for side/function controls only after measuring actual runtime rectangles; do not infer semantic control identity from XML layout weights alone.

No functional Smali patch was applied in this round.
