class Brakecheck < Formula
  desc "Fast polyglot diff-only mutation tester and test-integrity gate"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.2/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "bc1db5c8c7d1b62e73f790d5dc409a30a1f514357f1075e43b90751b52294749"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.2/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "0e2551ab6b93fc536679ed60a1cb8a7b2f64afeeeb4863797963608e8339a074"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.2/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e178c101da2f9926ce7af536d0b96d94f476bcb69bd7cfce9350b011177e4be9"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.2.2/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4bd8a4622043ba4dafe3b084d80061c70e94edcf3faeeb0445d6fd97a10abc75"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck 0.2.2", shell_output("#{bin}/brakecheck --version")
  end
end
