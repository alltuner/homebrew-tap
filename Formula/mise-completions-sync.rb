class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://mise-completions.alltuner.com/"
  version "0.5.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.28/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "49ed98f24b5d0c27d7724c413fc381b590b5fe4c6706bcaad907b7e0e9231854"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.28/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "8bcb8fbc5843e7eb51c9a0a9b74fe003490dd362f320fac0bc9e9a4e30c15c89"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.28/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b02170dcb8f3209e5c5aaf0b3722707d54509abf7894dc1f2393b2ed2ba1fe6"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.28/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4ab62a61d5de264eb25a9a0e7a48998d5e9355be84edc60289a79b2d626b0da"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
