class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.65"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.65"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "32385adb8d0c2d6222563c287ba603e6ef9e48759b3921ab7a2165db63208a18"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "32385adb8d0c2d6222563c287ba603e6ef9e48759b3921ab7a2165db63208a18"
    sha256 cellar: :any_skip_relocation, big_sur: "f631cddb8d842d500933fb8adcd3388d1e26dfafec4a8d11156404d3b87ad750"
    sha256 cellar: :any_skip_relocation, sequoia: "f631cddb8d842d500933fb8adcd3388d1e26dfafec4a8d11156404d3b87ad750"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3749806ffe6a9142694c88ceccaab6a545dc4e3fee652977dc42b2d250dc373b"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.65/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "2325076e8cf593df5efce43db178c64fe4a723924fdeb6c0865dd2f935175b81"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.65/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "105103a0c55d6d8f054c93f1db2aae5ecc994ad847510733dc0909315dc1c858"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.65/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "7331b9a5e3c6ad64688bf1da41052a4d3c0597cef89b30f1a2cde9d9c4a9410e"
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
