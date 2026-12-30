class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.68"
  license :cannot_represent

  # This block is why `brew install` needs no Xcode or Command Line Tools.
  # `FormulaInstaller#install` only reaches `perform_build_from_source_checks`
  # and `UnbottledError` when `pour_bottle?` is false, and on macOS that check
  # list includes `check_xcode_minimum_version` -- so without a bottle Homebrew
  # demanded a current multi-gigabyte Apple toolchain purely to unpack an
  # already-notarized tarball, and failed outright one Xcode release behind.
  #
  # `cellar: :any_skip_relocation` is load-bearing, not cosmetic: it is what
  # makes `pour` skip `relocate_dynamic_linkage`, which rewrites install names
  # and ad-hoc re-signs -- destroying the Developer ID signature and the
  # notarization this pipeline paid for.
  #
  # `rebuild` is pinned at 0 and must stay there. `Bottle::Filename#extname`
  # splices it into the asset name, and the release that name points at is
  # immutable, so a bumped counter would send every install to an asset that
  # can never be uploaded. A bad bottle is fixed forward with a new patch.
  #
  # The `on_macos`/`on_linux` stanzas below remain the fallback for a tag this
  # Homebrew does not know -- not for a failed fetch, which raises.
  bottle do
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.68"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fbc34e3162512922773d2af9702b20f57ca9c61bd334cbb3e96a3f21b08edd0a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "fbc34e3162512922773d2af9702b20f57ca9c61bd334cbb3e96a3f21b08edd0a"
    sha256 cellar: :any_skip_relocation, big_sur: "2d4b801c89d83f43a980ede70a271e83eb264ebcfbe313a4a4c3637e484c5b99"
    sha256 cellar: :any_skip_relocation, sequoia: "2d4b801c89d83f43a980ede70a271e83eb264ebcfbe313a4a4c3637e484c5b99"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "33116e7d2fa12dfd8aae171b76d5eb03a8c96ba7e2b5779222fa1e6090bac143"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.68/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "9c8400d93aa8d005e8050d21ff1c970a7119477778f9bc69a9b2b0b262fb6828"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.68/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "ed5c6ed6f54a3e60a320069bee4b496cb41633e45ac101a4b27ad544227b748f"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.68/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "4dfe926130fd350f2b14fb5ff01482466b01aed1c0235644295d296f56d5a0d0"
    depends_on arch: :x86_64
  end

  def install
    bin.install "shipd"
  end

  def caveats
    "This legacy release is not Developer ID signed or notarized." if version == Version.new("0.1.0")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shipd --version")
  end
end
