# Round 27 — Nijing resource palette on the proven Round 26 hook

## Source-derived palette
Values are read from the uploaded `doubao158_nijing_resource_overlay.zip`:
- Keyboard background `bj.png`: opaque RGB(246,246,246), ARGB `0xFFF6F6F6`.
- Default key `9zm.png`: opaque white `0xFFFFFFFF` (left unchanged).
- Function-key assets `9123.png`, `9sc.png`, `9cs.png`, `9s0.png`, `9fu.png`: opaque RGB(232,232,232), ARGB `0xFFE8E8E8`.
- Enter asset `9hc.png`: opaque RGB(210,210,210), ARGB `0xFFD2D2D2`.
- Pressed assets `9123a.png`, `9sca.png`, `9hca.png`, `9kga.png`: primary opaque fill RGB(72,81,92), ARGB `0xFF48515C`.
- Space asset `9kg.png`: primary opaque fill RGB(232,232,232), with the embedded SPACE lettering in blue.

## Runtime mapping
Keep the proven Round 26 `DrawTraceHook.beforeHookedMethod` integration and replace diagnostic colors:
- Background rectangle at x=0,y=0 → `0xFFF6F6F6`.
- Enter rectangle at x=983,y=583 → `0xFFD2D2D2`.
- Left rail x=13, right function rail x=983, and bottom function rectangles at y=780 with x=233/385/831 → `0xFFE8E8E8`.
- Main letter keys remain native white.

This is a color-only first pass. The PNG assets also contain shadows, rounded-corner masks, pressed-state artwork, and embedded space lettering; those details are not reproduced by a flat fill-color hook. Pressed-state and icon/text styling require separate verified drawing paths.

## Validation
The updated Smali must assemble and pass the existing DEX round-trip workflow. Runtime appearance still requires a user-device check; successful build is not proof of visual correctness.
