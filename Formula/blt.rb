class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.1/blt-1.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "47f21497246bafb31057042b8e216811d5b58c2ea828e3dd64d1626b7bcf2713"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.1/blt-1.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "e5a50454bbb39e8fff83ec118a8e0c240b22202807f9be0ba82ba91aae41748b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.1/blt-1.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4b53da31e9110dcec66ebe48ae6192c1462d0f54b31cb8a0b926675054841d10"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.1/blt-1.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4bcf767f5fed6c17d3fd0d37d62c48666c0e30802ab45695ec649a8b827f3f4c"
    end
  end

  def install
    bin.install "blt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
  end
end
