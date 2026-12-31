# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.34"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.34/brain-aarch64-apple-darwin"
      sha256 "fa14ce74ecb7ede7d5680e7a8a1e803792b5945ec578ef91ef7d9a50f3a07d7f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.34/brain-x86_64-unknown-linux-gnu"
      sha256 "a7b8ad673e03b81007c5efde27e152364208475cba40293b54bf9b8b4f8d9f54"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.34/brain-aarch64-unknown-linux-gnu"
      sha256 "ac37e3503da101c09d0bb8a0ead703a35b8beba291b8d43d597cba46a2d15e60"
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
