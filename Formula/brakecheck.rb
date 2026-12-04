class Brakecheck < Formula
  desc "Fast polyglot diff mutation tester and whole-repo test-integrity auditor"
  homepage "https://github.com/btsouth/brakecheck"
  version "0.7.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.7.1/brakecheck-aarch64-apple-darwin.tar.gz"
      sha256 "639d29132c4a9e0211db1364b6f722884dcab96a5a03f4f9f4bed123618f8ca1"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.7.1/brakecheck-x86_64-apple-darwin.tar.gz"
      sha256 "03aad7ffae0574c26f971855d05a9c3758d136626a3a581d3fcfe0808599040c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/btsouth/brakecheck/releases/download/v0.7.1/brakecheck-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a4c177cd91b53bd9efb8c5291359172d1d4ee34031579eafeca8160110de0192"
    else
      url "https://github.com/btsouth/brakecheck/releases/download/v0.7.1/brakecheck-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d1c5e7eb508b95f292428321bf1f856a1ae49a10ab01305e27e4feb66c8f2b4c"
    end
  end

  def install
    bin.install "brakecheck"
  end

  test do
    assert_match "brakecheck #{version}", shell_output("#{bin}/brakecheck --version")
  end
end
