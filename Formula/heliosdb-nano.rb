class HeliosdbNano < Formula
  desc "Single-binary transactional SQL, vector, BM25, branching & BaaS database"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Nano"
  version "5.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.4.0/heliosdb-nano-v5.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "88315d2b47f6f35108fdbe99bf1e4f98144bdd823ece50b1ac92bfdc103e38ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.4.0/heliosdb-nano-v5.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e0d86568ba5ce235bcf540300cd0e4d1bb30ae58cf67af4a4a363549e559c3e"
    end
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.4.0/heliosdb-nano-v5.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30822f01ac5cbf2ae9beafaa151adeff4a4bf66d4a3148c8d98ba7353b0f1618"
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
