class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.4/haryx-v0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "12d40ae750d88e6a133bc41d6c3f5c60ad092be12988e9a554fd10e4158ef19e"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.4/haryx-v0.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "11f3d7d8e1fff7599bd91273d34a6bc82806777d3184046f04adccde44e015d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.4/haryx-v0.3.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e6f64efad4bb006415a0e6c058919d2160c3bca01157f7def2d4fb151591ede9"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.3.4/haryx-v0.3.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "64ac440bc50b6c90c077d5dc2651aeb5bff1bcde231514468dced03feef8e3f8"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
