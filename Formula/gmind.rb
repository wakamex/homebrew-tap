# Rendered by packaging/sync-package-repos.sh from the tagged gmind release; do not edit.
class Gmind < Formula
  desc "Cross-platform Rust toolkit for EVE Frontier Ghost Protocol"
  homepage "https://github.com/wakamex/gmind"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wakamex/gmind/releases/download/v0.1.1/gmind-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "778496ede69aeaaf94804a540c1729f1e7ddcfc1dbbcb4381be1fdf0823f3637"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wakamex/gmind/releases/download/v0.1.1/gmind-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d512613ffd4d213a26c96cb18fb035e4778722bfb1e2b6c76ff9d5a8fea01e2d"
    end
  end

  def install
    bin.install "gmind"
  end

  test do
    assert_match "gmind #{version}", shell_output("#{bin}/gmind --version")
  end
end
