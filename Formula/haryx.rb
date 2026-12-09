class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.13/haryx-v0.3.13-aarch64-apple-darwin.tar.gz"
      sha256 "a9c2edf559cc9094377be8e590fe3070ecf7f3a6c35c7cea35cf7ff4354411a5"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.13/haryx-v0.3.13-x86_64-apple-darwin.tar.gz"
      sha256 "c9e0d04ad2e69780f48f2f5194fe50d427fceedd778b9d92e9ce5e11e4ed8b30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.13/haryx-v0.3.13-aarch64-unknown-linux-musl.tar.gz"
      sha256 "47edabe67bdcb4f5519b3fe773db1eadc76f468efb79b8368c58221b608bc3d5"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.13/haryx-v0.3.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b60b0944a0383f594178a29a4cceacb11b75f63d012111d192c6a0f12525dff"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
