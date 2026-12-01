class Shipcheck < Formula
  desc "Run your CI checks locally and post the result as the PR's required checks"
  homepage "https://shipcheck.run"
  version "0.3.0"
  license "MIT"

  depends_on "act"
  # The client only. A formula cannot depend on a Docker engine, the caveats name one
  depends_on "docker"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.3.0/shipcheck-aarch64-apple-darwin.tar.gz"
      sha256 "abb776401c6e0c5916af08cf55f6c7bf3339503adf1c8b181933686dab481e60"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.3.0/shipcheck-x86_64-apple-darwin.tar.gz"
      sha256 "2d72b1147f57c09d5be2875b6c5d8e43179f31904a88e94f612e9dc37efb8902"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.3.0/shipcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c1a2d0811129295b8e2c9f9a1547dc9d0c780da5cbc795f73444345c9fe360e"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.3.0/shipcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c3f8a09111e70e7372f041def2bbc828a9cd75864f711d846d38694a6fa5aed"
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
