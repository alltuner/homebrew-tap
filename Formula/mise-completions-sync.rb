class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://mise-completions.alltuner.com/"
  version "0.5.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.30/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "0dc4af12fa6b2407b9d7900a2687dfa392afd6975ead88919c67ff5c6f97698e"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.30/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "7da62c8c38026b5d2d72f23e429c6e619d577555e282b7147f93bc1490bae0b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.30/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d15708eedae6e1b4c52f2015a2696f0ff6ef6ed06508893b61c653a6a631af9e"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.30/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "40eca8f6d2ffeddc56ebc1cd4e03b8c3322b8ee44a1d6df0631a5a74ca0eed0e"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
