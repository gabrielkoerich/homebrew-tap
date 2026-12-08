# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.14"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.14/brain-aarch64-apple-darwin"
      sha256 "8d8b0a5177e19130f904666b5f4f9d55446e90023877e15f50432eaea07fbc17"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.14/brain-x86_64-unknown-linux-gnu"
      sha256 "5892fcb50a3f6e8494a919dad52b0d882e6642816c0d0987c8cedfa82ba66787"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.14/brain-aarch64-unknown-linux-gnu"
      sha256 "9702505a8d1ac2fe189c14e50f039cb39ca87bd3cb38ece60593d2dbf28201a7"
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
