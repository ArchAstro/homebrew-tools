class Archastro < Formula
  desc "ArchAstro developer platform CLI"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.62.1"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.1/archastro-darwin-arm64.tar.gz"
      sha256 "92616cfb62fca3fa513221279644027932d9ffa2f62464c8b1e449072c7bd06b"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.1/archastro-darwin-x64.tar.gz"
      sha256 "53be2b032c74409cd9cd3114c70e28ed55ff8a156882267cc0bc7504cb094e7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.1/archastro-linux-arm64.tar.gz"
      sha256 "b9ca75caa33f1ce516c587827135a728bfdf16e61a6002ebd6fb575bf2ff5aa3"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.1/archastro-linux-x64.tar.gz"
      sha256 "63b4379bfdd89fd59fc896c8588cbb65e8effb13dcc13515fa4bb654ec55e336"
    end
  end

  def install
    bin.install "archastro"
    doc.install "THIRD_PARTY_NOTICES.md" if File.exist?("THIRD_PARTY_NOTICES.md")
    generate_completions_from_executable(bin/"archastro", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archastro --version")
  end
end
