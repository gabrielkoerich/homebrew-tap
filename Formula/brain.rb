# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.16"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.16/brain-aarch64-apple-darwin"
      sha256 "a332501808ef67a2304956b7173c92b07dcbf5e935ac5892d0f75427c9fe45bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.16/brain-x86_64-unknown-linux-gnu"
      sha256 "0eff7c449d7d64be6e2f837ffc43bb5755d475024528e4c475dd1d96f3bacb74"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.16/brain-aarch64-unknown-linux-gnu"
      sha256 "6ccf85373c73d8e11ffc7a0fa19a899d612f70d21d42f11bd2a7281bbaba8363"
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
