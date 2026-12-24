class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.60"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.60"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fe551733e22b220d0fd26dc859ad110982fbdfa3a5354292720babe1bd363b19"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "fe551733e22b220d0fd26dc859ad110982fbdfa3a5354292720babe1bd363b19"
    sha256 cellar: :any_skip_relocation, big_sur: "152ae1858f3481028b9661c9ce6132dd0df03894d50aa64a42ffd45e4bab805f"
    sha256 cellar: :any_skip_relocation, sequoia: "152ae1858f3481028b9661c9ce6132dd0df03894d50aa64a42ffd45e4bab805f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "715e2b2d2bd09da290054325ff2fb8a0af9cc55f6d47003adbec7516267caff0"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.60/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "4b4cafe412beca20e6f9d6faad0fe798420f66079777989ab92d8d5dc63baad4"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.60/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "bf6d40ed828b872a098e81cd2d058a30c131d7a371d1ed974c0e8b31cdbe8f4c"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.60/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "01816deb425fa3ba51043a6927c51730c146b99b29dda55e1c0ea5ed887aa93e"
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
