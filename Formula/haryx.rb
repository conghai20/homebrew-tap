class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.3/haryx-v0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "bcca786601e4429eddb6ec1c07fa9f45593f2697b29cee8e111298c261997071"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.3/haryx-v0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "99cbbe5f8b18b37b5149118a8c23169b2486461cfb88b3e8f39e4926f6afef7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.3/haryx-v0.3.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "28eccf15504ed303061d4162dde98c46009b57c41f4621ad719496defc8e709e"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.3/haryx-v0.3.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e8b2540206bcd0d5b9369181d72d3525e0c01c683a1eb4e2efd4c4114d6309c"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
