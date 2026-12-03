class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.8/haryx-v0.3.8-aarch64-apple-darwin.tar.gz"
      sha256 "2ac599c1b3aa6033771c9fdc74d6589bd5614ac5ccb0b3a797e46ccffe0a9faf"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.8/haryx-v0.3.8-x86_64-apple-darwin.tar.gz"
      sha256 "7443b0dd01c1d0d022e74ad87fe0a7892dfac934624fe1e04791c8fe96ba0846"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.8/haryx-v0.3.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3cb90f7ee803f71a5f084122137d0b112b01b7441cd5e1b0bfba58a169021262"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.8/haryx-v0.3.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc2daea1c3ab3c8d8145fe7876d584d00e797889beeeaa47205eee47c2ac830a"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
