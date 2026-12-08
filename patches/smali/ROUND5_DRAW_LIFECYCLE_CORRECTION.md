# Round 5 — lifecycle callback ordering correction

This round re-opened the exact plugin Smali callback from the successful round-trip artifact.

## Verified ordering

The callback is registered for both `KeyboardView.onDraw` and `ViewGroup.dispatchDraw`.

- `beforeHookedMethod` clears the static `keyCornerRects` list and resets `keyLayerSave` to -1.
- `afterHookedMethod` reads the collected rectangles and performs the configured corner/tint overlay work.

Therefore the earlier Round 4 wording that treated the list clear as a general drawing-pass boundary was incomplete. The clear occurs before each hooked lifecycle method; the after callback processes the rectangles after that method's original implementation. Since the callback is registered on two lifecycle methods, nested/overlapping drawing can still clear or process the shared static list between passes.

## Consequence for a text diagnostic

A diagnostic that samples the list only from a later lifecycle callback cannot reliably associate every rectangle with a particular text call. It must capture the actual receiver identity and arguments at the moment each native-to-Java draw call is intercepted. At minimum, record:
- receiver object identity (identity hash is diagnostic only; retain weak identity references if correlating live objects);
- draw method overload;
- drawRect bounds, color, and radius;
- drawText bounds and color;
- drawLinerGradientText bounds and both gradient colors;
- call order within the current draw invocation.

No coordinate-space equivalence is assumed until confirmed from runtime records. The geometry ratios in Round 3 remain only a candidate filter.

## Gradient text status

The plugin's existing font hook only registers the two `drawText` overloads. It does not register `drawLinerGradientText`. The original Java bridge exposes a separate gradient-text method, and native code contains its method name/signature. Static inspection performed so far does not establish whether the nine-key pinyin layout actually uses this gradient method. The diagnostic must observe it too, rather than silently assuming all key labels use the plain-text overload.

## Safety boundary

This remains an audit specification, not a functional patch. No recoloring is enabled. The next code change should be a no-op diagnostic callback with logging disabled by default and a narrowly scoped opt-in switch, so it cannot alter rendering when disabled.
