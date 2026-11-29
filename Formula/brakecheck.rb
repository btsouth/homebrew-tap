class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.5.0/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "5afd92bbe84eb483f34a5c99f902cde35cfda7896d4b4798089041e7f1a1931c"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.5.0/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "92aedd59d31455887f48e0ac317cefa58d3938b386039aa7b322b46a89576cce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.5.0/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2177b8ea3ed8a52a61de18a38f2af117de28e5612d2010e80bd9d097f9d01a6d"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.5.0/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b2b3608ff71b2ac80aa30febc614302e6ba42a92defc005006b6ef030efc9a0"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
