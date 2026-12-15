class Mde < Formula
  desc "Single-binary live Markdown web editor CLI & Neovim plugin"
  homepage "https://github.com/ivanusong/markdown-edit-cli"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/markdown-edit-cli/releases/download/v#{version}/mde-aarch64-apple-darwin.tar.gz"
      sha256 "850e2c67e866d896cc30961db3718977ad7d35ec686d2561397922874fa5ed55"
    else
      url "https://github.com/ivanusong/markdown-edit-cli/releases/download/v#{version}/mde-x86_64-apple-darwin.tar.gz"
      sha256 "a231a3b490d41ef9fafa15b845ae43c2464e1e497c5d686e615b43285f3d3b7e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ivanusong/markdown-edit-cli/releases/download/v#{version}/mde-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47b51d3582a29b5de2f3a57852042e50190baa731e2e46d9e73d94f5419296e8"
    else
      url "https://github.com/ivanusong/markdown-edit-cli/releases/download/v#{version}/mde-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81255506844c9497c522a4bafc5c14a5ecb3e32e3ee891b55c8790132ffbd94d"
    end
  end

  def install
    bin.install "mde"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mde --version")
  end
end
