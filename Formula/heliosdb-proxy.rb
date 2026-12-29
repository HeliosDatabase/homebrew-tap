class HeliosdbProxy < Formula
  desc "PostgreSQL wire proxy: pooling, Transaction Replay, LSN routing & 1-hop sharding"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Proxy"
  version "3.6.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.6.1/heliosdb-proxy-macos-aarch64.tar.gz"
      sha256 "837095bae1962549f9d6662f026aca679b91944870ca1e44982411945c2658fd"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.6.1/heliosdb-proxy-macos-x86_64.tar.gz"
      sha256 "4346957b5c33fa3b94434c4a801ac7a162715e491044c5a7d086f69a73f33933"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.6.1/heliosdb-proxy-linux-aarch64.tar.gz"
      sha256 "232e121cea4bd3db31f8cbf395d2e2ac06e9ed492e2b3810b7221d0e01247563"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.6.1/heliosdb-proxy-linux-x86_64.tar.gz"
      sha256 "304f631647e05546efdd055665cee2c8a63443907fd54fb6d676178b27884b0d"
    end
  end

  def install
    bin.install Dir["heliosdb-proxy*"].first => "heliosdb-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-proxy --version")
  end
end
