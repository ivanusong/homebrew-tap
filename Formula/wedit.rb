class Wedit < Formula
  desc "Single-binary live web editor CLI for Markdown, code, and config files"
  homepage "https://github.com/ivanusong/web-editor-cli"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-apple-darwin.tar.gz"
      sha256 "55aa49f38223c2a7cfd0efdfc2473e6c04a68a83a14c52f5b68231de6ba4f176"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-apple-darwin.tar.gz"
      sha256 "1d0bb9e1f32843dca3d006351ef14c1c36ddf2f66fcf83c770db58caeb1b61cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bc4d3607f9715e362f9b7dd6267ad57b11f6d2da678b8aacdfdb0c043880516f"
    else
      url "https://github.com/ivanusong/web-editor-cli/releases/download/v#{version}/wedit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2432b27f755b653a481f093de620efd4c81478a71c08f5685f38eff2ab394aa7"
    end
  end

  def install
    bin.install "wedit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wedit --version")
  end
end
