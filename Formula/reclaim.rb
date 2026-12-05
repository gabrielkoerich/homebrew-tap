class Reclaim < Formula
  desc "Free disk space on a developer Mac, with real sizes for copy-on-write clones"
  homepage "https://github.com/gabrielkoerich/reclaim"
  version "0.2.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.2.0/reclaim-aarch64-apple-darwin.tar.gz"
    sha256 "8740b73799e727e6d9f696c7728e4c81215d9c8be4910512f05c4aef32875ee8"
  end

  on_intel do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.2.0/reclaim-x86_64-apple-darwin.tar.gz"
    sha256 "0dcc0cffd46138dd4e1c1d63bfb6c2fb898e419ff3018105099202d8e066e359"
  end

  def install
    bin.install "reclaim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaim --version")
    assert_match "usage: reclaim", shell_output("#{bin}/reclaim --help")
  end
end
