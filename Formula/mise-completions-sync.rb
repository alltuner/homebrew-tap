class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://mise-completions.alltuner.com/"
  version "0.5.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.25/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "4565b5e018ce61fbda235830087ce8c53779a3412dbc1dd2749629e84acc627e"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.25/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "0ca10a17ad69fac75feda099f62e05f996d2da0c3449d47fc9f6584037099e8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.25/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5cde40f78fbc26cec0789bdc62fbf2799065fcf6a36afa47abbbf5ccfbcd546e"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.25/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1dbf6a1bee1e352936ccc2c30f21e5bf97609e0763aedc0de209d821ffb1be6d"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
