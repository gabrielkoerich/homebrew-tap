# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.7"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.7/brain-aarch64-apple-darwin"
      sha256 "507d2d064ed1e63d8036fcaad27343369f68eef598a87821fab4b1bc4d107989"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.7/brain-x86_64-unknown-linux-gnu"
      sha256 "9dac422046edbc7668002e6ba7862d3a8cc5cdc1fad910caf6da21c368e0d5d9"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.7/brain-aarch64-unknown-linux-gnu"
      sha256 "878869823b13f5fe0cbbc717420c52e9eefa06f88c4ebadf492e38fb6c3d37d3"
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
