class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.9/haryx-v0.3.9-aarch64-apple-darwin.tar.gz"
      sha256 "e2a6b3189f80a3b9a2121c39c62480214b86cf741cdb13b1c0ee58c0cb0d1133"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.9/haryx-v0.3.9-x86_64-apple-darwin.tar.gz"
      sha256 "232b85754f5e02aef7d3dc1a349e6c5f0585ae2cf23f36a40cfced6a3c856a93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.9/haryx-v0.3.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "19d436e9c785da2ff5530599743ce29b914b5e440b9468a8d4d71c52ffc4eb77"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.9/haryx-v0.3.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0223b55a97ca9cc1a026faa61936826229739147e8a96effed31dc352e7d3cc0"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
