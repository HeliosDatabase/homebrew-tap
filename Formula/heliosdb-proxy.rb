class HeliosdbProxy < Formula
  desc "PostgreSQL wire proxy: pooling, Transaction Replay, LSN routing & 1-hop sharding"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Proxy"
  version "4.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.2.0/heliosdb-proxy-macos-aarch64.tar.gz"
      sha256 "e792210760441037a10a10e942a2e21a4431bcc70c247229e6dc5a6c6015e0a6"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.2.0/heliosdb-proxy-macos-x86_64.tar.gz"
      sha256 "c59f35095a4898d4fda7f05a059fab2f0d30954ccb09d9e6795f583919f74333"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.2.0/heliosdb-proxy-linux-aarch64.tar.gz"
      sha256 "6b755fcfffce32593c949c991bae7bd9755644c8f80d041a1756f106461d3643"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.2.0/heliosdb-proxy-linux-x86_64.tar.gz"
      sha256 "83b47c00e762d8e06084b369154050878c10aa34724191e0f05787c0667d4ad7"
    end
  end

  def install
    bin.install Dir["heliosdb-proxy*"].first => "heliosdb-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-proxy --version")
  end
end
