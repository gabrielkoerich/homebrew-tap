class Shipcheck < Formula
  desc "Run your CI checks locally and post the result as the PR's required checks"
  homepage "https://shipcheck.run"
  version "0.2.27"
  license "MIT"

  depends_on "act"
  # The client only. A formula cannot depend on a Docker engine, the caveats name one
  depends_on "docker"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.2.27/shipcheck-aarch64-apple-darwin.tar.gz"
      sha256 "aac0a0fc0a2be77c1b0f2fb9816ab580a6cf0e61398baa4bfff227ba5efa7ce4"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.2.27/shipcheck-x86_64-apple-darwin.tar.gz"
      sha256 "e4b2c63109aa0f09162d73141c7667f2f17a169c7ca4baf87902db18f6534d81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.2.27/shipcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a4e0b70d13737b1cc27999421f9e1f724b26802c1811c1a951fab22a036343b"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.2.27/shipcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0986cf58cbd488c49f16600a0475849e5c79552fed1ef26b1f121699849d1eb"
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
