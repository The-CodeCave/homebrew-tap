class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.56"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.56"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "7100f0df36d9ae95824d1a2ceec5c24cc5a35c73d286296f7521155c96e59f56"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7100f0df36d9ae95824d1a2ceec5c24cc5a35c73d286296f7521155c96e59f56"
    sha256 cellar: :any_skip_relocation, big_sur: "34d2ee6cfe5936f4563288fab5f290047157e2a5e24e9d600d270191a01cf70a"
    sha256 cellar: :any_skip_relocation, sequoia: "34d2ee6cfe5936f4563288fab5f290047157e2a5e24e9d600d270191a01cf70a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "466803f847d579c18fc703b324316c49b388cbf1efd16112fd5b3253be48fbe8"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.56/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "5fee1163342606479ef9e15c7f50641582d25a6683c04800d6219375cc2a3d0b"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.56/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "da4b81bfabdd7664cbf92f2a89298808a9f736da1d404f52f41968f31bc3df4c"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.56/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "7907e32e3ea980622308f847b902359d8e4424720d9be55c75d2a6e2beac4166"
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
