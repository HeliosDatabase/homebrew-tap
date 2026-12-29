class HeliosdbNano < Formula
  desc "Single-binary transactional SQL, vector, BM25, branching & BaaS database"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Nano"
  version "5.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.5.1/heliosdb-nano-v5.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "1bf105f244d2e8e10eb44871893845547092e3d36a08d4f47a698957b01e1f0c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.5.1/heliosdb-nano-v5.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8082b96db070e9ca1fa47ce358cc25c9d5592b0e1d84dbaa959130dd53f75075"
    end
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Nano/releases/download/v5.5.1/heliosdb-nano-v5.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c1dbc34d1b6812602929d13d3d2e01657d51c510665f4883c3e609740a4804f"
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
