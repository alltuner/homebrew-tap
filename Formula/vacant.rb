class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://github.com/alltuner/vacant"
  version "0.4.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.20/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "ea882516f15784aa11d3c144a8adb3ea0ceddc14567e99b84210f0a58fc74cfb"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.20/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "eaaed8e262065565c0961fbbc9c7289ad7d03594537b9956673bd2f4e88a0a5f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.20/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0987097bf19861da716efa1f7259c90097f2e2561d02ea29d949bb3d58cf35e"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.20/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dea9a9e672cd2abf85836b2f8ddd1ecf970fc6d0df2de0904ca9698f35844423"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
