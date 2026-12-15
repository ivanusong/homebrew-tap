class Mde < Formula
  desc "Single-binary live Markdown web editor CLI for Rex remote sessions"
  homepage "https://github.com/ivanusong/rex-markdown-edit"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/rex-markdown-edit/releases/download/v#{version}/mde-aarch64-apple-darwin.tar.gz"
      sha256 "2da6529dcf8a50d5840841004e5705c5c491cf344d02ed08beb83e7f28352b81"
    else
      url "https://github.com/ivanusong/rex-markdown-edit/releases/download/v#{version}/mde-x86_64-apple-darwin.tar.gz"
      sha256 "e8e552434a65e2026ad71fa5ec91eceb40cd24b43057ff2f2cc0fa2a8707ac42"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/rex-markdown-edit/releases/download/v#{version}/mde-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8bac97edf31a683ad63c964736c2a63781c9d73e7ed195878abb581214e38c5c"
    else
      url "https://github.com/ivanusong/rex-markdown-edit/releases/download/v#{version}/mde-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1504f260bcbb308b383540fa9c5e6b3482ba1dba2c1a72f11eb2d59eafae0d4c"
    end
  end

  def install
    bin.install "mde"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mde --version")
  end
end
