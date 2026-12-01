# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.4"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.4/brain-aarch64-apple-darwin"
      sha256 "7fb1cf3f51b121217e36ac8b709585c9893451a0dfaafeeec00a2bfd1d6ca4c6"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.4/brain-x86_64-unknown-linux-gnu"
    sha256 "3dc89bf525df51bf524fdd162c9df485ba6beffca48350e8d1894ee2cc35e358"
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
