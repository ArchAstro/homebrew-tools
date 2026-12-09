class Archastro < Formula
  desc "ArchAstro developer platform CLI"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.64.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.0/archastro-darwin-arm64.tar.gz"
      sha256 "5e8a9ccbe0fcde705011a4fc314f14ddd783ba68420285249de26c2c87353c12"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.0/archastro-darwin-x64.tar.gz"
      sha256 "e523704eeaebf92087248f3bf8db2306d3b22a305a13b155dae9d9abcad00d92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.0/archastro-linux-arm64.tar.gz"
      sha256 "b52beee87db76af12a19706155f29c173d8e9344ea9c73be9e0cd3577dc79ecb"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.0/archastro-linux-x64.tar.gz"
      sha256 "b787dade1921269adae303c464be14f1515a800bd0b212484a3622c5c7b97e1f"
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
