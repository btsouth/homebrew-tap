class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.9.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.2/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "dcf97631d2612a90960edada1cae2e89362de6e8f264bcad6dbdeee35c0b68e8"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.2/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "769b8f1471645af43e24e502e250f7f44c095067338a3e2fda4e285929364496"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.2/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5369d9b71591e3209fe15eb4603d38374df3adcb816cec12baee812e6a2a76a4"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.2/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e938334c5981ee804ded631972eca68e117b52451ac022da8ead9fd8ed1aa0bd"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
