# Round 14 — original APK KeyboardView DEX method inventory

This round parses the original user-provided Doubao 1.5.8 APK directly. The target class is in `classes2.dex`, not `classes.dex`.

APK: `doubaoime_v1.5.8_100508018_official_arm64_release.apk`
Class: `Lcom/bytedance/android/input/keyboard/KeyboardView;`
DEX: `classes2.dex`

## Confirmed drawing methods declared on KeyboardView

All of the following methods are declared directly on this class (not inherited), so the name-aware helper's declared-method scan is appropriate.

| Method | Access | Exact JVM descriptor |
|---|---|---|
| `drawRect` | public | `(IIIIIIF)V` |
| `drawText` (10 parameters) | public | `(Ljava/lang/String;Landroid/graphics/Typeface;IIIZFFLandroid/graphics/Rect;Z)V` |
| `drawText` (9 parameters) | private | `(Ljava/lang/String;Landroid/graphics/Typeface;IIZFFLandroid/graphics/Rect;Z)V` |
| `drawLinerGradientText` | public | `(Ljava/lang/String;Landroid/graphics/Typeface;IIIIIZFFLandroid/graphics/Rect;Z)V` |

The gradient method's exact signature is now confirmed from the original class metadata; it is no longer necessary to defer it based on uncertainty.

## Other relevant declared methods

- `drawImage(Bitmap, Rect, Rect, int)`
- `drawGif(Movie, long, Rect)`
- `drawLine(int, int, int, int, int, int, int)`
- `drawShadow(int, int, int, int, float, float, float, float, int, float)`
- `drawXYAxisShadow(int, int, int, int, float, float, float, float, int, float, float)`
- three `fillRect` overloads.

These should remain out of the first diagnostic patch unless later evidence shows they are required.

## Safe registration list

The first diagnostic build can now register four exact methods:
1. `drawRect(int,int,int,int,int,int,float)`
2. `drawText(String,Typeface,int,int,int,boolean,float,float,Rect,boolean)`
3. `drawText(String,Typeface,int,int,boolean,float,float,Rect,boolean)`
4. `drawLinerGradientText(String,Typeface,int,int,int,int,int,boolean,float,float,Rect,boolean)`

For each registration:
- specify the exact method name;
- specify the fully qualified parameter tokens;
- pass `false` for the helper's broad signature-only fallback;
- keep the two drawText overload callbacks distinct;
- log only parameter metadata and Rect coordinates, never the text string.

## Important implementation caution

The 9-parameter drawText method is private and its overload does not contain the same explicit text-color parameter as the 10-parameter method. The callback must not interpret its argument index 4 as a color. The gradient method has two color arguments and a Rect at index 10; record these as separate gradient endpoints.

## Result

The target method inventory and exact descriptors are verified against the original APK's DEX metadata. This is a source-level confirmation only; it does not yet prove runtime invocation frequency or coordinate-space equivalence between drawing channels.
