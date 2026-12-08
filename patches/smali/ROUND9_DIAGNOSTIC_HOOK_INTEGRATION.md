# Round 9 — diagnostic hook integration audit

## Existing plugin integration points

Inspected the released 2.10.12 plugin Smali exported by the successful round-trip workflow.

### Hook registration

- `InputTweaksHook.hookFontReplacement(ClassLoader)` calls the private `installDrawTextFontHook(ClassLoader)`.
- That method resolves `com.bytedance.android.input.keyboard.KeyboardView` and registers hooks by exact reflection signatures with `XposedBridge.hookMethod(Member, XC_MethodHook)`.
- The existing font callback is `InputTweaksHook$installDrawTextFontHook$replaceTypeface$1`. Its `beforeHookedMethod` only handles font selection and writes the Typeface argument; it is not suitable for diagnostic logging and should remain untouched.
- The two existing `drawText` overloads are registered independently:
  - 10 parameters: String, Typeface, int, int, int, boolean, float, float, Rect, boolean.
  - 9 parameters: String, Typeface, int, int, boolean, float, float, Rect, boolean.
- The 9-parameter overload does not have the same explicit color argument. A diagnostic must distinguish the overloads and must not interpret its argument 4 as a color.

### Configuration and logging

- `DoubaoStyleModule` obtains remote preferences using `XposedModule.getRemotePreferences("config")`.
- Those preferences are attached to `XpCore` and `SwipeConfig`.
- `SwipeConfig.getPrefs$app()` provides the effective preferences object, with its own app/host/remote preference resolution.
- Existing logging is available through `com.hook.doubaoime.style.xp.XpLog` and `XposedBridge.log(String)`.
- The font replacement callback itself logs errors through `XposedBridge.log`.

## Recommended diagnostic design

Do not alter the existing font callback. Add a separate installer and separate callback classes for:

1. `KeyboardView.drawRect(int,int,int,int,int,int,float)`
2. `KeyboardView.drawText(String,Typeface,int,int,int,boolean,float,float,Rect,boolean)`
3. `KeyboardView.drawLinerGradientText(String,Typeface,int,int,int,int,int,boolean,float,float,Rect,boolean)`

The 9-argument `drawText` overload can be observed separately if needed, but it must not be merged with the 10-argument overload's argument interpretation.

### Default-off gate

Use a dedicated Boolean preference key such as `diag_draw_trace`, defaulting to `false`, read from `SwipeConfig.INSTANCE.getPrefs$app()`. If preferences are unavailable or the read throws, treat the diagnostic as disabled. Do not turn it on implicitly from the normal font-replacement setting.

The hook installer should return before registering any diagnostic callback unless this key is explicitly true. This keeps the released behavior unchanged by default. The exact lifecycle point must be checked in the module before implementing the read: remote preferences are attached in module initialization, and the diagnostic installer must only run after that attachment is complete.

### Safe capture fields

For each call, capture only:
- method channel and overload;
- receiver identity using `System.identityHashCode(param.thisObject)`;
- monotonically increasing sequence number;
- primitive rectangle coordinates, color, and radius for `drawRect`;
- Rect bounds for text calls, including null status;
- text length only (never the text itself);
- thread name or ID if useful.

Do not change `param.args`, result, Canvas state, colors, Typeface, or any view state. Avoid logging actual text because it may contain private user input.

### Bounded logging

Use a process-local atomic counter and stop after a small fixed cap (suggested 200 events per process). Log one final cap-reached marker, then remain silent. Catch diagnostic exceptions inside each callback so tracing cannot disrupt keyboard drawing. Do not share or clear `BlurAndCornerHook.keyCornerRects`; that list is not a semantic key registry and is reset by existing drawing lifecycle callbacks.

### Runtime interpretation limits

- Receiver identity can establish whether calls target the same Java KeyboardView instance.
- Sequence and argument snapshots can establish observed call order and bounds during a real keyboard frame.
- They do not, by themselves, prove semantic identity of individual keys. Correlation with the known pinyin9 layout still needs geometric and visual validation.
- Rect bounds may be layout/clipping bounds rather than tight glyph bounds.
- Coordinate equality across channels must be measured, not assumed.

## Implementation status

This is an integration/design audit only. No executable Smali was added. The safe next implementation step is to add the three independent callback classes plus one installer behind the default-off preference, then assemble the plugin through the existing GitHub Actions round-trip workflow and inspect the resulting Smali/DEX build status before any device test.
