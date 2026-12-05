class Shipcheck < Formula
  desc "Run your CI checks locally and post the result as the PR's required checks"
  homepage "https://shipcheck.run"
  version "0.8.0"
  license "MIT"

  depends_on "act"
  # The client only. A formula cannot depend on a Docker engine, the caveats name one
  depends_on "docker"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.8.0/shipcheck-aarch64-apple-darwin.tar.gz"
      sha256 "945bf958330ca494095a0ec26a09447aee7beaa09e2fd1cad44ee5e2b8420b81"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.8.0/shipcheck-x86_64-apple-darwin.tar.gz"
      sha256 "3cac55974025072954a5f08ec2195c8505917657e4db9e3976b997186fc057af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.8.0/shipcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f71412b92047ddca5ac9683c68d54057ae058e51a59dad738603f5bcc859b7a6"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.8.0/shipcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d65c702ba4499a177bffb41181d4e6425b3b8fa7f61befa7245701b837cfd886"
    end
  end

  head do
    url "https://github.com/gabrielkoerich/shipcheck.git", branch: "main"
    depends_on "rust" => :build
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
      # The hardened runtime stops another program loading code into shipcheck to read its keychain items
      system "codesign", "--force", "--sign", "-", "--options", "runtime", bin/"shipcheck" if OS.mac?
    else
      bin.install "shipcheck"
    end
  end

  def caveats
    <<~EOS
      Host mode runs your checks natively in an OS sandbox. act mode runs
      each job in a Docker container, so it needs a running Docker engine:
      Docker Desktop, OrbStack or colima (brew install colima).

      In a repository: shipcheck init, then see https://shipcheck.run/docs/quickstart/
    EOS
  end

  test do
    assert_match "Usage: shipcheck", shell_output("#{bin}/shipcheck --help")
  end
end
