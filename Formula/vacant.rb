class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://vacant-cli.alltuner.com/"
  version "0.4.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.30/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "5570dab8593acc7fcd08b13242fbed0c8800ad80c27235a5f5b3acf507dec0a2"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.30/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "f3ccf75e4a4b13baddb92f287c1d14f2a6fc6162f4aa339de86c616e23074a55"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.30/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "02a18d965c20f7346cb7bb64f499ec321e2416d29893e207c8f681c8fe37b95f"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.30/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "55c70e9897dbbab4be6e47712df08ec03fc5cb540060a48659ab8ccd39f41de5"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
