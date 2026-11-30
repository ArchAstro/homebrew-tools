class Archagent < Formula
  desc "ArchAstro agent platform CLI (org mode)"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.62.1"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.1/archagent-darwin-arm64.tar.gz"
      sha256 "06f9b703bc47b729d8c05323bdf895a35ace42469195c7d9deea6c0acc12cafd"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.1/archagent-darwin-x64.tar.gz"
      sha256 "f4f649c52f617946db23ee4d500f3daaca36078b2ba111dbf93e84c5b7e5288c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.1/archagent-linux-arm64.tar.gz"
      sha256 "6497f6e637855397aa8ad248c4c48766b9d9e6dff403fe4882fb4bcf902badd0"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.1/archagent-linux-x64.tar.gz"
      sha256 "988c5ea039ddcae1959fdf42e4bc0fc008aca444617be8b98800eb1cb81ec794"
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
