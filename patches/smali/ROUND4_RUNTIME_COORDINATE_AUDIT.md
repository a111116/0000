# Round 4 — runtime coordinate and callback ordering audit

Inspected exact Smali from the successful plugin 2.10.12 round-trip artifact.

## Confirmed callback behavior

- `cornerClearHook$1.beforeHookedMethod` clears the static `keyCornerRects` list and resets `keyLayerSave` to -1.
- The same callback is registered on `View.onDraw`; a best-effort registration is also made for `dispatchDraw`.
- `drawRectHook$1.beforeHookedMethod` reads drawRect arguments 0–3 as left, top, right, bottom; argument 4 is color; argument 6 is corner radius.
- It rejects transparent/black RGB-zero colors, rectangles smaller than 8 px, missing/non-View receivers, views with zero dimensions, and rectangles wider/taller than 30% of the receiver View.
- If configured corner radius is positive, it appends a RectF using the raw integer coordinates converted directly to float. No density conversion or view-location offset is applied to these stored coordinates.
- The same drawRect callback then applies its own light/dark key surface color logic; that setting changes background fill color and is not text color.

## Important correction to the geometry heuristic

The drawRect hook's 30% test is a maximum bound, not a key classifier. It does not check for the 19–24% width / 22–28% height signature proposed in Round 3. That narrower profile remains a hypothesis derived from XML weights, not a runtime-verified key signature.

The clear callback runs in the View drawing lifecycle, while drawRect and drawText are native-to-Java callbacks during native drawing. This is consistent with a frame-local collection, but a separate `onDraw`/ `dispatchDraw` callback and nested view drawing mean that a single global static list may be cleared by nested drawing. Do not assume a globally stable list across nested Views.

## Safe implementation conclusion

Do not ship the text recolor hook using the global list as the only condition yet. A robust implementation needs one of:
1. a view-scoped collection keyed by the exact KeyboardView instance and drawing pass; or
2. a runtime diagnostic that records drawRect/drawText bounds and receiver identity, then confirms the central key match signature on-device.

The existing code's text font hook proves the 10-parameter overload can be intercepted, but does not prove the drawText receiver is the same View or that its Rect coordinates use the same origin as drawRect. This must be established before matching rectangles.

No functional Smali patch was applied in this round.
