# ROUND32 — KeyboardView drawImage runtime trace

## Change
Added a bounded, observational hook for the original target method:
`drawImage(android.graphics.Bitmap, android.graphics.Rect, android.graphics.Rect, int)`.

The callback runs after the original method and records:
- bitmap width and height;
- source Rect;
- destination Rect;
- integer drawing flags.

The callback does not modify the bitmap, either Rect, any argument, or the return value. It records at most 100 calls.

Registration result is logged as either:
- `[DoubaoImageTrace] REGISTER_OK drawImage`
- `[DoubaoImageTrace] REGISTER_FAILED drawImage`

## Build validation
- Workflow run: 48330934458 (run 63)
- Commit: f3087b20a918f2830e6c019fbb689ccfe794c9a7
- Result: successful
- Debug clone package: `com.hook.doubaoime.style.debug18`
- Target scope: `com.bytedance.android.doubaoime`
- APK SHA-256: `a2d33d6ebd7002785833821025fa3d10214d4f321ae3a55bfa589dd6d5489b92`
- APK size: 1,385,460 bytes

## Validation boundary
This is a diagnostic-only APK. It does not include any Nijing visual patch and should not be described as a visual fix. The trace only establishes whether and where KeyboardView bitmap drawing occurs at runtime. Round26 remains the known working color-hook baseline.
