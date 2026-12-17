class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.53"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.53"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e399cb18b803a52302eb4a40247b8fb16da3e71217658a34e005485c8cfed890"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e399cb18b803a52302eb4a40247b8fb16da3e71217658a34e005485c8cfed890"
    sha256 cellar: :any_skip_relocation, big_sur: "a4f0fe404cd52415228b49d454b93b671d7e136553bfea57ddfd24b423f4b97e"
    sha256 cellar: :any_skip_relocation, sequoia: "a4f0fe404cd52415228b49d454b93b671d7e136553bfea57ddfd24b423f4b97e"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0f597b31561c0d1c1e9a48e8131a369cd25d8cd900379a6a6dd7990ef4ded08a"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.53/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "fcdec4be3ecefd14215b5e133415c430ef8bf8f31b2113ea180b92deea917cce"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.53/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "54b9473778fa65c1ef35271e9adcb8ab99252ee21031ec93f025b96bebf99bff"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.53/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "8eb80707ba8db6fccb4d7fdd2126fed269ac1778d32c919a963472dcb45dffb6"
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
