class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.49"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.49"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "91a86bcbd1bee628c1f8f8fd6597eed6bf377531895e94f7ba1e8d40d4775e35"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "91a86bcbd1bee628c1f8f8fd6597eed6bf377531895e94f7ba1e8d40d4775e35"
    sha256 cellar: :any_skip_relocation, big_sur: "f33cd105c47169ab128bbf7088c755714998cb9b9efee4410af2e2e629f407f3"
    sha256 cellar: :any_skip_relocation, sequoia: "f33cd105c47169ab128bbf7088c755714998cb9b9efee4410af2e2e629f407f3"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ca456e7db94fbd74f4b9b146fe6c3e23addd635ecf767c7c639596fce4581568"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.49/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "a58740ec35b6944e9d3ccf8542d56c31017b42a52c792d9ac434c403b74971df"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.49/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "75cf7ae6c3f9a27f4486cd6890dbf688a51da5f19d421036acb0e169b25b9c60"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.49/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "b34518745eac721fb6f76de47e418d319764634c20fa07885092385c3e8bfcfb"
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
