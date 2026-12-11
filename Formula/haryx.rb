class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.16/haryx-v0.3.16-aarch64-apple-darwin.tar.gz"
      sha256 "57a9d23b0e284f92b634d142892a3a416337fb8fbd91893fb48031b9a6dfeaaa"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.16/haryx-v0.3.16-x86_64-apple-darwin.tar.gz"
      sha256 "665b8ffcc65606277ce2d93bc5ab484e8d1df8feb13fcbb5a31b2719f1a1f3d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.16/haryx-v0.3.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd7609db69e4b1725bd519fa0962c572e99aec725ec1fe9af87428d6b6e381eb"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.16/haryx-v0.3.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ebedad15c2e1e416e1d012f645346f0d6d710dde057bd4af4345f6cea9989119"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
