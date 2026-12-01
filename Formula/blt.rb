class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.2.0/blt-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "bea0dbf7fc5bcad3b9043b5009d31321f3698d63c4dd5fc96ad76daa6171dd8f"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.2.0/blt-1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "0cabd3f9acb0f238462337ac928af57b785073d40efeaf67770152615c18964c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.2.0/blt-1.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a3c180394e53d619da3fc7f8a5406913177153ed487b7a3dd3c5124fb8f5d37"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.2.0/blt-1.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "84d92988cd0bb0d7cd3609793b4b8661a31429fe7cba0857316700510b28271b"
    end
  end

  def install
    bin.install "blt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
  end
end
