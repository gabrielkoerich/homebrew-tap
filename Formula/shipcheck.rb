class Shipcheck < Formula
  desc "Run your CI checks locally and post the result as the PR's required checks"
  homepage "https://shipcheck.run"
  version "0.7.0"
  license "MIT"

  depends_on "act"
  # The client only. A formula cannot depend on a Docker engine, the caveats name one
  depends_on "docker"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.7.0/shipcheck-aarch64-apple-darwin.tar.gz"
      sha256 "31d3d1f3c0cd8bea8c450123b191f57b5435c4b0a32bf12f57b4abab014bb552"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.7.0/shipcheck-x86_64-apple-darwin.tar.gz"
      sha256 "10cac6481d33cf539c912de6f5b9839df3f9e6743849d692777d2b63114538ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.7.0/shipcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a86b852e85f7383067dcd82ad274c68196db05fd9a0764c26bd340e8e870e326"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.7.0/shipcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73366c5777e3f85405ce4d95ab2a3b0bafd7190edff6a006a76d23a1a2d1651e"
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
