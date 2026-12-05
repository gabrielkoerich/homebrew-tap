# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.9"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.9/brain-aarch64-apple-darwin"
      sha256 "01d8273a766f57cb37e2cef5184f26e658b931c654425a74471de03d76182143"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.9/brain-x86_64-unknown-linux-gnu"
      sha256 "9fa56e837b935b6dfb6631c2d7a4d32045d8b751eb7be3a0c58eecb770f353cb"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.9/brain-aarch64-unknown-linux-gnu"
      sha256 "af05eab78bd9144374e9a4622be035de8912f9331de75000f3b227e6609a21f3"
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
