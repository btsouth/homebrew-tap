class Brakecheck < Formula
  desc "Fast polyglot diff-only mutation tester and hollow-test gate"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.3.0/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "caa3d368ee0c06d393de8014ae05f4b8dafad2ba88e1b624d079c68f0de4da79"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.3.0/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "a6f407b4f695d6e884441b94e0d91558fabb1134135572bb8ad08954b2bd31e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.3.0/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c59ae0adeceeb396c0b209ba864354cf909ade4bbc5e05575c275bf79f2c2f0b"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.3.0/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f24473837e5a3a8007fcdf3be3a66a43a345e38a67a25a922562dda3f043d7e"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brakecheck --version")
  end
end
