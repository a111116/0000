# DrawText hook installation: exact overload coverage

Further inspection of the supplied plugin DEX resolved
`InputTweaksHook.installDrawTextFontHook(ClassLoader)`.

It locates
`com.bytedance.android.input.keyboard.KeyboardView`, then uses
`Class.getDeclaredMethod("drawText", parameterTypes)` and registers the
same `replaceTypeface` callback on two overloads.

The two overloads are:
1. `drawText(String, Typeface, int, int, int, boolean, float, float, Rect, boolean)`
2. `drawText(String, Typeface, int, int, boolean, float, float, Rect, boolean)`

The registration code builds the parameter type arrays explicitly, makes the
methods accessible, and calls `XposedBridge.hookMethod(Member, XC_MethodHook)`.
Each overload has its own exception handler and log message.

## Patch implication

Do not alter the existing font callback's shared parameter-index logic to add
color handling. Instead, register a separate callback against overload 1 only.
This gives a stable, explicit target whose color parameter is argument index 4
and whose bounds Rect is argument index 8. Overload 2 is intentionally left
untouched.

Before writing the patch, preserve the original callback registration and its
error handling. The new registration should fail independently and log its
own diagnostic so a color-hook failure cannot disable font replacement.

The independent callback must still:
- skip null/non-String text and icon-font text;
- leave color unchanged if no usable key-bounds data is available;
- restrict changes to text bounds intersecting recorded key rectangles;
- avoid the candidate bar and toolbar by using the recorded key rectangles,
  not a global text-color replacement.

No functional Smali change or installable APK is claimed by this analysis note.
