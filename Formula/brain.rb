# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.11"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.11/brain-aarch64-apple-darwin"
      sha256 "500653a9e6d5ed0fe514b8ccc58773632aeb03e2ff3449827f7840eb83e6872d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.11/brain-x86_64-unknown-linux-gnu"
      sha256 "7ac8e7adf208c21af74c2d83f7a43f52644f258f0a00f9ab922e5287098bff94"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.11/brain-aarch64-unknown-linux-gnu"
      sha256 "f8a85fe2a35f5c825f34f74ddf84b1d537606d555df69d381f88ba1fae608b04"
    end
  end

  head do
    url "https://github.com/gabrielkoerich/brain.git", branch: "main"
    depends_on "rust" => :build
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      # A release asset is a bare binary named by its target
      bin.install Dir["brain-*"].first => "brain"
    end
  end

  test do
    assert_match "brain", shell_output("#{bin}/brain --version")
  end
end
