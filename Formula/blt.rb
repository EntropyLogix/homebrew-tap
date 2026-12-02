class Blt < Formula
  desc "File-based issue tracker and project memory for people and coding agents"
  homepage "https://github.com/EntropyLogix/Billet"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.3.0/blt-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "d2a143a34a646bf8d7a8e41f652cfbc9b2a90520c2ccec8477d836eb95ecdbe8"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.3.0/blt-1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "5dbf21669e6f8e91e6a76bd81385591b3a38e7b595a8bfef2a4711fadcfc1044"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.3.0/blt-1.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9aaecd5a643ba6187ab910c8205807fac54165b7b3acf8435283129a5dbae0f2"
    end
    on_intel do
      url "https://github.com/EntropyLogix/Billet/releases/download/v1.3.0/blt-1.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d9e1b401e01d9cee9130c3293fdb98263b340922b5bdd8113221e4ff566830d7"
    end
  end

  def install
    bin.install "blt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blt --version")
  end
end
