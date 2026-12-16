class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.3/haryx-v0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "6c47da08471726c3f5a8a7da8256290b3db7865b686e101ff0f21706ef34ee64"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.3/haryx-v0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "39f72800a2d65ebc8e0dfa1e6ce51730d7f8a3445ff80cc594a6a5fa622f2d08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.3/haryx-v0.5.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5a7cd48d5bbb239890cde4de252cc41e310c986d483479d355e990ba6c993d94"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.3/haryx-v0.5.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0dd87ba7201b2e2871470280180b26a155ef5bf65c36f5b8ff2dfdf0fe6ede47"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
