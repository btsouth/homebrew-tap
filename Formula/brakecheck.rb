class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.8.0/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "e66b505fca8eb7151675471c5850ea226e0b4b72020e8dae22a84828ec185d9a"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.8.0/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "009fa267a9e0e44a2a68672a749ec63005a5d725d68460c4fc7c929ef1f73782"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.8.0/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "129e0cf078343344901d30c037eda93a1a859e4f37a9b13d1b5f2ce9aeb19c7d"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.8.0/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b2702255825b4d713d67f29f241a4ba73db025d99c953338bb0f89514437251b"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
