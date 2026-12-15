class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://vacant-cli.alltuner.com/"
  version "0.4.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.24/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "14b9f621c292b5fc4b051ab579cdf34c1a7d6479cec84475b768bb733cab5bf3"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.24/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "b181be38403feeffb90d966f871de812d5899849b495b3502ea7d59ab05ba499"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.24/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a172c80835f0851089f4e676de88aaaa7f27f190e6b772a42f40002351f0ef66"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.24/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "852be252ac1b69b5ebdc4819e20ad11284d48a937893acb9a3cc47d3a000e33f"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
