# Round 26 — integrate palette rewrite into the active fillRect hook

## Runtime evidence
The 2026-12-09 20:42 LSPosed capture shows:
- `fillRectRound` after-callbacks execute in the target process.
- `NijingKeyFillColor HOOK_REGISTERED` is logged.
- No `NijingKeyFillColor CALL` or `REWRITE` callback is observed.
- The key geometry remains the previously mapped 1200x978 layout.

## Change
Move the diagnostic color rewrite into `DrawTraceHook.beforeHookedMethod`, gated to the existing `fillRectRound` channel. This ensures the rewrite is part of the same hook registration already proven to execute. Remove the separate palette-hook registration from `DrawTraceInstaller`.

The callback mutates the copied argument array before `XpHooker` calls `Chain.proceed(args)`. The `XpHooker` implementation compares the callback args with the original and forwards the modified array when changed.

## Diagnostic mapping
- Enter key at x=983,y=583: green `0xFF00FF00`
- Other right rail keys: magenta `0xFFFF00FF`
- Left rail at x=13: magenta `0xFFFF00FF`
- Bottom function keys at y=780 and x=233/385/831: yellow `0xFFFFFF00`

These are diagnostic colors only, not the final theme palette.

## Validation gate
Do not distribute/install until the DEX round-trip workflow succeeds and the rebuilt APK is inspected for the before-callback method, the rewrite log string, and removal of the duplicate installer registration.
