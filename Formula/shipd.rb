class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.55"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.55"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "759ee51db4bd024f3f1aa143fa08ffc3c42cef2e17d4df1ed33d1558a38dedc6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "759ee51db4bd024f3f1aa143fa08ffc3c42cef2e17d4df1ed33d1558a38dedc6"
    sha256 cellar: :any_skip_relocation, big_sur: "07474ceccb5d1b880803f57c3d349d01db06f247f6975386d5575ec43e1fac7c"
    sha256 cellar: :any_skip_relocation, sequoia: "07474ceccb5d1b880803f57c3d349d01db06f247f6975386d5575ec43e1fac7c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ac61ffdcd445166fb52171e6f63670326d33dd465d933c5a0369d8557aa80d0a"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.55/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "6e8695ff5fe5c5d34acb7e3c981082f0e21354c56fde2c2dfeb5cd2b9a759b1a"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.55/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "2fd842f566ad2e3015e0f741fe7185603320e3fb2aa529e8163dbf6770de25f0"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.55/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "52af13c305d814bd3da3786ae5762a0f37f6c3deceb9f60975f8c3efb4bf1f2d"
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
