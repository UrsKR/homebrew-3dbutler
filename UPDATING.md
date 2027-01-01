# Updating the cask for a new release

3D Butler's release workflow does this by itself: once the files for macOS and Linux are attached to a release, it tests
the cask with them on Linux. If that works, its job "Homebrew cask" enters the version and the checksums in
`Casks/3dbutler.rb` and pushes the change to this tap.

## If the job has failed

The run on GitHub names the reason. Once it is solved, choose "Re-run failed jobs" there.

- If the build for macOS or Linux or the test of the cask has failed, the cask keeps the previous version on both systems.
- "Error in libcrypto" or "Permission denied" while getting the tap: the secret `HOMEBREW_TAP_KEY` of the repository 3dbutler
  has to be the whole private key in OpenSSH format, without a passphrase. Its public key belongs to the deploy keys of
  this tap, with write access.

## By hand

Only needed if the job cannot be repeated.

1. Get the checksums, either from the release page (the "sha256:" next to each file) or from the files:

   ```sh
   release=https://github.com/UrsKR/3dbutler/releases/download/v<version>
   curl -sSfL $release/3D-Butler-<version>.dmg | shasum -a 256
   curl -sSfL $release/3D-Butler-<version>-x86_64.flatpak | shasum -a 256
   ```

2. In `Casks/3dbutler.rb`, set `version` to the new version, `arm` and `intel` both to the checksum of the `.dmg` file, and
   `x86_64_linux` to that of the `.flatpak` file. The job expects exactly this form of the entries.
3. Check the cask: `brew style Casks/3dbutler.rb`.
4. Commit and push to a branch of this tap. In the repository 3dbutler, start the workflow "Homebrew cask test" with this
   branch ("Actions" > "Homebrew cask test" > "Run workflow").
5. If it passes, merge the branch into `main`. `brew upgrade --cask 3dbutler` then installs the new version.
