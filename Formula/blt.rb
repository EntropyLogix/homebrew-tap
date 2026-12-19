class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.3/blt-1.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "a124cf44c0a078e898e41b770d55dd22af891ef6a95fec6316400dc2a9dccf9d"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.3/blt-1.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "dc2cb6f50b3917d958ecb2510af8cc7113b3671afc724977b4637dac1ec92cd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.3/blt-1.5.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "988276a5a570b0a501e3ab81f192dad77f7fa40c7057d00c28c28d7f6b97c829"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.3/blt-1.5.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bc7bbe6fc427d51f99ee9871f20574fa3d644d2f4cdbb847369c20b342bcf9fc"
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
