class Archagent < Formula
  desc "ArchAstro agent platform CLI (org mode)"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.62.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.0/archagent-darwin-arm64.tar.gz"
      sha256 "85cd0e0be3cb5a9759418c3bec935654f696b2c759dc9c908c978358836f1fb9"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.0/archagent-darwin-x64.tar.gz"
      sha256 "24c50475c40afeeb9065ffc9093b4bd525df3ed1801d6e1a8f07e36379c79cd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.0/archagent-linux-arm64.tar.gz"
      sha256 "e0608e090036568d0946ab38e747485d99e1987da82ce6f254e869be520e3382"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.0/archagent-linux-x64.tar.gz"
      sha256 "09f2f0e1f0dcaef5950de5090b087e4d6e2c62cc0346a02d352f3511d9ffa56e"
    end
  end

  def install
    bin.install "archagent"
    doc.install "THIRD_PARTY_NOTICES.md" if File.exist?("THIRD_PARTY_NOTICES.md")
    generate_completions_from_executable(bin/"archagent", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archagent --version")
  end
end
