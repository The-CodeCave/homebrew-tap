class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.73"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.73"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8e5bb302aec8aeb9b1f2cab1d535feba89991ac8d36e5d1d50092fe2ce83f726"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8e5bb302aec8aeb9b1f2cab1d535feba89991ac8d36e5d1d50092fe2ce83f726"
    sha256 cellar: :any_skip_relocation, big_sur: "b71033a5130e9d909d1305914e9e25b37b07fc68cdcfb76145fb0fdbf8bc4fe8"
    sha256 cellar: :any_skip_relocation, sequoia: "b71033a5130e9d909d1305914e9e25b37b07fc68cdcfb76145fb0fdbf8bc4fe8"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4328cc6d66231fd00b4b85452fa36c81c698db06f4a719015db49976e04a5aa9"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.73/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "90810a188d1e9c3594afe77bf495f82f392367a7376e8b745bacc75e0ecc2473"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.73/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "c48b50b9b11349f256cf30c6de09daede2da6e02f18cda162380be10520a1131"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.73/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "f463817db55f5d45141da62337fbe1a48c8ccbe4bec9d0df7794e67d80b2954d"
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
