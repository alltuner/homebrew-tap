class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://github.com/alltuner/vacant"
  version "0.4.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.21/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "e87419f9b7fd4ea65db5ece351405887816dcaff458d5dcc6a4692aa5f48b3da"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.21/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "5ff00abca4afd944a3d7f655fdc26191b5e0850a96afe5077a9826489a280083"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.21/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1a8b164ae24aa6d02e8855358ef1e70775af983bd634d6d8e9e72231a29268a4"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.21/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc06031ebc7e705974aa001504cd50866a07d6754a2a1c20d808c0a5c5fd876f"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
