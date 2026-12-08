# Round 2 — rounded-rectangle classification

## Source-backed findings

The plugin's `drawRect` callback does not record every rectangle. It records a rectangle only when:
- key-corner radius setting is positive;
- the rectangle passes minimum-size checks (both dimensions at least 8 px);
- the rectangle is not wider than 30% of the owning View width;
- the owning object is a View with positive width and height;
- the existing skip-reason classifier does not reject it.

The skip-reason classifier explicitly rejects:
- `candidateArea`: normalized radius ratio between 0.06 and 0.09;
- `nativeRound`: radius is already at least 8x the density;
- `bigSquareIcon`: near-square shape (aspect ratio 0.8–1.25) with both dimensions greater than 18% of the view dimensions.

The list is named `keyCornerRects`, but these filters do NOT prove that every stored rectangle is a physical keyboard key. Other small rounded controls may still qualify. Therefore list membership alone is not a safe discriminator for recoloring text.

The list is cleared by a separate callback registered on the view's `onDraw` path, and rectangles are added from the native `drawRect` callback. The intended collection is frame-scoped, but exact ordering relative to every native text draw still needs confirmation from the actual hook registration order and call path.

## Safe next-step design

Before enabling any text recoloring:
1. Inspect hook registration order for the onDraw clear callback versus native drawRect/drawText calls.
2. Require the text bounds center to fall inside a candidate RectF with a small inset margin.
3. Add a conservative key-shape filter using the known key geometry from the target layout (relative width/height ranges), not merely list membership.
4. Initially add diagnostic counters/logging only, or gate the recolor behind a dedicated disabled-by-default setting.
5. Only enable the color change after the candidate match set is confirmed not to include toolbar/candidate text.

No functional Smali patch was applied in this round.
