# Doubao 2.10.12 plugin hook inspection

This phase continues the Nijing visual patch work against the user-provided
`豆包美化_2.10.12.apk` plugin. The APK is already present in the ChatGPT
Library and has been unpacked locally for static inspection; it does not need
to be uploaded to ChatGPT again.

## Verified technical direction

- The plugin's existing `KeyboardView.drawRect(int,int,int,int,int,int,float)`
  hook matches the Doubao 1.5.8 drawing method signature.
- The existing drawRect hook already adjusts key corner radius and colors and
  records key rectangles for later drawing.
- The plugin already hooks both drawText overloads for typeface replacement.
- The 10-argument drawText overload uses argument index 4 as its text color and
  argument index 8 as its text bounds. The 9-argument overload has a different
  argument layout and must not receive the same positional edit.
- The native drawing path uses KeyboardView.drawRect/drawText; XML resource
  replacement alone was previously ineffective for the user's test build.

## Next patch target

Add a narrowly scoped key-label color treatment to the 10-argument drawText
hook only. It must:
1. preserve toolbar/icon glyph colors by using the existing icon-text filter;
2. limit recoloring to text bounds that intersect the recorded key rectangles;
3. leave candidate text and other non-key labels untouched;
4. avoid writing argument index 4 for the 9-argument overload;
5. preserve the existing font replacement behavior.

The 12-argument drawLinerGradientText method is a separate path. It must be
inspected before changing its gradient colors; do not assume all key labels use
the ordinary drawText overload.

## Build/inspection workflow

The `doubao-plugin-roundtrip.yml` workflow now exports the targeted Smali
sources for InputTweaksHook, BlurAndCornerHook, TransparentHook, and
DoubaoStyleModule as a workflow artifact, alongside the DEX round-trip APK.
This is an inspection artifact only. It is not a functional Nijing patch and
must not be installed as the finished module.

The workflow still expects the plugin APK to be attached to this repository's
GitHub Release with the configured asset name. The ChatGPT Library copy is
already available for analysis, but the current GitHub connector does not expose
a binary Release-asset upload action.
