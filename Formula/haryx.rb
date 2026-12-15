class Haryx < Formula
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.0/haryx-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "09378dcbb495c4d20aba5b3a8110dbb4f1e870809e0b4770d368f033e45eb551"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.0/haryx-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "fc91d69b7284310ec856f146b51b16e374f1a52206a2fb7c28dcf7b0ae2b91c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.0/haryx-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "797ae01fab32e10a70bae5fc7b4b1a9895892d82dbe55acbda631932f26aaf96"
    end
    on_intel do
      url "https://github.com/conghai20/haryx/releases/download/v0.5.0/haryx-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b04acc512283e1a54e806912320296f757193df8e08cd77b2bee4808d56677d3"
    end
  end

  def install
    bin.install "haryx"
  end

  test do
    assert_match "haryx #{version}", shell_output("#{bin}/haryx --version")
  end
end
