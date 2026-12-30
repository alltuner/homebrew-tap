class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://mise-completions.alltuner.com/"
  version "0.5.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.29/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "c1f7a120a86bff67de0a03044dfd12e0e7a73e2a716c8465718fd031fe16169f"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.29/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "ae88e9df4e9d44b14ada985956b7d321d1e283d69a2250b941e1be33230df9f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.29/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9cc35aa9136a894134ab07db658151d8c45d423165dc8fcfc675bb2bd2df68a4"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.29/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ead70384bf1fa6c15e1a27a7c7a01a039a9365eaa774e8a28a5974b67b6d745"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
