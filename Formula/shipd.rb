class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.59"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.59"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d73012fef38bfc7899bb5d7f976ae25d376062d07c9d30d542ca7d4cabffaa38"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d73012fef38bfc7899bb5d7f976ae25d376062d07c9d30d542ca7d4cabffaa38"
    sha256 cellar: :any_skip_relocation, big_sur: "feddec9cbb4ea10bfb94a227c8e860e723fcf4f27d648e48a490ddf143f8ab8b"
    sha256 cellar: :any_skip_relocation, sequoia: "feddec9cbb4ea10bfb94a227c8e860e723fcf4f27d648e48a490ddf143f8ab8b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "46acebd4bf2e6217567f7e536d29d6a18e82764e7a845ec3aa3310ca5da755cc"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.59/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "a2e5224d97c826f09f76633826a9e6c0ae36c780564aba83dc5457859a1081be"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.59/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "0d103f9bcc6595034187f124be9f9c7d20bf85ca130ec17b84021cbe8c317887"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.59/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "3707ff705980c909da38bfa5cbc61b65989e90249eba38786be0096f8664e8c8"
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
