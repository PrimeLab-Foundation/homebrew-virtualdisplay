# Homebrew distribution

This folder holds the Homebrew packaging for VirtualDisplay. `Casks/virtualdisplay.rb` is the source of truth for the cask; the `PrimeLab-Foundation/homebrew-virtualdisplay` GitHub repository — a Homebrew *tap*, i.e. a Git repo of formula/cask definitions Homebrew can pull from in addition to its built-in catalog — carries a copy of it and nothing else. The app itself is released from the **main** repository, `primelab-foundation/virtualdisplay`, as a zip attached to a `v<version>` tag.

## Installing (end users)

Once a release is published:

```sh
brew tap primelab-foundation/virtualdisplay
brew install --cask virtualdisplay
```

`brew tap primelab-foundation/virtualdisplay` clones `github.com/PrimeLab-Foundation/homebrew-virtualdisplay`; the `homebrew-` prefix is implied by Homebrew's tap naming convention.

**This install path has never been tested** — no release exists yet. Expect to find problems the first time it is used, and see [../README.md](../README.md) for what has and has not been verified.

The app is **not notarized** (no Apple Developer Program membership), so macOS blocks it on first open. The cask's `caveats` explain the one-time approval — right-click → Open, or "Open Anyway" in System Settings → Privacy & Security — along with the required Screen Recording and Accessibility permissions.

## Installing without a release

Build and install from source:

```sh
make install          # or: scripts/install.sh
```

This checks for the Xcode Command Line Tools, builds `dist/VirtualDisplay.app`, signs it, and installs it into `/Applications`. See [../docs/guides/installation.md](../docs/guides/installation.md) for the full walkthrough, including the required permissions and the Raspberry Pi receiver setup ([../pi/README.md](../pi/README.md)).

Installing this cask from a local path (`brew install --cask ./homebrew/Casks/virtualdisplay.rb`) only works once the release artifact its `url` points at exists.

## Cutting a release (maintainers)

One command builds, packages, verifies, and pins the cask:

```sh
scripts/release.sh
```

It reads `VERSION`, refuses to continue if the cask's `version` disagrees, runs `scripts/build.sh`, packages the bundle with `ditto -c -k --sequesterRsrc --keepParent` (the archive form that preserves the code signature), verifies the signature by extracting the zip again, computes the sha256, and writes the version and digest into `Casks/virtualdisplay.rb` in place of the `sha256 :no_check` placeholder. It publishes nothing — it prints the `gh release create` and tap-update commands for the maintainer to run.

The full checklist, including what to do if this project ever gets a Developer ID and turns on notarization, is in [../docs/guides/release.md](../docs/guides/release.md).

Keep the cask `version` in lockstep with the repository `VERSION` file.
