# Agent Notes — homebrew-lanwhisk

This is the Homebrew cask tap for LanWhisk.

- `Casks/lanwhisk.rb` downloads `LanWhisk.zip` from GitHub Releases.
- Do not hand-edit `version` or `sha256`; the app repository's release workflow updates them.
- The cask installs `LanWhisk.app`.
- Run `brew style Casks/lanwhisk.rb` before committing.
