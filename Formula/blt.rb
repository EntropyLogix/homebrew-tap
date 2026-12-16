class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.2/blt-1.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "4c6f309923586c4bd2a186c902435ace0752767b1d4dc99812fb0304b8109fcc"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.2/blt-1.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "33fe4dc888dc661c059d68434edaf3fdbfafb7ef73ed1d79b0157fb1ebe08cec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.2/blt-1.5.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a87275f66aa62ffde829b4b572e9fcac4f87d2944ec97171fb5408ec4c335cbb"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.5.2/blt-1.5.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "988d42ecf4185452bcfe35a63a362a3f442546d3ff710b9fe51080c7aaaa0bf1"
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
