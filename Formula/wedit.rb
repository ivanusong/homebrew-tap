class Wedit < Formula
  desc "Single-binary live web editor CLI for Markdown, code, and config files"
  homepage "https://github.com/ivanusong/web-editor-cli"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-apple-darwin.tar.gz"
      sha256 "219dc2e8cbe511184d9153349dd1cfede14e1e6f2f158aa6cfe5c74f5e1851df"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-apple-darwin.tar.gz"
      sha256 "d8336e1fb0e1228ed31d1dbc7742cc2fdfa7f3d8de5c56b6638f703a3a3b4ee6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ffecbd7cd3555519801bc2f4251f4bffed0c831ecc3258f206ffe30c803603ed"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a12e3afab6e13358c31ab623a8298decd7061bb75e18eb35a4e6cbed2b8b7d1"
    end
  end

  def install
    bin.install "wedit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wedit --version")
  end
end
