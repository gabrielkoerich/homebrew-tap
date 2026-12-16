class Reclaim < Formula
  desc "Free disk space on a developer Mac, with real sizes for copy-on-write clones"
  homepage "https://github.com/gabrielkoerich/reclaim"
  version "0.5.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.5.0/reclaim-aarch64-apple-darwin.tar.gz"
    sha256 "5b42cab47cb573e7174a361e42dd558521b7c41ec7287b75c025ed0acba218dd"
  end

  on_intel do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.5.0/reclaim-x86_64-apple-darwin.tar.gz"
    sha256 "50460c01ddc566d3c00c1487fe15fb3fe2b6bec01811492db0603aa1c58cd019"
  end

  def install
    bin.install "reclaim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaim --version")
    assert_match "usage: reclaim", shell_output("#{bin}/reclaim --help")
  end
end
