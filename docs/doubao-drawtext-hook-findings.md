# DrawText hook: bytecode findings and safe patch boundary

Static inspection of the supplied 2.10.12 plugin DEX confirms that the existing
font replacement callback is:

`InputTweaksHook$installDrawTextFontHook$replaceTypeface$1.beforeHookedMethod(XC_MethodHook.MethodHookParam)`

The callback obtains `param.getArgs()`, reads the text argument, and calls the
existing `InputTweaksHook.isIconText(String)` filter before font replacement.
It also has guarded paths that reset the `fontReplacing` flag. A color patch
must preserve those early-return and exception paths.

The target Doubao 1.5.8 10-argument native drawing API is:

`KeyboardView.drawText(String, Typeface, int, int, int, boolean, float, float, Rect, boolean)`

Confirmed argument positions for that overload:
- index 0: text
- index 1: Typeface
- index 2: text size/related integer parameter
- index 3: additional integer parameter
- index 4: text color
- index 8: text bounds Rect

Do not apply index 4 to the 9-argument overload:
`drawText(String, Typeface, int, int, boolean, float, float, Rect, boolean)`.
Its parameter positions differ.

## Proposed implementation sequence

1. Keep the existing two drawText hooks and font replacement callback intact.
2. Add a separate after/before callback only for the 10-argument overload, or
   add a helper call after the existing icon-text exclusion branch.
3. Exclude icon text before touching color.
4. Use the recorded key rectangles from
   `BlurAndCornerHook.access$getKeyCornerRects$p()` to restrict the color
   change to text whose bounds intersect a key rectangle. If the rectangle
   list is empty or bounds are unavailable, leave the original color.
5. Start with a fixed deep-blue test color matching the target theme. Make the
   color configurable only after the first hook is verified.
6. Inspect the 12-argument `drawLinerGradientText` path separately. Its color
   arguments are gradient endpoints and must not be overwritten as though they
   were the ordinary text-color argument.

## Safety checks before producing an installable APK

- Smali assembly must succeed.
- DEX must pass round-trip validation.
- APK must be zip-aligned and signed.
- The module package name and Xposed scope must remain unchanged.
- The output must be labeled as a test build until installed and visually
  verified on the user's device.
