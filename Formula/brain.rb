# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.22"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.22/brain-aarch64-apple-darwin"
      sha256 "983626940cc5f1dba0374a3fc08b52b665aedafb496bfc2078cc78bcf82e2783"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.22/brain-x86_64-unknown-linux-gnu"
      sha256 "e8e271cbead4238b735b12dd22d263be1a5ca74ef16ace3c27020616df619a05"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.22/brain-aarch64-unknown-linux-gnu"
      sha256 "4aab6ad2dd38dbd01f19fea35939b9a4d3d488bd4006110b661cacc9032caf34"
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
