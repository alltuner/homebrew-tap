class GitSprout < Formula
  desc "Drop-in git worktree add that clones the tree instead of copying it"
  homepage "https://sprout.alltuner.com"
  version "0.1.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.9/git-sprout-aarch64-apple-darwin.tar.gz"
      sha256 "47aeb3fae06a99fe645a916756838c571b89173e85cdc8b0c4b2047d52fe0020"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.9/git-sprout-x86_64-apple-darwin.tar.gz"
      sha256 "7fc225a3b464b0dee467a4ea15c1000d29ba814c16a719d2f732cfa4c62918b2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.9/git-sprout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a5ec3ad4d7e01ddbfc1706c132e01892afb76c076fd21c0af90f8f7b2c7ccc1"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.9/git-sprout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0cf7f26e7ee30b9265b4f6eebcf916247c1d45d6b281bb68b9dd64b29cead8f5"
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
