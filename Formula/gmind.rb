# Rendered by packaging/sync-package-repos.sh from the tagged gmind release; do not edit.
class Gmind < Formula
  desc "Cross-platform Rust toolkit for EVE Frontier Ghost Protocol"
  homepage "https://github.com/wakamex/ghost-mind"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.4.0/gmind-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "571f628e1176917ef5f4a8db708234ce64d767e5b453c49ce86fac91c4c3815e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wakamex/ghost-mind/releases/download/v0.4.0/gmind-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "973c2376705e635fff8d86f28440b34e7e1c0282f96dcd435b9b076cfea041e7"
    end
  end

  def install
    bin.install "gmind"
  end

  test do
    assert_match "gmind #{version}", shell_output("#{bin}/gmind --version")
  end
end
