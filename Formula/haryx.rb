class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.4.0/haryx-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "ac09fdf398cda310b0ac1cba694a99625611a357418c1445742a4d996c1a9752"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.4.0/haryx-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "8354c5c34ed45e9b45b4387fe0022ad3a2d9207faa3efc45e82f241f9037a4a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.4.0/haryx-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ef0645f507a8d0969959d13d666879eebf6208a2ee4e83600a0b15406e62ccd6"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.4.0/haryx-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fe5e79caa81c94510fbc8c603c3d308dc25e65ba3ee2393feabaddae2ba51f1e"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
