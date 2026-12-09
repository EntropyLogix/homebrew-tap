class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.0/blt-1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "3d382b1450721b62716f2410f38b4c8cbd403a10738d031fa994d8461c3b668c"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.0/blt-1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "0410583574f94e71b69029cb35c7a31e4dd0f37d20a306cee2cc60c30e311b12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.0/blt-1.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f7022d81ff1ab89b09aba4ae6f2573dfb850ed20f52c03ea57e72273e69636ed"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.0/blt-1.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "487a4a18a5387d64a838634e5248fdaf73b10305691e543919d3f1f9beda06bb"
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
