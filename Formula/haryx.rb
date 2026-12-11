class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.17/haryx-v0.3.17-aarch64-apple-darwin.tar.gz"
      sha256 "75818674d0106f3cb063a430ed2e2257ab4698a90eb132df95af9ead5c55f40e"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.17/haryx-v0.3.17-x86_64-apple-darwin.tar.gz"
      sha256 "a77ffe69d89c2dac30b7fc40ecd5ee8155de6a557d4fc36d71e900b25faaeb83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.17/haryx-v0.3.17-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a0885351d3677259c573429dfa8755e6ac77fd04af0d2c1beff05c8b41b908e9"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.17/haryx-v0.3.17-x86_64-unknown-linux-musl.tar.gz"
      sha256 "87e476a1cdebd1ff4f809a6ba5abd02b8f7fef81481443442dbd7a05b95a9609"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
