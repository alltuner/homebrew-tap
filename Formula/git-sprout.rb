class GitSprout < Formula
  desc "Drop-in git worktree add that clones the tree instead of copying it"
  homepage "https://sprout.alltuner.com"
  version "0.1.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.6/git-sprout-aarch64-apple-darwin.tar.gz"
      sha256 "e81e91ef155935eb5a5a9f2db5d6a21b21e8b00f5fcca916eb3dc5eee101b16a"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.6/git-sprout-x86_64-apple-darwin.tar.gz"
      sha256 "45df72bf4b7b75628a86bd3037f7b408e2314c46c931d0e1f5ca6ef71f21a146"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.6/git-sprout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91e69471dbf8d2edcd5ca857feaebab0fc2c9222cb9f48cef4faa4d13e55d31d"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.6/git-sprout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "197a18176c911be8f425b89aa0d772edbe1145edd9e31ef0791d592c9fe6c141"
    end
  end

  def install
    bin.install "git-sprout"
    bin.install "git-worktree-fast"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-sprout --version")
  end
end
