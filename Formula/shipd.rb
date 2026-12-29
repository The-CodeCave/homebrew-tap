class Shipd < Formula
  desc "CLI for the Shipd deployment control plane"
  homepage "https://releases.thecodecave.de/the-codecave-gmbh/shipd-cli"
  version "0.1.66"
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
    root_url "https://github.com/The-CodeCave/homebrew-tap/releases/download/shipd-v0.1.66"
    rebuild 0
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e3a6ffbc9a99e6ad7551cbae9abb9c592da9574ead4c223564e2a6223832133f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e3a6ffbc9a99e6ad7551cbae9abb9c592da9574ead4c223564e2a6223832133f"
    sha256 cellar: :any_skip_relocation, big_sur: "f6cef20211e1d468f9b6f91f0ef54287bc74727bd29cf406770a10ca7e823fff"
    sha256 cellar: :any_skip_relocation, sequoia: "f6cef20211e1d468f9b6f91f0ef54287bc74727bd29cf406770a10ca7e823fff"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "580d327e57ef41796e1e6d62bdca4eb292daf584de151f8a87fe48ca2c846b6f"
  end

  on_macos do
    on_arm do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.66/shipd-aarch64-apple-darwin.tar.gz"
      sha256 "41b4c417477f26458cb1f4df74f43f2d902c56759a5a80880ceb4fcc8f73986d"
    end
    on_intel do
      url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.66/shipd-x86_64-apple-darwin.tar.gz"
      sha256 "ad4b24a175bdf873135e5268ee4c96cd8ac4ec5ad7583951110a4ff2e056544d"
    end
  end

  on_linux do
    url "https://releases.thecodecave.de/dl/the-codecave-gmbh/shipd-cli/releases/download/v0.1.66/shipd-x86_64-unknown-linux-musl.tar.gz"
    sha256 "b2a707fe5a0b897a7bf3f07f06d03c3d04407907f32a5e3bfd1601bda4d75d86"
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
