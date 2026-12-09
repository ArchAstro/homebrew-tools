class Archagent < Formula
  desc "ArchAstro agent platform CLI (org mode)"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.64.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.0/archagent-darwin-arm64.tar.gz"
      sha256 "447d2842038bb00da5a863f82092c623e9f9aa42dbb0586551441cef36f18361"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.0/archagent-darwin-x64.tar.gz"
      sha256 "5eef1521f0eee414c4f486cfad3eaff8dca4ff708e9d265f67df3fa8c5a2b41a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.0/archagent-linux-arm64.tar.gz"
      sha256 "1dc379950d1ee02886c59b5eea94fa4164a1b7be3712db57d348eb03465ecdb8"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.0/archagent-linux-x64.tar.gz"
      sha256 "425b044e0e157550fd30f1d169dce6bd2286ffcf70e83b4d0187478c35396cf0"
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
