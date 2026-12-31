class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.70"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.70"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "68d2de6d384d66de1e0d6cabe5874307c220dbae851007d9f504e2c733d88f84"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "68d2de6d384d66de1e0d6cabe5874307c220dbae851007d9f504e2c733d88f84"
    sha256 cellar: :any_skip_relocation, big_sur: "2d780fdf73889043122e43229b35a28b47779da6c4f52d68fd85c12ac2c5428e"
    sha256 cellar: :any_skip_relocation, sequoia: "2d780fdf73889043122e43229b35a28b47779da6c4f52d68fd85c12ac2c5428e"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4565cbb54cf7d533dd04e44f44353844b9f72c956935f13c0d41b4bc013bc711"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.70/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "943c3da90344cb288f158b03ae6666868899c57a58116eba606d4b43cfff5ce5"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.70/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "f97dd8202e800fd0dadc5aaa6060ee52840099ff768b01e0fef3d5206feaf3ef"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.70/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "3a5270760c9ee8c45ccd3deaefed6c731b512abfcee888310123fd49a9b3ed41"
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
