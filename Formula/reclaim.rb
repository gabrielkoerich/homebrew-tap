class Reclaim < Formula
  desc "Free disk space on a developer Mac, with real sizes for copy-on-write clones"
  homepage "https://github.com/gabrielkoerich/reclaim"
  version "0.6.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.6.0/reclaim-aarch64-apple-darwin.tar.gz"
    sha256 "49dc91b41d61b2ff5ee198ce9078e5c6dc0bf336cca3836fa09a80987646b235"
  end

  on_intel do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.6.0/reclaim-x86_64-apple-darwin.tar.gz"
    sha256 "98f2917fc6979c122acd044a14c35b6bcef40ab222f864de2145807760ade257"
  end

  def install
    bin.install "reclaim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaim --version")
    assert_match "usage: reclaim", shell_output("#{bin}/reclaim --help")
  end
end
