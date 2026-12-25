# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.28"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.28/brain-aarch64-apple-darwin"
      sha256 "28417f18629abde84326a3f2c7e6cbb9cb17f980cf7b51c43d21575060b3e265"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.28/brain-x86_64-unknown-linux-gnu"
      sha256 "c061ff1943f27a74051bd3872dc1bbeedb3b64a6ff771db49187b0573d266e7b"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.28/brain-aarch64-unknown-linux-gnu"
      sha256 "da47bf745e690578c981b0b4dc0a783b41169aa34907a1812e6e58f9ac2203cd"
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
