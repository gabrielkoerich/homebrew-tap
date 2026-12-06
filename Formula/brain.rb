# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.12"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.12/brain-aarch64-apple-darwin"
      sha256 "be8be5b739a74c046a8eeab4f9aa8a8559d691facfab17b054e38d464646eaaf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.12/brain-x86_64-unknown-linux-gnu"
      sha256 "20373c8d3592ac1f008e834e1c53d1f02ac5f6ed23a728deb040972a6b227882"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.12/brain-aarch64-unknown-linux-gnu"
      sha256 "96cd8f73051db348f3f7a8448041820434682c1792fc1f52c2f7cad3739f9b5f"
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
