class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.0/blt-1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "5efd9adb5fc57ec9d809e785388e67b54f04198019baaf49306942091d18f199"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.0/blt-1.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "47a63af51045e43d57b4acd274f4ec797ae68e92b2642656ed3b1d3235cbc82a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.0/blt-1.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3c3e6f071d84586ad09552ed6935836601c0f2eb5f9aaa3f62bbfd405f95705"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.0/blt-1.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "14fd542e66f99d7073728f9a1a1ac23b26872f62a23c6ba062dee2adc5c2b034"
    end
  end

  def install
    bin.install "blt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
  end
end
