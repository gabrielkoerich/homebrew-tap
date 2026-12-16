class Reclaim < Formula
  desc "Free disk space on a developer Mac, with real sizes for copy-on-write clones"
  homepage "https://github.com/gabrielkoerich/reclaim"
  version "0.4.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.4.0/reclaim-aarch64-apple-darwin.tar.gz"
    sha256 "388ce78b06a8c3ec1c5a7f654ac7fc9c31681c1e1b47b07cb3af9ccd9ebd121f"
  end

  on_intel do
    url "https://github.com/gabrielkoerich/reclaim/releases/download/v0.4.0/reclaim-x86_64-apple-darwin.tar.gz"
    sha256 "c3f4d091e1280d1ec5546c0bce09c7549a936ec15a6ad43a4de08ba653dd8296"
  end

  def install
    bin.install "reclaim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaim --version")
    assert_match "usage: reclaim", shell_output("#{bin}/reclaim --help")
  end
end
