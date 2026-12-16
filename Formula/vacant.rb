class Vacant < Formula
  desc "Fast domain availability checker via authoritative DNS"
  homepage "https://vacant-cli.alltuner.com/"
  version "0.4.27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.27/vacant-aarch64-apple-darwin.tar.gz"
      sha256 "4dbc439dadbca284a25b91b1309ec5cec51fab543db11bbc8136a2c65d421aa3"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.27/vacant-x86_64-apple-darwin.tar.gz"
      sha256 "9b5c85ad56e9b4f2f3ef2a5e02442df59ec3b5f4ce6fbff8b2083e4f4a84ff39"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.27/vacant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d64b52ba34286ebe43f693e195602351f24601badb0741716e300601b425353a"
    else
      url "https://github.com/alltuner/vacant/releases/download/vacant-v0.4.27/vacant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f2c8766dc3f19d8cc71d6553dff96d8c60b1cdb6ad9d207772cf13e331577b18"
    end
  end

  def install
    bin.install "vacant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vacant --version")
  end
end
