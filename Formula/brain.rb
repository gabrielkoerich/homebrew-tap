# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.20"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.20/brain-aarch64-apple-darwin"
      sha256 "9a79dd00353d3a88d988ca415f70cf855c49d5937edef2969a3c409836eb91c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.20/brain-x86_64-unknown-linux-gnu"
      sha256 "1eb463332f7a9b2da975d6448fed24748e32932a491c2f69504007ee79a9f605"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.20/brain-aarch64-unknown-linux-gnu"
      sha256 "9f67c728a8d963fa159bda96fa295e7ff7a6edf8a0f884dabfc6077d084ad5cd"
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
