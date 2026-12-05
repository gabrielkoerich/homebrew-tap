class Shipcheck < Formula
  desc "Run your CI checks locally and post the result as the PR's required checks"
  homepage "https://shipcheck.run"
  version "0.3.1"
  license "MIT"

  depends_on "act"
  # The client only. A formula cannot depend on a Docker engine, the caveats name one
  depends_on "docker"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.3.1/shipcheck-aarch64-apple-darwin.tar.gz"
      sha256 "40a794276f449f37ff25c452fa7c7c42774f09ffa12c066839a29eccb56b5623"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.3.1/shipcheck-x86_64-apple-darwin.tar.gz"
      sha256 "3f92fb621d5ce1fedc0c606df1902064957acf13f4ca8b702dd211b5e13cd1b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.3.1/shipcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8408bdc0f7e8e49f8a214b76a1f0c5619a997c4cf2db4f5805b1c724c0a6a903"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.3.1/shipcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f42e5b4e65b2028d18679bf62a46c0a3ae827924c18fe38a37db9ae38798688"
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
