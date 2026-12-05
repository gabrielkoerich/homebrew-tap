# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.8"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.8/brain-aarch64-apple-darwin"
      sha256 "e7528ff9945f7dafa6320083f8d4ee5969146a0309025319cad870e3ec7bd709"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.8/brain-x86_64-unknown-linux-gnu"
      sha256 "7c8b66e0db64eef0aeb33addc816bff2e0e67d35bdd34961a8a61a26d9974da8"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.8/brain-aarch64-unknown-linux-gnu"
      sha256 "54dd4b56a719c7a2b68aeb35e8a57ef5490d53dbd98718d7ff6747491b0bdc4b"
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
