class GitSprout < Formula
  desc "Drop-in git worktree add that clones the tree instead of copying it"
  homepage "https://sprout.alltuner.com"
  version "0.1.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.10/git-sprout-aarch64-apple-darwin.tar.gz"
      sha256 "063e95857fedfc230a60aaa8faf7b9f02e20c095a5670f19ac3eaae5c5bb9154"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.10/git-sprout-x86_64-apple-darwin.tar.gz"
      sha256 "071f91dedb6bfb1473b50405d3a4fa68d66313f73c22ce23833dfb6ac2d9aede"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.10/git-sprout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be718a40928ff4152e91eeb4dbebaeea80142bc49c92f38f797ef334ffd598f1"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.10/git-sprout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f3f341e98973767f1161324763cdd25cf953c6541fb17b2d1d2129e324de5ee8"
    end
  end

  def install
    bin.install "git-sprout"
    bin.install "git-worktree-fast"
    # A link named git to git-sprout. It stays out of bin: a user opts in by
    # putting this directory first on PATH.
    (libexec/"shim").install_symlink bin/"git-sprout" => "git"
  end

  def caveats
    <<~EOS
      To send the `git worktree add` that editors, agents and scripts run to
      git-sprout, put the shim first on PATH:

        export PATH="#{opt_libexec}/shim:$PATH"

      Then run `git sprout shim status` to check it.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-sprout --version")
    shim = libexec/"shim/git"
    assert_predicate shim, :symlink?
    assert_equal (bin/"git-sprout").realpath, shim.realpath
  end
end
