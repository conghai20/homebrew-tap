class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.1/haryx-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "f234db0eee2708c92f9f257fa03d616075a24bd0665392b0509b72b570637f7a"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.1/haryx-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "fc8bb2d391721e58967d691f23164bfbc8905fb1e2794a3a23380a0071d5abc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.1/haryx-v0.7.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "585546f2a1277ff08b1519d2cc67a7eafa6ed5688fc142ec991c509186cdbc54"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.1/haryx-v0.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92a9b51b09d7fbcb64d3c19a66c37486116d2a7ff687607d35b950c28039c874"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
