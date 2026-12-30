# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.30"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.30/brain-aarch64-apple-darwin"
      sha256 "c8b5a172843c2952f77d6c6f053a53d221245f18f902fb5fca6b550938ff4c11"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.30/brain-x86_64-unknown-linux-gnu"
      sha256 "6e39927ea5d919db64e153f8881e9193b73957ef6c9cc8229cbe49c80c5b07db"
    end
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.30/brain-aarch64-unknown-linux-gnu"
      sha256 "e3c23105031155e57eafdee815bc8e0245ee37f4166c931341b367fc33340587"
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
