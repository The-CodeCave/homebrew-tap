class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.51"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.51"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "cdf3fdf63d93b8049242dda85906c8e99365f6a2df4428dd154291bf565e8d76"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cdf3fdf63d93b8049242dda85906c8e99365f6a2df4428dd154291bf565e8d76"
    sha256 cellar: :any_skip_relocation, big_sur: "52d9793ac9d2c8e00180eac0684806ff5526992ba9c63059e655be210c482a4c"
    sha256 cellar: :any_skip_relocation, sequoia: "52d9793ac9d2c8e00180eac0684806ff5526992ba9c63059e655be210c482a4c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0c3fbf8c1f2134a56c97dfd9a8a30fa1479b52cfa2f68fb6e2b6b3a7029d554f"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.51/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "8de64e39885520e0663afd9837353235da9802b0e858e55635444ef65caf9f1c"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.51/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "12f12a235eae4a19d770ff2719acc712b4c280717b0d09b246c30bd75384199e"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.51/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "7c832779d93b1f6593df144494c528630ae031a2ae770c08089f3ada8ec06745"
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
