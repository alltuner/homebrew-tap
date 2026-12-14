class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://github.com/alltuner/mise-completions-sync"
  version "0.5.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.23/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "3fdc811d1b4bdf8657211e853532acc32b0d6e04710836a06eb507641cf579b9"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.23/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "3ceb74ffd3035efb3b942acba6f3d7a2f8776553e7016c92d00977f617d802b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.23/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f297a7dea774dfb11c1fbef70cbf090a43796e1cf942cf74471a5bcb387e80d7"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.23/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "688e64fc075717173b8dcf0833649323d33a199050e82a7eb48024787434074f"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
