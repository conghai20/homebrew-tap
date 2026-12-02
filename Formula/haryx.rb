class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.6/haryx-v0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "f28efc93112c8e77619fba54df7ee21160d2ec6153f2d214453419e9b75fc71a"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.6/haryx-v0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "6b084f8bbd08cd7c36faa5d3035ec55ad33b3343e2fcb219493b138a9fb11ded"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.6/haryx-v0.3.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6fdc858ac532b26e39038225b1a303c8c7989f732270778275b3eeac79105920"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.6/haryx-v0.3.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d46516a54a427cb419be4265606cada7e8d293d9c5894b41db5403d53bc5a3b"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
