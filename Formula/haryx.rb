class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.2/haryx-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "7cab7bcd0f16e2f1c85760002ed68f478f33cd946efdcfd09db093d24f3a2260"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.2/haryx-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "5c886ad02292c14d29529e8d69cfe57e72cc5f5549acbc91129a270d3cb66bc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.2/haryx-v0.5.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "29e1382662dd4c26be10c7bf75fe4b6145bac465dd65ea288c43f34f948f9d9e"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.2/haryx-v0.5.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b7800a523998fa28011bc29f4f6238a7c94768b851409ecc8391fee7bc93efe2"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
