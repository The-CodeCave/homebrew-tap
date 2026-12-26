class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.62"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.62"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3f43b44e1d8b08255977f7c4fb11382ac73fca163a57834bafab4a1991f0aef1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3f43b44e1d8b08255977f7c4fb11382ac73fca163a57834bafab4a1991f0aef1"
    sha256 cellar: :any_skip_relocation, big_sur: "d1b9fde5bbd300e676eecce7e6872c181555c7d6191663032b84cfe2782e942e"
    sha256 cellar: :any_skip_relocation, sequoia: "d1b9fde5bbd300e676eecce7e6872c181555c7d6191663032b84cfe2782e942e"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7d28a25fceb8d1e99957655800f7bac65414a61457aa0603ed9024646e3f18d1"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.62/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "8957b98db40b798b126a431af857a601b8845f7fab8632bf518ef26ac8851a0b"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.62/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "cd569ad70c295cc41b439205665f5cbeb2274209d02a7ad236058f9b9a4cfa73"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.62/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "70a4525af07e00636bfab27a9d8456c660a99b8bd1198a57b221dc5e6b00bce9"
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
