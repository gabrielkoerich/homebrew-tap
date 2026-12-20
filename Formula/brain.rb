# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.24"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.24/brain-aarch64-apple-darwin"
      sha256 "02b704cd9d3f664eae0a19d7c30420677f51d8ad52bdb10f2ed321d72b17bb43"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.24/brain-x86_64-unknown-linux-gnu"
      sha256 "836268579e0822b62f4a6e999e0cb1bc616b26372d232c49bc8df64d10ad082d"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.24/brain-aarch64-unknown-linux-gnu"
      sha256 "9c19dcfff91a8a13ee72e9b43e684e969cd0792f13af222915e7a89dfecd27a2"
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
