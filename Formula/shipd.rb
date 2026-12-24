class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.61"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.61"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b8af1ccce6f34bb01a5176a4d5fd744d359815f969b8f7ff192c92b78808767b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "b8af1ccce6f34bb01a5176a4d5fd744d359815f969b8f7ff192c92b78808767b"
    sha256 cellar: :any_skip_relocation, big_sur: "e6796dae70cd7490c2b02a156575773ece9b591b550841949e0ab771cea9233f"
    sha256 cellar: :any_skip_relocation, sequoia: "e6796dae70cd7490c2b02a156575773ece9b591b550841949e0ab771cea9233f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c1ea1e683fa40c8a0aee56f402f82246102db468bf0de715edfda71f917ec21a"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.61/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "83fba5e32511bd8beb987b9821af901bcdb6731b0f9f565e0dbfb383995ad849"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.61/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "ae0f3d86500ea71a1a43e5e9a4faeecec49ea2c0177563de9cc8b690d7b58e19"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.61/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "93cdb1d5b7ae32179ff4bf1a157b29857c4b468df7389cc6e6c422f1c65eeae1"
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
