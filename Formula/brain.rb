# The release job fills the version, URL and SHA placeholders and pushes the result to gabrielkoerich/homebrew-tap
class Brain < Formula
  desc "Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP"
  homepage "https://brain.gabrielkoerich.com"
  version "0.1.3"
  license "MIT"

  # Releases build Apple silicon only
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.3/brain-aarch64-apple-darwin"
      sha256 "e48868b8e10b3389bceae1b016c698dd5271bcf52dc514bc0d39bb45f202044e"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/gabrielkoerich/brain/releases/download/v0.1.3/brain-x86_64-unknown-linux-gnu"
    sha256 "faccdebd3cd6f2dd035535006ae001c942f2e034bacf7a05ff62d4fe7d328b2b"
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
