# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.10"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.10/brain-aarch64-apple-darwin"
      sha256 "99d369ed64dc5a9550b8961a34d2a1d5e4fdfc73ce9074efb87499b3adab89fc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.10/brain-x86_64-unknown-linux-gnu"
      sha256 "a042ed098d5c136023aa8daac7788705d851580f0541ca1e733a710e874edea4"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.10/brain-aarch64-unknown-linux-gnu"
      sha256 "cdb9268b93aa4d17d99a670490a92fbbca1828faea5b9ecd4e9c4c3cf41d3021"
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
