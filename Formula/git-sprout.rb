class GitSprout < Formula
  desc "Drop-in git worktree add that clones the tree instead of copying it"
  homepage "https://sprout.alltuner.com"
  version "0.1.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.8/git-sprout-aarch64-apple-darwin.tar.gz"
      sha256 "bf89c4a5dcc154fd167b0a809b23589c7cae9cd7f7ba8bc2944944411b7857c3"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.8/git-sprout-x86_64-apple-darwin.tar.gz"
      sha256 "4e71c49d6d644c22a37b519706ae68fb6c4a421e1be2ddb7a265a3ff0c155ad0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.8/git-sprout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a594883e1bd902a048c6da7e9cb9ad8e36fe5420b24bfd5ae61406838ac513a7"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.8/git-sprout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e4742082bf0d0b0472e9daa467da0e654d16cabda4ae275e072fa25944776185"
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
