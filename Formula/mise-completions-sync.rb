class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://github.com/alltuner/mise-completions-sync"
  version "0.5.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.22/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "cab12f9ced862d73b2f6da06b02d4c06213899f1ec3d3c9907ed9e849ce60d60"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.22/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "c1f7e9f96d179ec6efd48892c59e866c0a282191530ec3c717b71acfb2d71f7f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.22/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d88c2850e8e66929ac303f0ca14bb576233b4da7b565f5186d6d6a4048271595"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.22/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "021fe403ee16cc7945469ca5adbe5b887cdaa52255e3476c2a73c6fc7b011e86"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
