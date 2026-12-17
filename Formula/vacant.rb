class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://vacant-cli.alltuner.com/"
  version "0.4.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.28/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "0b4a76def16bb311d1ec0c95144e41a28b32e31187208fa22ab2425ee2dcbacc"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.28/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "5cfe2027d6b76765ce5fa53a0cbb28f72ba2862a86be29b0b1b9486f4dfc343d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.28/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab9819ef9cdfc7ab1ac1506754b440c79c1a97b6c8819ff5266b74757835fe67"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.28/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff6225a75f87218a81b57dd66126c93e97d4b98633afdd14218e88bc97cfb623"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
