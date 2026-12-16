# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.21"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.21/brain-aarch64-apple-darwin"
      sha256 "5ede1b87361ab78616f63a8f4c6c3066b92c0e6749a41b03040d4c86322ec9a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.21/brain-x86_64-unknown-linux-gnu"
      sha256 "ac4187d72882cdf342303768ff30c4550e4c362203f9582c5ba07abfee348266"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.21/brain-aarch64-unknown-linux-gnu"
      sha256 "b8fc82bd42462303badd37dadd3cfd5e9afeac3efbddf95c5e746708361825c3"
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
