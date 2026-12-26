# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.29"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.29/brain-aarch64-apple-darwin"
      sha256 "a8bf2a4e2b5ef76eb15e22f823619bfb8daf5312e011c4ee0a6489e76b4e715d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.29/brain-x86_64-unknown-linux-gnu"
      sha256 "37235013289dad11529188266e1fb104f1faf975f5236a72cb76738d6a418cf8"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.29/brain-aarch64-unknown-linux-gnu"
      sha256 "c34fc164c5152acf43f78760a1a09e03085fea15088730884728aa372299f74b"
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
