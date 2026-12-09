class Archagent < Formula
  desc "ArchAstro agent platform CLI (org mode)"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.64.1"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.1/archagent-darwin-arm64.tar.gz"
      sha256 "965ed08a6517f4f6b54ac8189cdc2149ddc5d556b1f892d1ff27947765eae3ec"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.1/archagent-darwin-x64.tar.gz"
      sha256 "c6ed17ce9627a12ea6391d50833a6dc76e3570e98403f86f5921c9f2e25cfe98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.1/archagent-linux-arm64.tar.gz"
      sha256 "4520cab5847cedd5a78a83194c1e4e10f8e60e69716e5dccde07428b0bdaccce"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.1/archagent-linux-x64.tar.gz"
      sha256 "9ace9a6807ccfb0117b5fbc08efc9730dedc68fd57035ca26715a1126275c7f4"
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
