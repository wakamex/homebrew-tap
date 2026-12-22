# Rendered by packaging/sync-package-repos.sh from the tagged gmind release; do not edit.
class Gmind < Formula
  desc "Cross-platform Rust toolkit for EVE Frontier Ghost Protocol"
  homepage "https://github.com/wakamex/ghost-mind"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.3.0/gmind-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "2804fc14ba31735084492d697303aff925732fc19ccaa427763d17fbe3497c4f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.3.0/gmind-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec18a83a178ea58b5f46a88c1b0aa67b7f8ee490041b0cf0ef7eb25bb8724693"
    end
  end

  def install
    bin.install "gmind"
  end

  test do
    assert_match "gmind #{version}", shell_output("#{bin}/gmind --version")
  end
end
