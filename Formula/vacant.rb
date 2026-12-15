class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://vacant-cli.alltuner.com/"
  version "0.4.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.25/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "31bfa5a2dca1d710d14342a220e463131a1f50611b10362aec7b23e03d5b79fe"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.25/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "e08c3a0ee056a6d9e2c0e05c0dd59f357f3d852168df0469d402675bf258661c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.25/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96a33e6638fbcbc0f7d28170c1b6d5fd69c2bb81ab5dbd3599b6fa57d35c18ca"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.25/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e31abd8329b7d60af0711fd5a1030871f1af5fb73c138ae2445024b38a1e818"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
