class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.4.0/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "727840f1b9b34f54393e0531089f200168ccfbda9f59f40b1521544162f040f5"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.4.0/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "6a61566d8319d3845e561badd21f93c0fdf0c5bacadb9a7a4afb40d7e2818d31"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.4.0/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9bbba128ea965db5eea1f757b091aa49f57355200246118da602e80077d08809"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.4.0/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f7479502f01ab1d5b7b3c46eb7a25f2f57eb3732530ac742bed6c27efbc7b17"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
