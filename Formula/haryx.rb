class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.5/haryx-v0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "c7f4ac5537a28601c2459ef71dd603c8703e1ecb31272e916d14529a44a5aa31"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.5/haryx-v0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "fa73017037d08a422861aec35bb155e364f7e440e0c5b353041b685c7ef7b0a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.5/haryx-v0.3.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ffb33efa8a09d8130dd95231e414bbc137c169a6ed7dda001352525ecf768945"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.5/haryx-v0.3.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7ad191dabc235a500512f85f73290df211ed08135521031af6908f8b14f1f8f9"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
