class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.63"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.63"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e28402249a474bbb17396445a494dd556790d28668d0eb19709cf21931c23a79"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e28402249a474bbb17396445a494dd556790d28668d0eb19709cf21931c23a79"
    sha256 cellar: :any_skip_relocation, big_sur: "401e578c4a3ef408b12e0a57d1611b0edf7f25a5669c9e9e793d9635a5129b78"
    sha256 cellar: :any_skip_relocation, sequoia: "401e578c4a3ef408b12e0a57d1611b0edf7f25a5669c9e9e793d9635a5129b78"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d92433e20134ce70336be75cc44ae0e1693fedcbc9165816f10a326211ef8ddd"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.63/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "56dd44d0541b4483cb927dc6bd58cb16120e362ba2fa7406e5619ebc707d01e1"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.63/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "a7a17b5dc90d0d83fe7daa59023615102b4e208f691c15becc707a099896fc5e"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.63/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "eb313b0e7635a68fa0feb5c6daf6e2102a8d8263322d7ac6ed7912aefde6b6fb"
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
