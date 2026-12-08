# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.18"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.18/brain-aarch64-apple-darwin"
      sha256 "670410848929ad697fd656808763916af5802eaa3a789e391840a4e08ee4e2d6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.18/brain-x86_64-unknown-linux-gnu"
      sha256 "192766c553394f8757c1275d4fbcfee9f97db50977b7fa6e61dfd2b544454759"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.18/brain-aarch64-unknown-linux-gnu"
      sha256 "5ba25f1347853a196473043124d441ed72061a6d68e6b468afb9b63ecfc97341"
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
