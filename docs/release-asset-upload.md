# Upload the Doubao beautification plugin to a GitHub Release

This project uses the plugin APK as a Release asset so the Actions workflow can download it without committing the binary into Git history.

## Expected asset

- Release tag: `input-plugin-2.10.12`
- Asset filename: `doubao-beautification-2.10.12.apk`
- Source: the user-provided `豆包美化_2.10.12.apk`

## Upload steps

1. Open [Releases](https://github.com/a111116/0000/releases) in the `a111116/0000` repository.
2. Choose **Draft a new release** (or edit the draft for tag `input-plugin-2.10.12`).
3. Set the tag to `input-plugin-2.10.12`.
4. Upload the plugin APK and name the uploaded asset exactly `doubao-beautification-2.10.12.apk`.
5. Publish the release. The repository is public, so the release asset will be publicly downloadable.

Do not upload the original Doubao IME APK, user data, signing keys, or any private credentials.

## Run the validation workflow

1. Open **Actions** → **Doubao plugin DEX round-trip validation**.
2. Choose **Run workflow** on branch `doubao-style-work`.
3. Keep the default inputs:
   - `release_tag`: `input-plugin-2.10.12`
   - `asset_name`: `doubao-beautification-2.10.12.apk`
4. Start the run and wait for it to finish.
5. Download artifact `doubao-plugin-dex-roundtrip-test-only`.

## Important

The current workflow only checks that the plugin's primary DEX can be disassembled and reassembled, then packages and test-signs the APK. It does **not** yet contain the Nijing appearance patch. The output is a toolchain validation artifact, not a finished module; do not install it as the final result.
