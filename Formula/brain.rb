# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.31"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.31/brain-aarch64-apple-darwin"
      sha256 "6cda840fa2eb2afcedd583396e0456a07cac47256a1affec978d597e7c6ee6fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.31/brain-x86_64-unknown-linux-gnu"
      sha256 "3793bbbbc45f900d58139d92fd9d9f5061d71b0d0ac80e48e2f9d9076f9a1a0b"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.31/brain-aarch64-unknown-linux-gnu"
      sha256 "7765f3f601b4eefb9797dde5b3369034cdd03ac58a7d5b878f7589628c7851e0"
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
