class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.72"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.72"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "71dd9fb61a0549ac9e8d16ff9dbe43f5cfd604d0f3cd17993e04b5ade7b06c8c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "71dd9fb61a0549ac9e8d16ff9dbe43f5cfd604d0f3cd17993e04b5ade7b06c8c"
    sha256 cellar: :any_skip_relocation, big_sur: "f9fb579b9492e045a00a34261b6c85a8d493bfe008b505a15036ba95637bb205"
    sha256 cellar: :any_skip_relocation, sequoia: "f9fb579b9492e045a00a34261b6c85a8d493bfe008b505a15036ba95637bb205"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "05c2fbe70a80a7f2e9133f5aff32516b0ad5898191a5f8d0617f1d6af46b02bc"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.72/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "0952025f116c533ccc2c4cd188202bdd87b4dcee847455fe62bf1dc3a7372424"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.72/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "32d21b8d8387fd5d0b69756835674f1f2c956c812578da7e05694cb348d359c3"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.72/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "260e9b2432d350bca6be6fda503f1269eb2fcc5f9a99e5faf51710520f84a3ca"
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
