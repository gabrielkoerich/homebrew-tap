# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.17"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.17/brain-aarch64-apple-darwin"
      sha256 "37ec5f82eebc27b2d4a9ae5d5a267b9797223c22a4e91ba1f4885e2a09ca1260"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.17/brain-x86_64-unknown-linux-gnu"
      sha256 "601f8e7dd382c73e12d8ae688d3120ac32cea44ec781353ac8c80f2547ec300f"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.17/brain-aarch64-unknown-linux-gnu"
      sha256 "b1d1ec1b6226c9bfb4d3846be38d9d10711894637a06268928a1f3cc6245e559"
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
