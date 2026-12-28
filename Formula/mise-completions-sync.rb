class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://mise-completions.alltuner.com/"
  version "0.5.27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.27/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "11dc1c4fc0989d55325c76e7831ac13f9f26a0fa6fa70840ecbdc03b7f54b0ac"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.27/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "9d83856096237b6f588462a51fdf56edfac62474e41edaaff64f4d964471511e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.27/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5b1acb43d7b6f69d5c4d209e8dd924214e94bc74ed1620159dd66ad5179d8ad"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.27/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7b86dc753d4d9f3d42b365bc3650fa6bab11c196cb073e1f5807a2ab8714170"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
