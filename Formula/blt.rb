class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.3.1/blt-1.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "7cdd2af4a68c2a83a028d3887d8ef7eabd57d4f3a62628e0e2f10f89414e61d7"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.3.1/blt-1.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "bcfa66ee4d09b9a7e1a796af7c71bcc084b6e1b4b167ebae854f62a6a3bf6733"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.3.1/blt-1.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c5e3abe1d4ddf009aa0621747dda49b89244f7bcbd6dc7dd8d40fb4af211c728"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.3.1/blt-1.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "827135a701588dd9739d47b427941e6133386ab2e847f95d343696fc531d7cb7"
    end
  end

  def install
    bin.install "blt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
  end
end
