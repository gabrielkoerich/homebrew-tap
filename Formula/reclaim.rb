class Reclaim < Formula
  desc "Free disk space on a developer Mac, with real sizes for copy-on-write clones"
  homepage "https://github.com/gabrielkoerich/reclaim"
  version "0.3.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.3.0/reclaim-aarch64-apple-darwin.tar.gz"
    sha256 "76c2a3e69a41d3f285f59d3e96bf3407662247b0864a8f33691b08a54f00813d"
  end

  on_intel do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.3.0/reclaim-x86_64-apple-darwin.tar.gz"
    sha256 "a3446350e9fa1a06d0d6447a008ee4337a04d926e6cd69ccbd1626c74ce5208a"
  end

  def install
    bin.install "reclaim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaim --version")
    assert_match "usage: reclaim", shell_output("#{bin}/reclaim --help")
  end
end
