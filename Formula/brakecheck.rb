class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.7.0/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "668909f0c8d8ae57324829f271bef485675a276f009805413c2eaa3e44481c6f"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.7.0/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "5d39d472123a17a947b21a29d808889386e523529b5dde85ffdcc065b748bdde"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.7.0/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a47d72f2f7969ed2d9d2c78c43b9f251b9a5aaf0602e208141b711febdad9d0e"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.7.0/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d3daff590de522e5bbb6dcf92084b98aeef2034bb118d8208f5ed99adf49d544"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
