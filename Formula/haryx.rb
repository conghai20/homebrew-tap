class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.14/haryx-v0.3.14-aarch64-apple-darwin.tar.gz"
      sha256 "107f79d5eafe4146ec4e4a1474d73e6fb0544dda84123c68e74b558007812ce5"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.14/haryx-v0.3.14-x86_64-apple-darwin.tar.gz"
      sha256 "6dc976fda8de0fb1663052c85fb8bd8731241683166c72300eda03cc15ac0663"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.14/haryx-v0.3.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4bc38de78fc4657a6ed046cbb9ead60f81f5ea2e6034687114779cf0f0cb1ad0"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.14/haryx-v0.3.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "deb375e747de74841f5eadd323656ba25c77806d1d8d54097058dcf826f90996"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
