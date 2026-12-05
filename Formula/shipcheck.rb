class Shipcheck < Formula
  desc "Run your CI checks locally and post the result as the PR's required checks"
  homepage "https://shipcheck.run"
  version "0.6.0"
  license "MIT"

  depends_on "act"
  # The client only. A formula cannot depend on a Docker engine, the caveats name one
  depends_on "docker"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.6.0/shipcheck-aarch64-apple-darwin.tar.gz"
      sha256 "b29af1a2910efd19ec93469b06c21b0bb3441929cf8419c11fd6ba0045283de4"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.6.0/shipcheck-x86_64-apple-darwin.tar.gz"
      sha256 "273f0ccc136f2a187853f7965da10ec2aa84f92b7fc87f512cbfbfce6a560cc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.6.0/shipcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "56e5471fae291053ca88f9f5d6c9aeb3c37d4a178d4c918f9a888d4e3bfb2e2f"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.6.0/shipcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08023e6f7de35200a7ac3f6ceec3afa639c605e8f852a97fa35fef45010b59bb"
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
