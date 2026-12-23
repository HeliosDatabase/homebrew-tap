class HeliosdbNano < Formula
  desc "Single-binary transactional SQL, vector, BM25, branching & BaaS database"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Nano"
  version "5.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.5.0/heliosdb-nano-v5.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "3176e2c48cbb9693aa93299a7566aee568e050fc97374871c90da0b01e5d130d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.5.0/heliosdb-nano-v5.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59832d5db6518b1ca208e5ea5379518cc4691f79d7557d4ef3d1964d41499c4c"
    end
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.5.0/heliosdb-nano-v5.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59b28bd4e2abb8deeb797d91dd319cd9ecb144e753468f3fa463256855889e1f"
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
