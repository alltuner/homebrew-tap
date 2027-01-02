class MiseCompletionsSync < Formula
  desc "Sync shell completions for tools managed by mise"
  homepage "https://mise-completions.alltuner.com/"
  version "0.5.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.31/mise-completions-sync-aarch64-apple-darwin.tar.gz"
      sha256 "55537e478e27c85f06eab6b2959f75249488b0b17610da107f696e0b7f6c24d7"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.31/mise-completions-sync-x86_64-apple-darwin.tar.gz"
      sha256 "7b159b8aa5217c0f572e569c055535a22e1a2ecd7a70e2dbd812580ec414c158"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.31/mise-completions-sync-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9045de8225b64895995bb7452f8f3e252f2d1d396982002d6cfd13522931f517"
    else
      url "https://github.com/alltuner/mise-completions-sync/releases/download/v0.5.31/mise-completions-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03e632024a9f33602e082d6c41023bc5c1aebc9af899b51213d2de8d46032621"
    end
  end

  def install
    bin.install "misecompsync"
  end

  test do
    system bin/"misecompsync", "--help"
  end
end
