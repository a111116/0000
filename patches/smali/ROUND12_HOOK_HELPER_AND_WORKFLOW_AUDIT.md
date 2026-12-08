# Round 12 — hook helper semantics and build-trigger audit

This round inspected the actual helper implementation and the workflow on the default branch.

## Important correction: signature-only helper is not sufficient

`HookTargets.hookMethodsBySignature(Class, List<String>, XC_MethodHook, String)` enumerates all declared methods and matches parameter types. Its signature list does not include a method name. It can therefore match unrelated methods that happen to have the same parameter list.

For the keyboard drawing hooks, use the plugin's name-aware helper instead:

`hookMethodByNameOrSignature(Class, String, List<String>, XC_MethodHook, String, boolean)`

The generated default bridge confirms the final boolean defaults to true. The implementation must pass the exact method name (`drawRect`, `drawText`, or `drawLinerGradientText`) as well as the parameter signature. Do not use the signature-only helper for these hooks.

The parameter matcher recognizes explicit primitive tokens including `int`, `float`, `boolean`, `long`, and `double`; reference parameters can use `@ref` or a fully qualified reference token, subject to the remaining matcher logic. Exact strings should be verified before constructing the parameter lists.

## Preference gate

The real `SwipeConfig.getPrefs$app()` implementation first returns `appPrefs` if present. Otherwise it checks host preferences, performs a migration attempt, and evaluates remote preferences. The diagnostic gate should call this accessor and then `SharedPreferences.getBoolean("diag_draw_trace", false)`. If the accessor or preference read throws, diagnostic registration must fail closed.

## Workflow trigger limitation

The current default-branch workflow `.github/workflows/doubao-plugin-roundtrip.yml` is triggered only by:
- release published;
- manual `workflow_dispatch`.

It does not have a `push` trigger. The available GitHub actions tools in this session do not expose a workflow-dispatch action. A commit to the working branch alone will not start the workflow, and the existing successful artifact is only a no-change round-trip.

## Safety decision

No diagnostic callback Smali is being added yet. First the name-aware helper's exact argument and logging behavior must be validated, and the workflow must be given a reproducible trigger path. Claiming an installable APK before those checks would be unsafe.
