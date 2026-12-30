# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.32"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.32/brain-aarch64-apple-darwin"
      sha256 "f9b8d98a3882927c053a04ba134e6cc5088b9277ca2a099d61f44dd71085a6eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.32/brain-x86_64-unknown-linux-gnu"
      sha256 "30e64dc35ffb085c7abf81dc7ebb7d18721111ca4c492ca62b1aa3437b9bb480"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.32/brain-aarch64-unknown-linux-gnu"
      sha256 "ef35e422d5f316511e175ca1abffa300003380499232a32958fbe96409df5fed"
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
