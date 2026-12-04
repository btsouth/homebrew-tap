class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.6.0/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "12b8b3e162c82aab745734d805ab09b266aaa81a29bc23673fdb426b675b0a2a"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.6.0/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "5f8f403532e713ea13817583e744b9cbae231a621d6310d476841538cebdad95"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.6.0/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b65bfa108caa237181d39a12bab138ee18d8f5a28679b456631e7c83cde11486"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.6.0/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b1dcc5a8b0665b67a6d194508ab28f2dec8237c560da1988d22696f975f14d67"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
