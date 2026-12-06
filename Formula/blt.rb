class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.4/blt-1.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "c93c128345d98eb76c235f29960b2b749ee0eb9106cce4731d0654473b4fe248"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.4/blt-1.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "45fa9f55e74647c3b2a0d217d7283448c446a8d4c9ed201b13f4b770d3bf6af0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.4/blt-1.4.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "07e47b4f11e85eac8b7442238381a1188d429fa8064f737227256ea705fd8448"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.4/blt-1.4.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "87ecb5fb53728a89a9bf7195fc5d8cc38b7ba61dcb2f54e14a11f8825849bde8"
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
