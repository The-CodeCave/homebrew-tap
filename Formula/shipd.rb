class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.48"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.48"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6148ffda48371e87878e4e049ecae0c69c46b27b6c82b19b79afcafa07bc8fb8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "6148ffda48371e87878e4e049ecae0c69c46b27b6c82b19b79afcafa07bc8fb8"
    sha256 cellar: :any_skip_relocation, big_sur: "d7b5c6d0352b1844112b25ccf87885bc8de1d29aea874be30d51391c436165be"
    sha256 cellar: :any_skip_relocation, sequoia: "d7b5c6d0352b1844112b25ccf87885bc8de1d29aea874be30d51391c436165be"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "573d97d1a9d49387c166e08e35296a78c1133035d9e7eebb63bcdcf3ab7e6f61"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.48/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "6efc8f07861a95a7750cf1c85ecdb9ee0dac757746a9c8f79698b93273944c3e"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.48/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "5be1b8a3453846b434830b5363e9d928ee19245c75576e4373365bd208b37900"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.48/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "dc55a42d8a32b61f55c86416b6fc917a8b87d41754d2935aa1a693a189784f05"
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
