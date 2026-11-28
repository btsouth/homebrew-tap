class Brakecheck < Formula
  desc "Fast polyglot diff-only mutation tester and test-integrity gate"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.1/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "4efda50a2a83ae055aa0de2056347f575d52a05c006ee2359145618f335ddced"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.1/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "1e6bad5a0e8e51275fbdf5000d36b3943d970d4fcc16fb5176b061b9f0842e38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.1/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0e5f291bf8683dbec62a888fdb03f73fcc56eee28707c9832d8e514592b41f0c"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.1/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e091618dca83be868611c73ccc3b581a9ecadd9d6a289e6e47cdff2908c9ec0"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck 0.2.1", shell_output("#{bin}/brakecheck --version")
  end
end
