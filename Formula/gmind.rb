# Rendered by packaging/sync-package-repos.sh from the tagged gmind release; do not edit.
class Gmind < Formula
  desc "Cross-platform Rust toolkit for EVE Frontier Ghost Protocol"
  homepage "https://github.com/wakamex/ghost-mind"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.2.0/gmind-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "9187fb28a46558d2e7648cf47182448aeb6150d4df2fcccc8b22b8954b1885a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.2.0/gmind-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3133b04b073afa1f25f391480a154f9e26b2cc344ab4ac0a4885ac42f929744a"
    end
  end

  def install
    bin.install "gmind"
  end

  test do
    assert_match "gmind #{version}", shell_output("#{bin}/gmind --version")
  end
end
