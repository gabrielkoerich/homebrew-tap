# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.13"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.13/brain-aarch64-apple-darwin"
      sha256 "b832cacb461b329913439fbcd2c9855a08520b8f7158c96e0a885b7416c70a8d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.13/brain-x86_64-unknown-linux-gnu"
      sha256 "87f8b6f625df74324359a5d3daf674c5de0040ae63aa474861233db0554bb5af"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.13/brain-aarch64-unknown-linux-gnu"
      sha256 "8d2bf51097160e59e1c19751aa7acc84eb2d0c9c252370912fdf6d29f97440d7"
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
