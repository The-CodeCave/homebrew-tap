class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://github.com/The-CodeCave/shipd-cli"
  version "0.1.43"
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
    root_url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.43"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5fa5128ee42450fe24cee8008269fe1bb37bee1da8df2dc2bdbe422e4679f1dc"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5fa5128ee42450fe24cee8008269fe1bb37bee1da8df2dc2bdbe422e4679f1dc"
    sha256 cellar: :any_skip_relocation, big_sur: "817b4341e0bf078c78f131b88635ef806aba00238e855a1f71a174c6d401e873"
    sha256 cellar: :any_skip_relocation, sequoia: "817b4341e0bf078c78f131b88635ef806aba00238e855a1f71a174c6d401e873"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "aab8ac3459d5428c33b31c07e3264aa61c4ef424f914d3079bd67474834624fa"
  end

  on_macos do
    on_arm do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.43/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "0e45d9e5583ccdc600cc7d386293aac5391331a50c5d3c1caea387dc04551069"
    end
    on_intel do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.43/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "3642fb263cf72b428277905e610bb9b92237fbed000842f778586135ff0fd0c1"
    end
  end

  on_linux do
    url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.43/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "2a57412f8fafdbbee3e99645fa2dd998f8b410ca40790ca871c0cec94080b2c9"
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
