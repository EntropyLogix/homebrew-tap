class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.1.0/blt-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "20b0fc0e38516e4b89dc4329b9bde04ec4dcb69d333f27f8e9cbb93d88f4207e"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.1.0/blt-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "070527633f09128e36a92e722500122086bb4ad477af12cdbb522398348b6621"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.1.0/blt-1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c7944c3aefbcff89e2f0c1063903fc13fd7d99a4884aca3b17ae4f5a6fbd685"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.1.0/blt-1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "889d83ecaba8fb84b4f1ad2e1f56f5b6d4aeea80cd010cff817a1ccd4c597220"
    end
  end

  def install
    bin.install "blt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
  end
end
