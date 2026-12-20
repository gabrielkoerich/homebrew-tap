# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.23"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.23/brain-aarch64-apple-darwin"
      sha256 "d2dc5dc756d2c5f8860349a342e558bd61c4dd2f73846cce17c0e4dd4696ba9f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.23/brain-x86_64-unknown-linux-gnu"
      sha256 "78dfe11af5c908d7c8a911a68c72cae0e1b73f2caf34194c1c6e860563982e0b"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.23/brain-aarch64-unknown-linux-gnu"
      sha256 "e0c0336d9afef15348798246e671d9a7b390472e26e6de2c8b40c243cc598a90"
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
