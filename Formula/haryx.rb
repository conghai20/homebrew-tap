class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.1/haryx-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "39e36ca616e1f46a50ff07d6e886dd1fda79be5a1b3e7850f2f6f1ded7f10aff"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.1/haryx-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "5595c81a55b5d6e3f4c45f65bc094240f654205631013d50b9ad8f194ca90ede"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.1/haryx-v0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d0d135078bf4a2fb537189fcb09543e0460cb21b5698f0ee9a4f5b059fc7cde3"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.1/haryx-v0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9d4dba044806df77c60c115191d41571a1d3f78a1cbac17148ae703ff6bf9e17"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
