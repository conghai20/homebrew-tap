class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.12/haryx-v0.3.12-aarch64-apple-darwin.tar.gz"
      sha256 "596db77f4e9af67e8ce0eed678fdbca8970d07e0c57ff51c52ffc42366f26960"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.12/haryx-v0.3.12-x86_64-apple-darwin.tar.gz"
      sha256 "c9c8dd8edb1eae9e853645109c653e693b311ecf35be851102bc2472ecae507a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.12/haryx-v0.3.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c37986637c701ebc70000ac36cc90a4ef5008cb637d339387a1a6a5d8782b3d1"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.12/haryx-v0.3.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ceebcfd794457452266d782ca05f606e6af8db09044e4a5f27f510da6771b843"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
