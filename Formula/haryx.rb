class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.7/haryx-v0.3.7-aarch64-apple-darwin.tar.gz"
      sha256 "900fdebfd7be37bbd9c1d54e0661a2188ccad7f2b7af3228ee5fb22d2bbe9d80"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.7/haryx-v0.3.7-x86_64-apple-darwin.tar.gz"
      sha256 "42c612ed589aaafc34a18920ebaf7f25ef52df8abf40e22aed0eb0be0daa040a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.7/haryx-v0.3.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "48faf73663ebb74f20615d121898fcf6e9d6f502f0196f15b6e2b63e479a9e06"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.7/haryx-v0.3.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b2551336e94913ed4a814e1d62c5fee0b2d413d97c39324f8bf0fa0004ce17e5"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
