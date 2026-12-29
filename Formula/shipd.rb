class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.67"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.67"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0b9f4d5ebb83329843402367e29b487bf6b8d0db00d60f82e15ac8f3ee975afb"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0b9f4d5ebb83329843402367e29b487bf6b8d0db00d60f82e15ac8f3ee975afb"
    sha256 cellar: :any_skip_relocation, big_sur: "7f8a49170f831e512dde31e9fe25f6e2dbc99371cf45b0d24cc576ac0faaeb8b"
    sha256 cellar: :any_skip_relocation, sequoia: "7f8a49170f831e512dde31e9fe25f6e2dbc99371cf45b0d24cc576ac0faaeb8b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "829e779b1d3133c3a3e7cbcdc8a44eba0a123916b0340960d70d6478ae0e880c"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.67/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "696e7718a0ec1f99e242de9f330d531e0a9cdf6838e5a0fe760df805a9baaddd"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.67/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "06696f28694810c75e69f199e9f49aaf05851c92f1a63125d5acec37fe8bc619"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.67/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "1952b997625aa11c806a50dff7a6320a3f90ae83c8be18f5146c13b79a2ed874"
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
