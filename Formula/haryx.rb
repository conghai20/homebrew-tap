class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.2/haryx-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "b156a1d5b8f5022d7408e1a38ea9acf500f75908ec4eec362e8037f4f6e0c310"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.2/haryx-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "71da3e5b905900fd16f192e79fe11ab441d7f05c9bedc82bf0f3fb1639467f60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.2/haryx-v0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "077176fa728f1c560954c77f4eeb9fa1d4808a4eb470bfc5abe1ad39a5ad7461"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.2/haryx-v0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ca1c29984a273789d7763075e467bfff6debfe652b8dd08800e050f605aaa65c"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
