class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://github.com/The-CodeCave/shipd-cli"
  version "0.1.42"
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
    root_url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.42"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "eb879041714ac30602f1149247390c1de086733a89466059ea8ab454f01ccac2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "eb879041714ac30602f1149247390c1de086733a89466059ea8ab454f01ccac2"
    sha256 cellar: :any_skip_relocation, big_sur: "58f1d439b834875fefcdf3e629120a81935cc71a1e63ec11d90efde6106312a8"
    sha256 cellar: :any_skip_relocation, sequoia: "58f1d439b834875fefcdf3e629120a81935cc71a1e63ec11d90efde6106312a8"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9cc89c0b07aa10088b5eb68dfdbe1d332766e73be0ddf0a49209b2e2b6daf8a8"
  end

  on_macos do
    on_arm do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.42/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "8fec4432fa34637d80a97d79da657c6572811ee61c52d9a7e25dce96ddd3b8d6"
    end
    on_intel do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.42/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "e0d84d7fc550962b079bc56e0d746b88b90cc900112205e512f2995081c719ba"
    end
  end

  on_linux do
    url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.42/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "7352c0a45512a6575ac181f9fcd28f3e0c3699a8963d126e87af27b9f2427be0"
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
