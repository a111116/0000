# Round 1 — drawText color hook audit

Status: static analysis complete; no runtime patch applied yet.

## Confirmed from plugin 2.10.12 Smali

1. `KeyboardView.drawText(String, Typeface, int, int, int, boolean, float, float, Rect, boolean)` is the 10-parameter overload. The text color is argument index 4 and the bounds are argument index 8.
2. The 9-parameter overload has a different signature and must not be modified at argument index 4.
3. `BlurAndCornerHook.keyCornerRects` is a static `List` of `android.graphics.RectF`.
4. The drawRect callback converts the four integer coordinates directly to floats and adds a RectF to that list. Density is applied to the corner radius, not to the stored rectangle coordinates.
5. The corner-clear callback clears the list in its `beforeHookedMethod`; this is the frame-start reset. The drawRect callback populates the list during drawing, and the corner callback processes it after drawing. This supports same-frame matching in principle.
6. The existing `getKeyColor()` / `getKeyColorDark()` settings are consumed by drawRect/background tint hooks. They are key-surface colors, not verified text-color preferences; do not reuse them as text color.
7. The existing `isIconText(String)` helper rejects empty/control/special glyph content and is suitable as an exclusion predicate, subject to review of its complete code-point ranges.

## Implementation guardrails

- Register a separate hook for only the 10-parameter drawText overload.
- Do not change the existing font hook or the 9-parameter overload.
- Read `args[8]` as Rect and test its center against the current frame's RectF list.
- Exclude icon/special glyph text before changing `args[4]`.
- Do not tint every RectF blindly: the list is populated by rounded drawRect calls and may include non-key rounded surfaces. Add conservative geometry/text checks or a stronger key-only discriminator before shipping.
- Keep the hook fail-open: registration or callback exceptions must leave original text color untouched.
- Do not package or label an unchanged round-trip APK as a functional style build.

## Remaining verification

- Review the complete `isIconText` code-point ranges.
- Establish a key-only discriminator for the rounded rectangles (or correlate the text bounds with known key geometry) so toolbar/candidate text cannot be unintentionally recolored.
- Determine the intended text color from the target theme screenshot/resources rather than borrowing the plugin's background tint setting.
- Assemble the Smali patch and run the GitHub round-trip build before any device installation.
