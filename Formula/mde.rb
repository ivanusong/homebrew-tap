class Mde < Formula
  desc "Single-binary live Markdown web editor CLI & Neovim plugin"
  homepage "https://github.com/ivanusong/markdown-edit-cli"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/markdown-edit-cli/releases/download/v#{version}/mde-aarch64-apple-darwin.tar.gz"
      sha256 "1b76a7c49217f965e01d7586f036cd2b13a7ecab0408083d1afa230a9d162908"
    else
      url "https://github.com/ivanusong/markdown-edit-cli/releases/download/v#{version}/mde-x86_64-apple-darwin.tar.gz"
      sha256 "c2fb4010c4f701f1128179b5adf879456f15e9cdc6a8cd9f0841a9acc3d3e88d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/markdown-edit-cli/releases/download/v#{version}/mde-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dcc1a3a8ba901a832fc6e37b994318c7884c2d57048c650dbb69bdf7f6defcd9"
    else
      url "https://github.com/ivanusong/markdown-edit-cli/releases/download/v#{version}/mde-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d370bb9a6f774052f819ce4f255c7c3d4b7b2cb4a2606be2f77f29de5133c347"
    end
  end

  def install
    bin.install "mde"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mde --version")
  end
end
