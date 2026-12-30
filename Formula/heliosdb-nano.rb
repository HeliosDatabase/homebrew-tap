class HeliosdbNano < Formula
  desc "Single-binary transactional SQL, vector, BM25, branching & BaaS database"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Nano"
  version "5.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.6.0/heliosdb-nano-v5.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "e161f84496454616f4c012c3c79f89e8cc83c62020b070320af36673f926894b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.6.0/heliosdb-nano-v5.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "af6461648c7f4b2770f24c3484cfbae2a08a736ea55b0ffa8c8aa7f12c0c0625"
    end
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.6.0/heliosdb-nano-v5.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f7192b85eaf93591ca898ae4d4ae17fb295c5991db323739905b9c3380fc191"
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
