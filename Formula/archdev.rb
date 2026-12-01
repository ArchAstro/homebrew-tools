class Archdev < Formula
  desc "CLI for building and running with ArchDev"
  homepage "https://github.com/ArchAstro/archdev"
  version "0.62.16"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.62.16/archdev-darwin-arm64.tar.gz"
      sha256 "72616e7c32abb8371a16f4e002ea61ff98fb62fb1df24f0b12c3e292d9d7ac59"
    end
    on_intel do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.62.16/archdev-darwin-x64.tar.gz"
      sha256 "6ae8e9ebb39620498a04528610cef6dce907fe537478bd13f9311a8eb4654b7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.62.16/archdev-linux-arm64.tar.gz"
      sha256 "e7e7f8d747b6171db2de3f5dbd508d75dd76439b00d9687caface0bb29b79c78"
    end
    on_intel do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.62.16/archdev-linux-x64.tar.gz"
      sha256 "e0eb2a70ddcca8f0375e881cfba013c4fbf4907850a492720c4c1bd731ec449b"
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
