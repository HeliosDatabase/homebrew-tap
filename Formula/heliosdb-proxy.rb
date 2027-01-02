class HeliosdbProxy < Formula
  desc "PostgreSQL wire proxy: pooling, Transaction Replay, LSN routing & 1-hop sharding"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Proxy"
  version "4.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.0.0/heliosdb-proxy-macos-aarch64.tar.gz"
      sha256 "9853440e0d5a4d2d91d4dfefe91ccb200c271d5c72bd1033bb7770107173341f"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.0.0/heliosdb-proxy-macos-x86_64.tar.gz"
      sha256 "1a8065bae16cbadb5877001f5eb8abb7f6f2e62eb7e428a2c628b012df3802df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.0.0/heliosdb-proxy-linux-aarch64.tar.gz"
      sha256 "dfa90fe7fb870a6d73fd02196ec22146ee5fd8abdab97e85d098fc726c17e364"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v4.0.0/heliosdb-proxy-linux-x86_64.tar.gz"
      sha256 "34741ecb6d1c5f1935d716b6cbaaf3b061ac0fb0f5fb9605b87348215322e672"
    end
  end

  def install
    bin.install Dir["heliosdb-proxy*"].first => "heliosdb-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-proxy --version")
  end
end
