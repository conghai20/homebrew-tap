class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.6.0/haryx-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "27e17b2cbe986eb3c1022b34613f3cf51697087b385e73bb964b9e0c0d017a40"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.6.0/haryx-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "544f788888ae801d32374594c42146e95c6fe69d470ee7f3c4363ca6743b9871"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.6.0/haryx-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c64d3170040fef75a825966dd82ca887ca564aa04c3ba80a382e7c67da5e915"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.6.0/haryx-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "98be972f168e56fda55110cd3652b903c9092223ce8ba4f1c923fe6e400f367f"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
