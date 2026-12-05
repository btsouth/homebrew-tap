class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.1/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "0be34e013b8097e73e6a2840dc61e7b6cd8c198ed7de7fcfabc59bff8c46801e"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.1/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "a84664c771d8cf58f59bd445799b8bf5c3e8b6f1774a7949bce14fc05221de68"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.1/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "15771072e79fada06dd6f42f1098284725bd6bee746cbb14089653fffda0b00b"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.9.1/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9a8701f8a241e2771dda839cbad66621f47a37c303af6896e5edabe763849fad"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
