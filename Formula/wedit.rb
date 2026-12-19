class Wedit < Formula
  desc "Single-binary live web editor CLI for Markdown, code, and config files"
  homepage "https://github.com/ivanusong/web-editor-cli"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-apple-darwin.tar.gz"
      sha256 "d2f25264aee9cc5a7704479a627c7b2d5065f6d98f2c9c2842325dfd12f43fc5"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-apple-darwin.tar.gz"
      sha256 "02834a91ee5e555f14a49fd8a944b99cb1e1fc2cc476b2a6b7b0ca29ddb1eadb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "958dd93e240f2218cff883e85e62b8b3bbf169fcee829cc37cd0c9c93907d748"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f1a900125229920d63a5def98618029d905234b893bc47f6e1c80165c9fe635f"
    end
  end

  def install
    bin.install "wedit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wedit --version")
  end
end
