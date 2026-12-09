class Archdev < Formula
  desc "CLI for building and running with ArchDev"
  homepage "https://github.com/ArchAstro/archdev"
  version "0.63.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.63.0/archdev-darwin-arm64.tar.gz"
      sha256 "8508ee40f74695ea9bed6158c32f2ff4b8043f0946a88fd493cb000be436d059"
    end
    on_intel do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.63.0/archdev-darwin-x64.tar.gz"
      sha256 "2a912d2a301cd1bbc10ebbdf2d33acf47f8a6e31fc34e346f79bfe0d2018f1ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.63.0/archdev-linux-arm64.tar.gz"
      sha256 "570e43f273e3db8f521b6f7f30b024b634aeb218aec5bba42d30b7bf6a2c5cbd"
    end
    on_intel do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.63.0/archdev-linux-x64.tar.gz"
      sha256 "dfea02bf95c06a585456ec3387a50eb3be21dfc8c4f8e695b0e75ab112e73d45"
    end
  end

  def install
    bin.install "archdev"
    doc.install "THIRD_PARTY_NOTICES.md"
    generate_completions_from_executable(bin/"archdev", "completion")
  end

  def caveats
    <<~CAVEATS
      archdev is the Rust build of the ArchDev CLI. Earlier releases shipped
      the TypeScript build under this name; that build is no longer released.
      A daemon started by an earlier build restarts onto this binary the next
      time you run an archdev command that changes state, or at once with
      `archdev jobs runner start` (which interrupts running jobs). A busy daemon
      does not drain and restart itself yet.
      Run `archdev daemon uninstall` before `brew uninstall archdev` to stop
      the local daemon and remove its service.
      The first archdev command you run in a terminal also installs bash and
      fish tab completion under ~/.local/share, where shells not installed by
      Homebrew look for it. `archdev completion install` does this on demand.
    CAVEATS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/archdev --version").strip
  end
end
