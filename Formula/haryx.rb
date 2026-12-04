class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.11/haryx-v0.3.11-aarch64-apple-darwin.tar.gz"
      sha256 "7de7198d984b5b834456a7142a415fdc6f3c0c1f81f02027cfe8bc3f9cadd405"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.11/haryx-v0.3.11-x86_64-apple-darwin.tar.gz"
      sha256 "aa33f560218dd0d3c4913757c033f9185b7ed670ddc6875f624f4cc30ea8c2b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.11/haryx-v0.3.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6b4c76bd89175227cc04ade12dabbbc76367fa8d983912172366e96a9c0592d9"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.11/haryx-v0.3.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2bdf857cc96f5f6b3859ca6646e0732f007f7b30d0a76919e07cdf7af66b7528"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
