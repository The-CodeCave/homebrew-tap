class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.52"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.52"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0fe605b234ef2bb94ab79eb8153c7c6723042cdd7db4a081d47650f6fe6df72b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0fe605b234ef2bb94ab79eb8153c7c6723042cdd7db4a081d47650f6fe6df72b"
    sha256 cellar: :any_skip_relocation, big_sur: "4bf532b08ffb1d7affd5575ba60168eea01327a5d23eb87d5152457382c3093d"
    sha256 cellar: :any_skip_relocation, sequoia: "4bf532b08ffb1d7affd5575ba60168eea01327a5d23eb87d5152457382c3093d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1c1cdb26bb3e390ff9e2e13621a7b814dcbcfa37652ec6113ac6446f04828b63"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.52/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "d149f1a812baf349ce2d4aabd9d3e21a9adf342436305bd597a7bb44039b8bad"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.52/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "1e8cc9455adb24f8573c4ad0f2cea629a3253b1eb7b732477972f0a5844c0dbb"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.52/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "85062e28937375b1873f73331e0c3ad7c63c1a610ea4fb2a5f2be63fad26388a"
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
