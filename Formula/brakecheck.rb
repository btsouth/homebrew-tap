class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.0/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "07ff8df530ea2514c9d4194580d740676d5a9d42861a82df974b524f78d363a4"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.0/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "a1babc3a471446fd9eb34a3271eed92ceddeeaf95fd0c585c8adc61f64953d80"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.0/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3bc5f2facc11b6b04d9659437981b9b2e0ec57073cb9e93a416d4ba80bd8336c"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.0/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "952a001d9b1fd6e3bf8b7e868e12f44697661b0e50883a04fe9a0926da13233d"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
