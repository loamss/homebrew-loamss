# Loamss Homebrew formula.
#
# Source of truth lives in this repo. The companion tap repo at
# github.com/loamss/homebrew-loamss mirrors this file on every
# release so users can `brew tap loamss/loamss && brew install loamss`
# without needing to know the formula's exact URL.
#
# Mirror sync: a release-workflow step (.github/workflows/release.yml,
# update-homebrew-tap job) commits this file's updated version + SHAs
# to the tap repo automatically on every `v*` tag push.
#
# Auditing: the SHA256s here MUST match the .sha256 companion files
# uploaded alongside each release asset. The release workflow
# generates both from the same `shasum -a 256` invocation, so a
# mismatch indicates either a tampered tarball or a stale formula
# — investigate before merging.
class Loamss < Formula
  desc "Personal data infrastructure: one boundary for every AI tool"
  homepage "https://github.com/loamss/loamss"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/loamss/loamss/releases/download/v#{version}/loamss-v#{version}-darwin-arm64.tar.gz"
      sha256 "c3aee9937266e82997c5b20429d6591c395cfbf8b01eef18d54953222fee093f"
    end
    on_intel do
      url "https://github.com/loamss/loamss/releases/download/v#{version}/loamss-v#{version}-darwin-amd64.tar.gz"
      sha256 "059de52a9081156056ee7bf3e530eaf095a1bbc9b18295eaa9fc46d201d18dad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loamss/loamss/releases/download/v#{version}/loamss-v#{version}-linux-arm64.tar.gz"
      sha256 "e444f5e57b6e92beeddfe30c3a789a00a90b30035cc247657575736ef167bd8f"
    end
    on_intel do
      url "https://github.com/loamss/loamss/releases/download/v#{version}/loamss-v#{version}-linux-amd64.tar.gz"
      sha256 "215f87ce9a7a997221d86b34eb31e305cb94f22337b7f8740743d53f236379e8"
    end
  end

  def install
    # The tarball contains a `loamss-vX.Y.Z-os-arch/` directory with
    # the binary plus LICENSE + README. Homebrew has already
    # extracted + cd'd into that directory by the time `install`
    # runs, so the binary is at ./loamss.
    bin.install "loamss"
    # Surface the bundled docs so `brew info loamss` and
    # `loamss --help` aren't the only hints a user has.
    doc.install "README.md", "LICENSE"
  end

  test do
    # Smoke test: the binary should at least report a version
    # without crashing. Anything more interactive would need a
    # temp data dir + permission to bind 127.0.0.1, which
    # Homebrew's bottle-test sandbox doesn't grant.
    assert_match version.to_s, shell_output("#{bin}/loamss version")
  end
end
