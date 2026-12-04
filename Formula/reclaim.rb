class Reclaim < Formula
  desc "Free disk space on a developer Mac, with real sizes for copy-on-write clones"
  homepage "https://github.com/gabrielkoerich/reclaim"
  url "https://static.crates.io/crates/reclaim-cli/reclaim-cli-0.1.0.crate"
  sha256 "2c051918f2d11da3ac9f3d055ad196a4a676bd9ae41a94754b33b5b574fa00e0"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "usage: reclaim", shell_output("#{bin}/reclaim --help")
    assert_match "worktrees", shell_output("#{bin}/reclaim --list")
  end
end
