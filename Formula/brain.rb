# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.6"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.6/brain-aarch64-apple-darwin"
      sha256 "3da3ad3a53c7fa78b9db1bd5107d5c42152158c3dbd42224604279a7c19b8ba4"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.6/brain-x86_64-unknown-linux-gnu"
    sha256 "a3b97e05fd5c3f89849337226153e89cd9bc5263e8842e46c1b307df01f3bad8"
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
