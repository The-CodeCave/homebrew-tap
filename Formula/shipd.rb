class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://github.com/The-CodeCave/shipd-cli"
  version "0.1.45"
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
    root_url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.45"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0d9aded5fed46d2f393ea4f3e3f4dbabf7023f5f11c2e27ce1502fbb028388fe"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0d9aded5fed46d2f393ea4f3e3f4dbabf7023f5f11c2e27ce1502fbb028388fe"
    sha256 cellar: :any_skip_relocation, big_sur: "a9e1d1d061cf8fb3f0dec27d8aa7ea5e060be0289dd27edfd130a534ed44e767"
    sha256 cellar: :any_skip_relocation, sequoia: "a9e1d1d061cf8fb3f0dec27d8aa7ea5e060be0289dd27edfd130a534ed44e767"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "888b3134f6c7cc47d8d5b23071c01ada12339da457a21b02b4a3ee7df6ece8bc"
  end

  on_macos do
    on_arm do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.45/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "b5e3d4b91eae2853b9805c91fc300c5afe587012484fffe464264671bc75f1a0"
    end
    on_intel do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.45/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "c0b71351d291d5bfb82184a44ac01eb228cb2f277ae2b07ef7947231c2dabfb2"
    end
  end

  on_linux do
    url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.45/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "71c21ec118bd5e60416c344e05f51c0b8b6b953d9b4cd42f7326f8ec40bd9dfa"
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
