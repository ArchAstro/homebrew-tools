class Archdev < Formula
  desc "CLI for building and running with ArchDev"
  homepage "https://github.com/ArchAstro/archdev"
  version "0.62.15"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.62.15/archdev-darwin-arm64.tar.gz"
      sha256 "0cd0717fc13f90c8a973c4bf787038be0df58f73c21fb9e8f414ca023a304946"
    end
    on_intel do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.62.15/archdev-darwin-x64.tar.gz"
      sha256 "f19c4f9e01419f7ebe6953185bd4d7aa1b96e0969944ab026f6c9fd2a859fc8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.62.15/archdev-linux-arm64.tar.gz"
      sha256 "cc036afb0ba7a0c749f75b5bac240faa22a46e11481414bbfe08c4a79791cef6"
    end
    on_intel do
      url "https://github.com/ArchAstro/archdev/releases/download/v0.62.15/archdev-linux-x64.tar.gz"
      sha256 "5100ca01428dba4ba7bb66ed5fb8f72bc3091e80af880ac4b3d609136381bc2a"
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
