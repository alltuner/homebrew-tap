class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://vacant-cli.alltuner.com/"
  version "0.4.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.29/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "f535bce5f5b200145d2f8c6876f779926be1a2b05ab80987a90d8bc3142967fb"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.29/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "31abcab3fe89e7569d8851c0c5c59b8953ed4f7e3d6f76b0ee1e5bd9155fb14a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.29/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f42e063008cd06aaa79e3bd08600924f23b7c983060d8204c9f8105b9fa6bcce"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.29/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87107ef8fb97288dcaaac26f93352312900407708476fc6be8742a660a8a5cce"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
