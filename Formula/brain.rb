# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.27"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.27/brain-aarch64-apple-darwin"
      sha256 "360d278ec7a1ca9aa0cbf7643df1a8b73c5fee58e0ad417a45f0f942b0e41ed0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.27/brain-x86_64-unknown-linux-gnu"
      sha256 "f522cca64e979eb803d97bf7d234f9d42bc876ef6cc0ba89d80214f01209a3e9"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.27/brain-aarch64-unknown-linux-gnu"
      sha256 "f6300b0fa819dd3f72b2d410cbefd69a8ba5b2972de1ebb9d001a2e52e5d0a46"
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
