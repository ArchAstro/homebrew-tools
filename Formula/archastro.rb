class Archastro < Formula
  desc "ArchAstro developer platform CLI"
  homepage "https://github.com/ArchAstro/archastro-cli"
  version "0.64.1"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.1/archastro-darwin-arm64.tar.gz"
      sha256 "7a80cb1ae475b65120e23aff2dcf58414a9af82a97b3a2586f360281a0c7a23b"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.1/archastro-darwin-x64.tar.gz"
      sha256 "9ae78ebb706393013d3761f22f0acca93b9f3d6fcd2c67459a658aa7040ad594"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.1/archastro-linux-arm64.tar.gz"
      sha256 "1a00034123b2967c0a392d546664115a50a3a2ca3e261ec5f7a957bc9daf54a9"
    end

    on_intel do
      url "https://github.com/ArchAstro/archastro-cli/releases/download/v0.64.1/archastro-linux-x64.tar.gz"
      sha256 "7feb71b3ea94b7c2d1ac8bb87d42e62e194cc95570f2ea9b41ab456325eae9ab"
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
