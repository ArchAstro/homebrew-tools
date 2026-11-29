class Archastro < Formula
  desc "ArchAstro developer platform CLI"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.62.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.0/archastro-darwin-arm64.tar.gz"
      sha256 "2cc1acf7d5b885dfde4044a6eb23fd9d961bae92ae42fc3412d4a2b7973085e6"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.0/archastro-darwin-x64.tar.gz"
      sha256 "72d4e8916fd47eb8424c8af0d58cbc76a7cad4452fa7e92dca82c2c4f7b14ce7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.0/archastro-linux-arm64.tar.gz"
      sha256 "62648ae7633e7a8b12d9309872e137486e56aea114b8c799e36a77ffa820e90e"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.62.0/archastro-linux-x64.tar.gz"
      sha256 "1f57cc82be37081dfd3782940fc2f6419c0739686a5c238cd187d8a603ce12fb"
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
