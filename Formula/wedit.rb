class Wedit < Formula
  desc "Single-binary live web editor CLI for Markdown, code, and config files"
  homepage "https://github.com/ivanusong/web-editor-cli"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-apple-darwin.tar.gz"
      sha256 "767f08ce00892bbf197c94d1e9ec01cb6740525304c0bfc515bcf08428e58fd7"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-apple-darwin.tar.gz"
      sha256 "79eec6fecf903e6e0751de5c632183f9430ef368f3d435bf46e567e38086ce37"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b21e7d14e96c020afce4de37264ff7f064729e3672b86a24cf3b8c6b75b91ded"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "801b2703bb1583a2b4b08d53d2834b3d2b6fd2cad1c37f3ee286cf90ebd72ce0"
    end
  end

  def install
    bin.install "wedit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wedit --version")
  end
end
