class Wedit < Formula
  desc "Single-binary live web editor CLI for Markdown, code, and config files"
  homepage "https://github.com/ivanusong/web-editor-cli"
  version "0.5.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-apple-darwin.tar.gz"
      sha256 "42045020b4e71ed6428cf8e69417960d30a266bb4e1006cd453577014f28d189"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-apple-darwin.tar.gz"
      sha256 "3322d3cb0fccb3d3df25fa7966e5bda90e9ecb3aa83bc08901b041d6eb412136"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8126a8f4ba1c27c7f24a78d4aab387020a9eb5e5b2fd09beaaaac7da0431ee7d"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f2473c42c230827b0da1010c63a70a491aac88071e84974e94fd29c173b72160"
    end
  end

  def install
    bin.install "wedit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wedit --version")
  end
end
