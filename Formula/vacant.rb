class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://github.com/alltuner/vacant"
  version "0.4.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.23/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "16ce0bb9d27163d34b310973c3d7636912219b39340bed7662a7d8f8c20f61cb"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.23/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "a3f2eb8b28f2370b0068345610dcc920ff188f3cd4bbb8fe6d72121c85ca34f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.23/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2b3ad5775db5de997a481d9b25250635f3f2f2bf0a4ece04012d4b8070c1831"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.23/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbc8f39e3fff1cbae82ed6c5a1b96000f90ff815fa3e917634b743346a26c7e8"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
