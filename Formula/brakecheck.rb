class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.4.1/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "d0905a0b4cc5802bf2024390c72e1d9acdc906ffcb3d8fce3ab382532f0ae9db"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.4.1/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "57b9c5f503410bd155b7124f18b8c31ec39cd3aad0d2ae9a90c2ad3716b69dca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.4.1/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "382a0d2671bbe02e585ea8fa2285bb432939ac0586dffba903b9d2c0b7c0104a"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.4.1/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "224328873f6408d5397346a52ebc58417543a0154fb988aa7cc855cd6fec9935"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
