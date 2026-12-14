class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.1/blt-1.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "2bd988d6234bc47c70bd3d1edbd71b473f702c73f06a045fb90fa8b17d2f684c"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.1/blt-1.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "89cd3b5314a6a5e0a1d4f57ac5e9a35b2ce0265ac7570d5e5bbb1c560cd5eb19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.1/blt-1.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d827d1a30e32ff4b5e37825a87a5ba8d188dfd816fa214facf5ba4f40ca9ef4c"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.1/blt-1.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b59e8a72a40299aeb4e564552853ac933711628e40d33373b1ab2e56c52ca9c0"
    end
  end

  def install
    bin.install "blt"
    pkgshare.install "loop"
  end

  def caveats
    <<~EOS
      To install the blt-loop skill for your agents, run this; run it again after brew upgrade blt.
      Next: #{HOMEBREW_PREFIX}/share/blt/loop/install.sh
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
    assert_predicate pkgshare/"loop/install.sh", :executable?
  end
end
