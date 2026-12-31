class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.71"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.71"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "7be6a862b8b737fe519248c15def01f9b0dfb2517e55c2e795c443070636174a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7be6a862b8b737fe519248c15def01f9b0dfb2517e55c2e795c443070636174a"
    sha256 cellar: :any_skip_relocation, big_sur: "0c73ae083a867fb66a74b9210ac58a2e6e16e62cf0b37dc943bf976f131fc9aa"
    sha256 cellar: :any_skip_relocation, sequoia: "0c73ae083a867fb66a74b9210ac58a2e6e16e62cf0b37dc943bf976f131fc9aa"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0a808d2c579f53cf6282be2ed0026dcaaa722b23a1e52a5a7b884ab5bf07ffd3"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.71/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "054545b99ed0366db235114430057b15533d98bd6c4fe77c63f8a088314525bd"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.71/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "89ee1510b3c948ea3a1f4e407012e7f5da5a880232694d97322c138ea23886c7"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.71/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "24cb94154075172c9720cb50a8fff1f0d87177e469866a5e1921da8f38249ad9"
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
