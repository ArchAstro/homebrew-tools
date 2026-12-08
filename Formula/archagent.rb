class Archagent < Formula
  desc "ArchAstro agent platform CLI (org mode)"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.63.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.63.0/archagent-darwin-arm64.tar.gz"
      sha256 "ebfc2473627d92b486847a6c418826c0c12bcfe6eb9d61db95e8b606c2fa616e"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.63.0/archagent-darwin-x64.tar.gz"
      sha256 "44ecf17fafb4132d99cb4bce0860388ecdf5033f0672af2fa40e4b45398ee9b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.63.0/archagent-linux-arm64.tar.gz"
      sha256 "58a6739613941f40c035a6bc4d07f135567084416d49b82b6ef741c832a6f461"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.63.0/archagent-linux-x64.tar.gz"
      sha256 "85af01ec5886c7fcc00e28e76ec25526f414bf48ba273b145f7d79e20efb54bc"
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
