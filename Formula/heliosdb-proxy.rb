class HeliosdbProxy < Formula
  desc "PostgreSQL wire proxy: pooling, Transaction Replay, LSN routing & 1-hop sharding"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Proxy"
  version "4.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.1.0/heliosdb-proxy-macos-aarch64.tar.gz"
      sha256 "b0ed4f2cade523235c54b27fb3b06483e8b61afd073b1135beb3945663dc52a0"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.1.0/heliosdb-proxy-macos-x86_64.tar.gz"
      sha256 "9e0133267e65a020a24a3b5073df8ef4a8c61d5149a6bbcb4f98aaef1b07c55f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.1.0/heliosdb-proxy-linux-aarch64.tar.gz"
      sha256 "41f7353c77436d4ea6c48394760ce2a58e37a0f7e5783f584c43daacc9ab7cd9"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.1.0/heliosdb-proxy-linux-x86_64.tar.gz"
      sha256 "aa81654c0eb6aeed405abc3c36e5304a5b1ac52e95854e2c825fe1b3a9868b2a"
    end
  end

  def install
    bin.install Dir["heliosdb-proxy*"].first => "heliosdb-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-proxy --version")
  end
end
