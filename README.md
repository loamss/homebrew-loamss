# homebrew-loamss

Homebrew tap for [**Loamss**](https://github.com/loamss/loamss) —
the self-hosted permission boundary, memory, and audit ledger for
your AI tools.

## Install

```bash
brew tap loamss/loamss
brew install loamss
```

Works on macOS (Apple Silicon + Intel) and Linux (arm64 + amd64 —
Homebrew has been Linux-native since 2019).

Then start the daemon and open the dashboard:

```bash
loamss start --open
```

On a fresh install you'll land on the three-minute first-run
wizard.

## What's in here

Just one formula: `Formula/loamss.rb`. It pulls release tarballs
from [github.com/loamss/loamss](https://github.com/loamss/loamss)
and verifies them against bundled SHA256s.

## How this tap stays current

This repo is **machine-mirrored** from
[`homebrew/Formula/loamss.rb`](https://github.com/loamss/loamss/blob/main/homebrew/Formula/loamss.rb)
in the main Loamss repo. Every stable release tag in the main repo
triggers a workflow that rewrites the formula's version + SHA256s,
then pushes the update here. So:

- **Don't edit `Formula/loamss.rb` directly here** — your change
  will be clobbered on the next release.
- File issues / PRs against
  [loamss/loamss](https://github.com/loamss/loamss) instead — the
  main repo is the source of truth for the formula.

## Verifying a release manually

Every release ships `.sha256` companion files alongside each
tarball. To check before installing:

```bash
VER=v0.1.0
ARCH=darwin-arm64    # or linux-amd64, etc.
curl -L -O https://github.com/loamss/loamss/releases/download/$VER/loamss-$VER-$ARCH.tar.gz
curl -L -O https://github.com/loamss/loamss/releases/download/$VER/loamss-$VER-$ARCH.tar.gz.sha256
shasum -a 256 -c loamss-$VER-$ARCH.tar.gz.sha256
```

The same SHAs appear in `Formula/loamss.rb`. A mismatch means
either a tampered tarball or a stale formula — open an issue on
the main repo before installing.

## License

Apache-2.0, same as the main Loamss repo. See
[`LICENSE`](https://github.com/loamss/loamss/blob/main/LICENSE).
