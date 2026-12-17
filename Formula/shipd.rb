class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.54"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.54"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5214004051b0858e9d45bee5b8f868e0aecfff1adbffc78ef084a7bbe2bd0a5c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5214004051b0858e9d45bee5b8f868e0aecfff1adbffc78ef084a7bbe2bd0a5c"
    sha256 cellar: :any_skip_relocation, big_sur: "2e841e1e65641b38b19eaef7d584cf2128a94684cad506456889c004140cec09"
    sha256 cellar: :any_skip_relocation, sequoia: "2e841e1e65641b38b19eaef7d584cf2128a94684cad506456889c004140cec09"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "af577a4d31229ca77c8f5768eefe19d9cdbe8c2f37551c49b34b5d1703710b88"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.54/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "4d600b10b1e9c4e6fe05e3dd9fb5d5ce5729dd878ca58f4a4818d5b14cb2fa15"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.54/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "7d3c39598f039f671d55c63a6f1c6c804df0acb9ae0ac225585c437b9b49fafd"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.54/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "e2a67ceb177fed0cc45e5eea57986e359ad4f3b5304475dc04e1b617006079b4"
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
