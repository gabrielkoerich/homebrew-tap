# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.26"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.26/brain-aarch64-apple-darwin"
      sha256 "32493622e055488664cf8b927e11e65a0d5a04420963d59ecc6001a19e6f8979"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.26/brain-x86_64-unknown-linux-gnu"
      sha256 "c99314594dc158ac52e5ca2d401b8056ba6de6c46beae9d00c97d242e76c4bda"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.26/brain-aarch64-unknown-linux-gnu"
      sha256 "5141484daa408318fa14cbc2f496c11f18d57800d63b5824bb811455669101d0"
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
