# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.33"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.33/brain-aarch64-apple-darwin"
      sha256 "ce23771b9ca85bd9becfe6e648cf2cf34df5b7d523b5c57c176f8c3989c67787"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.33/brain-x86_64-unknown-linux-gnu"
      sha256 "a089ce1a74ce246d30c85eeac0c73585a5fcca33d8dffb9447dc02925974135c"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.33/brain-aarch64-unknown-linux-gnu"
      sha256 "13b34ac872750c081f8dd01dfe5440a6fe6f9ba289f05c66669ebfe92e52bbdd"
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
