class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.3/blt-1.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "a3779f32051d00d3f0ae8f7b091b2f731528cca8ec0d4ba15f37446c19312644"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.3/blt-1.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "bb4570a519035dd4e1db488e8f64fdd266e79044b48af4b30cee24954d3b152b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.3/blt-1.4.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e41e60f2ae6e21713b7f23977ff6999820f9dfc37fc79bffb36a3240ae3e2686"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.3/blt-1.4.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "13d223c67fb58e5b396428aea8c58eac1bc9490cc5d837fcf0bcc4b4f27dceba"
    end
  end

  def install
    bin.install "blt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
  end
end
