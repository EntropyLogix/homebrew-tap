class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.0.3/blt-1.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "4d64d7266841fae46604b88f063c07c41a787d499fbbc93f323070596a48720c"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.0.3/blt-1.0.3-x86_64-apple-darwin.tar.gz"
      sha256 "78edb04e791d7237267e9ff33be58a68836f1a9d3249f1327efd9aa6935aebb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.0.3/blt-1.0.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3ce62c63ff36fbbe4fee02cce4a0bc736d3dbd145cf055a98750538b8efb436"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.0.3/blt-1.0.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a8dfe0f0506996d077a4c85679cc5e8bd53a42567f40768f6028580424f7736"
    end
  end

  def install
    bin.install "blt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
  end
end
