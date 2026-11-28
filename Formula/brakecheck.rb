class Brakecheck < Formula
  desc "Fast polyglot diff-only mutation tester and test-integrity gate"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.0/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "ea282b7b38bfa34e0e00f74f544450050c83a6083504c08578fda648c90af1ea"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.0/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "13c96ae1d4bf0e633830faafbe46960b6961cee9dde67e90e45a8427df804052"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.0/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "594c2cbbf00b391c33d61789cdb565cc34263b5ad9fc4803b6ecdb95c7727dc6"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.0/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "787fbb164131152cef8c444bc00a10b90956872623ce569b972490984c66cb5d"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck 0.2.0", shell_output("#{bin}/brakecheck --version")
  end
end
