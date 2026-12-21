class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.6.1/haryx-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "b883dfff9cbbbb806afb352068dd61e13ebafc750f1f61e79c11f9ed8b3d7baf"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.6.1/haryx-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "03065f959e73a52d5ab68b904dc72b44ec403f207b39af0e6f1dd41624bc4a59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.6.1/haryx-v0.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d064aadd105add40c06ca88a328d1d625dcdcde688a9b24e63e40ed2bb21712a"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.6.1/haryx-v0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0133cb57827f05d7f7afcd89d66859fba60a0f193eab15430900256b4ad55386"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
