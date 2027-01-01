class HeliosdbNano < Formula
  desc "Single-binary transactional SQL, vector, BM25, branching & BaaS database"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Nano"
  version "5.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.6.1/heliosdb-nano-v5.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "0813ccb2db1115454163453877c7e22d455c303bebd2f1c8124e9a609d71b14d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.6.1/heliosdb-nano-v5.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88fb64ccb4be1a195b2c058e8836511d17728b96fb39bf8b1a778a482a285f9a"
    end
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.6.1/heliosdb-nano-v5.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e914d643c68fbe128d250d26bb598f8294d668ae2c33b94386d8126a2010967"
    end
  end

  def install
    bin.install "heliosdb-nano"
  end

  def caveats
    <<~EOS
      On Intel macOS or older Linux distributions, build from source:
        cargo install heliosdb-nano --locked
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-nano --version 2>&1")
  end
end
