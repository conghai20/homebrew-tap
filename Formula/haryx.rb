class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.15/haryx-v0.3.15-aarch64-apple-darwin.tar.gz"
      sha256 "9cfd637eb8f2dc20692d629d4d1d45bdd99014a346b5a9d57e36c1474e892937"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.15/haryx-v0.3.15-x86_64-apple-darwin.tar.gz"
      sha256 "ad167c153532a4a19ada8e18f7987e68040c8fef2e26f35aec7d864b3cd4bf43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.15/haryx-v0.3.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c418cb77a854a2653fd38debb400aa4de0fe028bca0a935d01acc0bab7a65f49"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.15/haryx-v0.3.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c333d91d6109c5a79ca3bc1473c78bd32767257d351d686de0ef3cb418486cf"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
