# homebrew-lanwhisk

Homebrew tap for [LanWhisk](https://github.com/MilosRandelovic/lanwhisk), a native macOS LAN scanner for seeing which devices are on your network and the identity information they make available.

## Install

```sh
brew tap MilosRandelovic/lanwhisk
brew trust MilosRandelovic/lanwhisk
brew install --cask lanwhisk
```

Allow Local Network access when macOS asks on the first scan.

## Update

```sh
brew update
brew upgrade --cask lanwhisk
```

Homebrew refreshes taps only once a day by default, so `brew update` first makes sure `brew upgrade` sees a version the tap has offered since Homebrew last refreshed it.

## Uninstall

```sh
brew uninstall --cask lanwhisk
```

Add `--zap` to remove saved device names and settings as well. A Fingerbank API key, if you saved one, stays in the Keychain until you delete it in the app or in Keychain Access.

The cask downloads `LanWhisk.zip` from the app repository's GitHub Releases. Its version and checksum are updated automatically by that repository's release workflow.
