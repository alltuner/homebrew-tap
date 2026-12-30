class GitSprout < Formula
  desc "Drop-in git worktree add that clones the tree instead of copying it"
  homepage "https://sprout.alltuner.com"
  version "0.1.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.11/git-sprout-aarch64-apple-darwin.tar.gz"
      sha256 "04cbe8063b4386056f065dcef927fb48bd37af5b02c09a3defd411f835a97128"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.11/git-sprout-x86_64-apple-darwin.tar.gz"
      sha256 "02828a75ba924d5bfd287659d58bfdda170bbfc2aabfb0d5cbbf6aa8ffc7f30a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.11/git-sprout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ce701790420121aa061c3365367dcfd992d8a8a1630c16227d7bf49e4f73fc9"
    else
      url "https://github.com/alltuner/git-sprout/releases/download/git-sprout-v0.1.11/git-sprout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c40c709b75f923de4075e8341751c976f1c7d8d8e68cc6b0352f120f3ba0e32"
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
