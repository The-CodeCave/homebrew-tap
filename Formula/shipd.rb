class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://github.com/The-CodeCave/shipd-cli"
  version "0.1.46"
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
    root_url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.46"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e1c75e8dacd8560a4c523123d45fa0dd391346e4ebd9a5196592c08e1b2a455d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e1c75e8dacd8560a4c523123d45fa0dd391346e4ebd9a5196592c08e1b2a455d"
    sha256 cellar: :any_skip_relocation, big_sur: "01f08acdeee4e42e2ba51c3f448856b39b5f3b9f6c8710a1a907e4f39ea5a1fa"
    sha256 cellar: :any_skip_relocation, sequoia: "01f08acdeee4e42e2ba51c3f448856b39b5f3b9f6c8710a1a907e4f39ea5a1fa"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f3bc305cad9a6d23673ea4420ff549df234da40f64fbba1700c8bf38a3b05028"
  end

  on_macos do
    on_arm do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.46/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "aea534e7aefb3e989772f3af38e3f77e46e291b1e5bee7c61ff3c3de8708c015"
    end
    on_intel do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.46/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "7678eda58a68ce8d9a410edd49079bd18d79a2fdf240a7b71370c8042ab612cd"
    end
  end

  on_linux do
    url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.46/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "8a1fce7308bf9b2e1dc49b7a3819976fff93c313d17b4499bbc115baab2e56ba"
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
