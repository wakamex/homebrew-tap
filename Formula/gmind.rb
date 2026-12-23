# Rendered by packaging/sync-package-repos.sh from the tagged gmind release; do not edit.
class Gmind < Formula
  desc "Cross-platform Rust toolkit for EVE Frontier Ghost Protocol"
  homepage "https://github.com/wakamex/ghost-mind"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.3.1/gmind-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "c73e61848a2d67bf4b813bceee546a274362abe9cdfaaf4f1f810d5f08251b7b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.3.1/gmind-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "45f2343cffcadc0d1495d8fa867e23e6abefffbfd1b292925dd4ea5ea4328649"
    end
  end

  def install
    bin.install "gmind"
  end

  test do
    assert_match "gmind #{version}", shell_output("#{bin}/gmind --version")
  end
end
