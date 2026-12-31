# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.35"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.35/brain-aarch64-apple-darwin"
      sha256 "98eb47c465c814a48b8bfa24237e6c4c5bd229dfd70e6e847b9c77329a01314a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.35/brain-x86_64-unknown-linux-gnu"
      sha256 "9f5319adc2047d64ea47a2fe70603eb646c3a98aaffbd6960191ab72548b403f"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.35/brain-aarch64-unknown-linux-gnu"
      sha256 "0f84e2af51418832ea9af58586671a457b968b69a08ffb927361456a5d896569"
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
