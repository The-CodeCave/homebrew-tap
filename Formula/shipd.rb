class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://github.com/The-CodeCave/shipd-cli"
  version "0.1.44"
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
    root_url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.44"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "067d0a8c14977f3494606419aa09362b472f0e032bfff9ccf73a9e0052f535a8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "067d0a8c14977f3494606419aa09362b472f0e032bfff9ccf73a9e0052f535a8"
    sha256 cellar: :any_skip_relocation, big_sur: "4f52cce0b6fc083814de8ffde1362375c89ad6dbe34600139978228d196afee0"
    sha256 cellar: :any_skip_relocation, sequoia: "4f52cce0b6fc083814de8ffde1362375c89ad6dbe34600139978228d196afee0"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2c74b4b7a91d17822f5a2c848e6b6e59a602edff7905c8d9dff36bd255a64a86"
  end

  on_macos do
    on_arm do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.44/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "d08fa1d0b9e28afde6e9723636bee99dbe691cbc27f8cd69ea8f04e647678614"
    end
    on_intel do
      url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.44/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "82a6ae6236b2233ecda9855f45f7d288067d0df0e892404d87f94d3f8fa9df84"
    end
  end

  on_linux do
    url "https://github.com/The-CodeCave/shipd-cli/releases/download/v0.1.44/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "233a65dab3160ac920992b02caedb04a82a6cd1ebd5d29bc8729bb012220c84b"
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
