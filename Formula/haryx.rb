class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.10/haryx-v0.3.10-aarch64-apple-darwin.tar.gz"
      sha256 "cf45d873492fdf3ee8f5a71b9b5af6578b4e79a1fd764a06599d6086abbb4259"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.10/haryx-v0.3.10-x86_64-apple-darwin.tar.gz"
      sha256 "e40488ae06379023a4a4e7bdb56c3c7ddc51daf4014aef1c5e6798627f799c7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.10/haryx-v0.3.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f7825869f8d0fc31dc814d346cc705e506f2457aef00f7eac60c88923450ba6a"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.10/haryx-v0.3.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f20c16d53f7b8f9ea606118330aeb4fde1a2dc28296d4cee91733778d0856635"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
