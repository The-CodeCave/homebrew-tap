class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.64"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.64"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d661b0ff749e5720ccd75279cab0a762e3adbc9f8b5b2832e1895c79903e03a4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d661b0ff749e5720ccd75279cab0a762e3adbc9f8b5b2832e1895c79903e03a4"
    sha256 cellar: :any_skip_relocation, big_sur: "e3e84f2575b3a212b66713298c8cfefa5cd16db916ef000db067d0f0c6104a35"
    sha256 cellar: :any_skip_relocation, sequoia: "e3e84f2575b3a212b66713298c8cfefa5cd16db916ef000db067d0f0c6104a35"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "90d7158d12b57f65df55eafb42679e0758dac2a2cdc6ca830ac12ea1f3a513f4"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.64/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "3a4bb4fb4aee8bf8b5a2ea3edecfa897e631d3fc9faf2d5abe2b0e1f16dbee14"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.64/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "ac7fb816364e8037bf48aa1b1a28fec4cb76300d12aa88c348f7dd1328a232d7"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.64/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "b74115f626b11859eb5960407cc507f25e4f14fdd7d18a99847e59a16683f5ff"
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
