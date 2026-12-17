class Wed < Formula
  desc "Single-binary live web editor CLI for Markdown, code, and config files"
  homepage "https://github.com/ivanusong/web-editor-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wed-aarch64-apple-darwin.tar.gz"
      sha256 "fad8c085ff45917026c1f7a4936731cf608a54db55f53bc49836cc8a2cb727ff"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wed-x86_64-apple-darwin.tar.gz"
      sha256 "0c2005335b94b769405b99952b180f9441d10dbb1f64de15d28b6c089b8f73e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wed-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5296d997adf5c62aac462ca1c720f64ececf3f4cfb5737171012dc9c3c160a3"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wed-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38466708d088d05de011e918c86115551886486085e9d31096243090579c4dd1"
    end
  end

  def install
    bin.install "wed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wed --version")
  end
end
