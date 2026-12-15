class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://github.com/alltuner/vacant"
  version "0.4.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.22/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "a2affa96ee96e99d067da2ab76f9f89391ed624952c31ca8a689d8c2100ba3e5"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.22/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "6b4b985c59b9ff41312064ce897090573f8469107061fcf4c72e13c0b358e8fa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.22/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82ddc9b99755c50b16f496d2af57fcd36a31e89e7d695bab68eae4d5f4527b54"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.22/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65650b21599592571a9992a502fc872cbf6ef023a90fde998e52df08863fa88e"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
