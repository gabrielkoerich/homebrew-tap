# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.19"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.19/brain-aarch64-apple-darwin"
      sha256 "63996c8246efde31d0cbbd709c46eadf9c45766da640f5d26d7e0b5a8ba7ccf2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.19/brain-x86_64-unknown-linux-gnu"
      sha256 "969b39ad9ee8c57ce53d157be818e0e749ee798a4a78362a8023cb9893be2a34"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.19/brain-aarch64-unknown-linux-gnu"
      sha256 "335301c68e0af9338c778785c5bd19148755a3cb516e039d9f9f504c72affd58"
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
