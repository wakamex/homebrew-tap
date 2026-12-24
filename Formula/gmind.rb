# Rendered by packaging/sync-package-repos.sh from the tagged gmind release; do not edit.
class Gmind < Formula
  desc "Cross-platform Rust toolkit for EVE Frontier Ghost Protocol"
  homepage "https://github.com/wakamex/ghost-mind"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.5.0/gmind-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "bd0c2924e86901f2815a17e1471d472ee600dc380976a9a1ed3281103de6fe45"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.5.0/gmind-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "931e3c25e479493569a0461d84161766e88fc8cfdb71dc703ae79466fe460d65"
    end
  end

  def install
    bin.install "gmind"
  end

  test do
    assert_match "gmind #{version}", shell_output("#{bin}/gmind --version")
  end
end
