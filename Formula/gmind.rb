# Rendered by packaging/sync-package-repos.sh from the tagged gmind release; do not edit.
class Gmind < Formula
  desc "Cross-platform Rust toolkit for EVE Frontier Ghost Protocol"
  homepage "https://github.com/wakamex/ghost-mind"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.2.1/gmind-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "f54409e0602b1c66c5cf9b2a44854eeae8d811173c5757903f9f137079c104be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.2.1/gmind-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "053b6db9663df79c06f3aeb8cac3b51c98082bbb82bf90faac68ea5de3c3ce83"
    end
  end

  def install
    bin.install "gmind"
  end

  test do
    assert_match "gmind #{version}", shell_output("#{bin}/gmind --version")
  end
end
