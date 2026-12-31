class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.2/haryx-v0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "c9a43100528311eca2d8f2696aa8cd034a1c1a85119811dc01e47b6637b47515"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.2/haryx-v0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "b560ab9e857a6eb5b14dbb725e5d93995e3e0cadb1855f9ed87275dc9d38a3d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.2/haryx-v0.7.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4b76f33166637e99a3ad6277a1a3ec177ed8d8f4b7cc64603c1b0aad4f9311f8"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.2/haryx-v0.7.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1b0e3fccff6b4dd9c3749435857663fd51b07eb4b3e364869cae2977e374af19"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
