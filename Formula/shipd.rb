class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.58"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.58"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "193eb0aed5ffaca096fa5edef3f07d33f3f0eaa3f21bc11e7c248a4f336363cb"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "193eb0aed5ffaca096fa5edef3f07d33f3f0eaa3f21bc11e7c248a4f336363cb"
    sha256 cellar: :any_skip_relocation, big_sur: "0a016619cb6a51e98e522e7485b0e21f67429b93181ce093ff63c9cdb99ec190"
    sha256 cellar: :any_skip_relocation, sequoia: "0a016619cb6a51e98e522e7485b0e21f67429b93181ce093ff63c9cdb99ec190"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "84f4d5c645e84ba8da859a597e65b1b5c8e29d1e850fc5383aadf3c37b2ff57e"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.58/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "89e813c28eb415a689a35ad3eb76e8d411e3dde6a4891cef745d8f280e3d2b2b"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.58/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "ad7961fc4b6095660efe82fb081792854d591c485d659e93abb26b7c1906901e"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.58/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "30d347b6eb3c29d2efed4dc6fc9ccfea8cb9bfb37dc41d198a5501ac004a773c"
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
