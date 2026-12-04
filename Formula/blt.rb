class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.2/blt-1.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "90d4cab9da0ecc465ef14dc92f4392302c772e030ac3930eca1653f713af415b"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.2/blt-1.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "472f8acc5eb6e6cf5b840d8b906d1b8bb6c983f4fe591fe24479f86630aaf548"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.2/blt-1.4.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8b48cd69abdd0deb4a7f725eaf420cc612f64e8bb8048e82569322a9f1f5c6f"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.4.2/blt-1.4.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "87c0ad7cc1899fa22f97983f20d977868563c4160f4244a4237529e615937f66"
    end
  end

  def install
    bin.install "blt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
  end
end
