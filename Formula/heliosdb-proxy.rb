class HeliosdbProxy < Formula
  desc "PostgreSQL wire proxy: pooling, Transaction Replay, LSN routing & 1-hop sharding"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Proxy"
  version "3.6.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.6.0/heliosdb-proxy-macos-aarch64.tar.gz"
      sha256 "22d8b7353a195d8aff121ddaecd6f533f3dbd4ab5cf518ddb09aff62ab2f873e"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.6.0/heliosdb-proxy-macos-x86_64.tar.gz"
      sha256 "ccd51f97a4809e4747b59855cb15b40dfd2add629517ec78c8fda8a53dd98437"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.6.0/heliosdb-proxy-linux-aarch64.tar.gz"
      sha256 "1aa6657bb95ac2cd362c1977522747a7bdcc4f781628a1a05ad40bdd9a02af8c"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.6.0/heliosdb-proxy-linux-x86_64.tar.gz"
      sha256 "a0ef5b9e2c7ede992f5d434e4605177e33a6ec314bcb8eddb12d7d431ae78c5d"
    end
  end

  def install
    bin.install Dir["heliosdb-proxy*"].first => "heliosdb-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-proxy --version")
  end
end
