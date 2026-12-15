class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://github.com/alltuner/mise-completions-sync"
  version "0.5.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.24/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "257bb5662c7bf59c857947aa756d720134c24b49f8f34b7dc7bd26644a7b068b"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.24/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "726ee108a5b2ff65a641839eba36056daacdc99793de968d00027016b61eec67"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.24/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "510092ae4d83f5109204f164af98fec48b5c4dec8720d76422da5e12265fe209"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.24/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1166bb88ab8107c21871545cfc081f36dfa987569d1a9179a0e7ec5e3bb0d2f"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
