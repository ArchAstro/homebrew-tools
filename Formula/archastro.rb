class Archastro < Formula
  desc "ArchAstro developer platform CLI"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.63.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.63.0/archastro-darwin-arm64.tar.gz"
      sha256 "5f956868ef2f70243cbadf72f79cbcf7c980c966967473f9c59e294afade200b"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.63.0/archastro-darwin-x64.tar.gz"
      sha256 "be5d2819a5c7a03d1c9ee0e4107306292309e9d54b359facbcd38ccd8ebdab72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.63.0/archastro-linux-arm64.tar.gz"
      sha256 "1d22f5e90ea62b28ef7ba5d425ef0bf42a06c4cddca80d0100c332719c3e2ba3"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.63.0/archastro-linux-x64.tar.gz"
      sha256 "24905f6cb6ace9a2a5fd130dd56878e5ca51cf11fa01261995e28b4a654bb029"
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
