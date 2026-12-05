class Shipcheck < Formula
  desc "Run your CI checks locally and post the result as the PR's required checks"
  homepage "https://shipcheck.run"
  version "0.5.0"
  license "MIT"

  depends_on "act"
  # The client only. A formula cannot depend on a Docker engine, the caveats name one
  depends_on "docker"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.5.0/shipcheck-aarch64-apple-darwin.tar.gz"
      sha256 "0ef63739a475b20d9e6eaea342aaeb6d5d4ad09b1948bd7b5e6520e14d168892"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.5.0/shipcheck-x86_64-apple-darwin.tar.gz"
      sha256 "75fd74aeaa3df5623772786b9581f4d3615a083cfa8d19cf590df6b49e7993c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.5.0/shipcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc09e82cbcaa83ade25fcaaf9cebec83e6528819a30da9175bd4a0e69427d55a"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.5.0/shipcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f36ca330d7480a89a4bf0cfa231522d1e9413e9f7155c54a4cf54565ee9a1ce1"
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
