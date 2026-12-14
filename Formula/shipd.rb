class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.50"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.50"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2aa961d2ffe8ef3689f5f42f87573bcb40f14ead13ce61774b91e4accaf6c7af"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2aa961d2ffe8ef3689f5f42f87573bcb40f14ead13ce61774b91e4accaf6c7af"
    sha256 cellar: :any_skip_relocation, big_sur: "841adf7be486e69232d50d69865b82d203966b684c50cfabec407290e523138a"
    sha256 cellar: :any_skip_relocation, sequoia: "841adf7be486e69232d50d69865b82d203966b684c50cfabec407290e523138a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e8cbd54c1e69cf55c12b25c81ad9404c8ef18c925064890635b2677df4d4f2d7"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.50/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "9f24a3653c902ea7b058987aeb55905069d6c6e43eb578446877f174fc6640bf"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.50/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "704a3ad935444ac6f9122ad0f0c73e395035d4678e75b5b131c048e5239a19db"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.50/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "dea76885ae3c3562264502bb0a615fb45a6c6fff4514159819107d3339701630"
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
