# Homebrew tap for 3D Butler

[3D Butler](https://github.com/UrsKR/3dbutler) is a locally run manager for 3D printing models.
This tap installs its application for macOS and Linux with [Homebrew](https://brew.sh).

## Install

```sh
brew install --cask urskr/3dbutler/3dbutler
```

On macOS: 3D Butler is not signed by Apple. On the first start, macOS refuses to open it: open
System Settings > Privacy & Security and click "Open Anyway" once.

On Linux: 3D Butler is installed as a Flatpak for your user account. This needs Flatpak and an x86-64 processor.

## Update

```sh
brew upgrade --cask 3dbutler
```

## Uninstall

```sh
brew uninstall --cask 3dbutler
```

Your settings stay. To remove them as well, use `brew uninstall --zap --cask 3dbutler`.
Your model library is never touched.
