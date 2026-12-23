class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.57"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.57"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e11e4fc9cfa5216384d16f5fb808285cad350535b7f62418ad5322025c299681"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e11e4fc9cfa5216384d16f5fb808285cad350535b7f62418ad5322025c299681"
    sha256 cellar: :any_skip_relocation, big_sur: "04256285730f27d80937e6c16c1ef41f6ea3da8dc1982a24266bdea8d1bf71af"
    sha256 cellar: :any_skip_relocation, sequoia: "04256285730f27d80937e6c16c1ef41f6ea3da8dc1982a24266bdea8d1bf71af"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2e071994c790a18f238c799e1565053b1ea32471a60215aca6fc407f11e0c0dc"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.57/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "99645cf3eb69104a902333f894063998ab4c98ffd4e2e3b46ef6369465b00583"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.57/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "81812838e699e1b0dc2ba3060dfacc1956051d19a772a44956e921ee15f1fd75"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.57/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "e9b4b7c31e943438920ddfbe06dc74de78b2597fae6a604e47d08d281fafc5e9"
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
