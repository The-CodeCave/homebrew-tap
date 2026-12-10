class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.47"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.47"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "1baf3d0fe1e8d8238f9a674bebe2a9fe9b10c3b3e08738cabb6639c13c5e9d60"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1baf3d0fe1e8d8238f9a674bebe2a9fe9b10c3b3e08738cabb6639c13c5e9d60"
    sha256 cellar: :any_skip_relocation, big_sur: "ec2b4298849d0a427e014451af246bcd39cee23bd504cbc1ff16ea742aae83a9"
    sha256 cellar: :any_skip_relocation, sequoia: "ec2b4298849d0a427e014451af246bcd39cee23bd504cbc1ff16ea742aae83a9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d66a23f1a4f3a8b8f037dc9fb137fa8e858a41a0047e5b9fb7ae188b17305e10"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.47/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "5bcf5a048dda5bb8918011dd1ad2f8f9d665df97c34e31522221d8c944aec6f1"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.47/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "33d8640d8210f452cd21c108f67da834b26bd44918d4e585c868536f3afe8288"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.47/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "94d1eff5bf5566c91b433ca5ee4e7c80451fb01d365a886cd0fdc8dd1a84e7eb"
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
