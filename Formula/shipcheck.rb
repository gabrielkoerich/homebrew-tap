class Shipcheck < Formula
  desc "Run your CI checks locally and post the result as the PR's required checks"
  homepage "https://shipcheck.run"
  version "0.4.0"
  license "MIT"

  depends_on "act"
  # The client only. A formula cannot depend on a Docker engine, the caveats name one
  depends_on "docker"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.4.0/shipcheck-aarch64-apple-darwin.tar.gz"
      sha256 "c7c01d05d18ed1a340873c7889ccec9553f9d29117069470f6b3ba765b24631a"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.4.0/shipcheck-x86_64-apple-darwin.tar.gz"
      sha256 "ed417b93b28a000177cd42f2878ffd720fb21c2bc947e5866efed0d5392b83c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.4.0/shipcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3375129d5f0160e6499253f18b20a303e4f1a4873f4bce7508a8e23d70fa764c"
    end
    on_intel do
      url "https://github.com/gabrielkoerich/shipcheck/releases/download/v0.4.0/shipcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea0ec28a140dca3907968434d4c216fe4ef1c0fd5468c7848fd5caed1eeee213"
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
