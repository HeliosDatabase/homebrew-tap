class HeliosdbProxy < Formula
  desc "PostgreSQL wire proxy: pooling, Transaction Replay, LSN routing & 1-hop sharding"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Proxy"
  version "3.5.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.5.1/heliosdb-proxy-macos-aarch64.tar.gz"
      sha256 "55981c8618709be37732ea98314d831a414159e40dcc1d4331555e7b5d188e0a"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.5.1/heliosdb-proxy-macos-x86_64.tar.gz"
      sha256 "8c3f022f0f8ab1a273c1bb7187654e07f82bfe07e8f955fcaf22f55949f0c36c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.5.1/heliosdb-proxy-linux-aarch64.tar.gz"
      sha256 "33ad180a3c2adf96fbda77fe7d4124b5d4ff8297a20123358ba04328bd1eb151"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.5.1/heliosdb-proxy-linux-x86_64.tar.gz"
      sha256 "4ef6119cfcc31a94a08b3c307d3de6098f9f0fb3147151da7c85f8ee5931c31c"
    end
  end

  def install
    bin.install Dir["heliosdb-proxy*"].first => "heliosdb-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-proxy --version")
  end
end
