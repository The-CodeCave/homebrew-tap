class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.69"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.69"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b21f63ced0d10af8e3cff851e00a6fab573bfa7e6c903b30652ac0c78b34ed3a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "b21f63ced0d10af8e3cff851e00a6fab573bfa7e6c903b30652ac0c78b34ed3a"
    sha256 cellar: :any_skip_relocation, big_sur: "bfbee093d90eb58655b15bcc8c1c0df566f13eef9c13bcce759270a6a2d0dcdf"
    sha256 cellar: :any_skip_relocation, sequoia: "bfbee093d90eb58655b15bcc8c1c0df566f13eef9c13bcce759270a6a2d0dcdf"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "31b07b9dd4ae557b473a0ee8229eec4c46212b9389c9aa4ed1f0e115af951644"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.69/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "e51d9cad80b89ff7200b16cb5d20c22ce8f47dff18fae15f1f0782327fea509d"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.69/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "f70b8e5679fdb2148fb43e973d912d4fefc18ebaced15f5c0a81df89fc3592b1"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.69/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "27cd7f0663a2780cc481ec4beb889fa5865cadb7f146f8784ca77f0b8e420760"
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
