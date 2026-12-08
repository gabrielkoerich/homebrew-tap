# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.15"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.15/brain-aarch64-apple-darwin"
      sha256 "70b031a36b6ef92cc0854cf8ade34ad3bbda40e8fd401dcc8fe482077052742c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.15/brain-x86_64-unknown-linux-gnu"
      sha256 "c40b3bebd5fe09b4c32b2ee90a50b7df00367303881220d7b249357656aa91c6"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.15/brain-aarch64-unknown-linux-gnu"
      sha256 "acd1c74e5d2d65a5c6af8348d49356bffff0c2718899ac1e2178131b2bb5fb9f"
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
