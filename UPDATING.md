# Updating the cask for a new release

Done by hand after each release of 3D Butler.

1. Wait until the release workflow has attached `3D-Butler-<version>.dmg` to the GitHub release.
2. Get the checksum, either from the release page (the "sha256:" next to the DMG) or from the file:

   ```sh
   curl -sSfL -o /tmp/3D-Butler.dmg \
     https://github.com/UrsKR/3dbutler/releases/download/v<version>/3D-Butler-<version>.dmg
   shasum -a 256 /tmp/3D-Butler.dmg
   ```

3. In `Casks/3dbutler.rb`, set `version` to the new version and `sha256` to the checksum.
4. Check the cask: `brew style Casks/3dbutler.rb`.
5. Commit and push. `brew upgrade --cask 3dbutler` then installs the new version.
