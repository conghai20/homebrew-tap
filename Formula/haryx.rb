class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.0/haryx-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "643d057af57c3b71cff98878bac5b18c021ff3a5564c5cb236208b5982ace76f"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.0/haryx-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "ec575225bf074fa4f8aa48bf63ea01808753109519c15032134b85c5b1e4280f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.0/haryx-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4846fa609288be56479095a6cb83ace15dc915bdb8fb0ea4ec467c77abae49bc"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.7.0/haryx-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "94296aac04dd3406e8d0369fea73be0a5d8bff13f233cb4c278f4c0644da7201"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
