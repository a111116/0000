# ROUND31 — Nijing asset-rendering path audit

## Scope
Read-only continuation after Round30. No visual Smali patch and no new device test requested in this round.

## Source evidence
- The user's Nijing theme preview is a complete 9-key layout with white rounded central keys, pale gray function keys, dark blue labels/icons, and a pale gray keyboard canvas.
- The resource audit in `AUDIT_REPORT.txt` states that 65 theme assets have zero exact MD5 matches in Doubao 1.5.8; 58 do match the older 1.5.6 APK. Therefore the 1.5.8 target does not already contain this theme's images.
- The Stage 8 overlay explicitly adds `normalimage`/`pushedimage` declarations to the relevant style classes and adds `bkcolor="#F6F6F6"` to `cls_input_kbd9`. It also maps separate 9-key styles for normal/pressed key, function, enter, backspace, space, and Chinese/English controls.
- The Stage 10 diagnostic report says a ButtonChar GHI probe using new PNG normalimage/pushedimage did not display. This rules out simply adding image attributes to ButtonChar as a sufficient fix.
- The Stage 11 package tried an APK-native `voice_space.gif` on ButtonChar; the Stage 12 package changed the hidden generic Button's visibility to test the generic Button image channel. The retrieved conversation history contains no user-reported Stage 12 result, so that result remains unknown and must not be assumed.
- The existing runtime draw trace has confirmed that the nine central key backgrounds are called through `fillRectRound`, with bounds:
  - x=233..467, 483..717, 733..967
  - y=190..369, 387..565, 583..762
  and color `0xFFFFFFFF`.
- The same trace confirms side/bottom control geometry and that `drawRect` does not contain the central key surfaces. Round26 color interception is known to work, but it only changes flat fill colors and cannot recreate the theme PNG's soft shadow, anti-aliased rounded artwork, pressed states, or embedded icons.

## Important correction
The Stage 8 style overlay is a real image-style mapping, not just a palette file. However, ButtonChar's failed single-key image probe means that the existence of `normalimage` attributes in style XML does not prove those images reach the actual drawing surface. The unresolved point is the runtime image-rendering route, not the PNG files or their palette.

## Next safe investigation
Inspect the original `KeyboardView` methods `drawImage(Bitmap, Rect, Rect, int)` and `drawGif(Movie, long, Rect)` as separate runtime channels. They are declared in the original class inventory, but have not yet been instrumented in the current draw trace. A bounded observational hook can establish whether any bitmap/GIF calls occur while the pinyin9 keyboard is drawn, and record only bitmap dimensions, source/destination Rects, flags, and GIF frame timing. Do not mutate bitmaps, Rects, colors, or layout state in that diagnostic.

If no image calls occur for key surfaces, investigate the style/image attribute parser and native fill pipeline rather than repeatedly replacing PNGs. If image calls do occur, correlate their destination bounds with the known nine-key grid before attempting a per-key replacement.

## Validation boundary
No claim is made that Stage 12 generic Button GIF rendering succeeded. No new APK has been produced in this round. Round26 remains the known working color-hook baseline; Round30 remains a diagnostic-only build and is not a visual fix.
