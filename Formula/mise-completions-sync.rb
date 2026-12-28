class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://mise-completions.alltuner.com/"
  version "0.5.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.26/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "4354ff18e2e758da2b6b2f3908061120fa7c38a2ff0d0fac6bb4fe2730addc77"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.26/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "1bd66f70b776a1deb594b15861d2dc6bfaf09f69c105eeb5c658049c9fd1cc26"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.26/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dfc3298a5919fde8cba109438fea911faebf0168fc0b8d498b6b8f0dff7e624b"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.26/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "928d73d91cc4d353d0b9f4fb6b634983739831b794d6bcacddd6e17a5c7b5091"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
