class HeliosdbProxy < Formula
  desc "High-performance PostgreSQL & HeliosDB proxy with causal caching, sharding, and HTTP/GraphQL/MCP gateways"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Proxy"
  version "3.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.4.0/heliosdb-proxy-macos-aarch64.tar.gz"
      sha256 "31bf69a193b2184a850f4338db1a35173c28936689fd71090c49d56f9c4e242c"
    end
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.4.0/heliosdb-proxy-macos-x86_64.tar.gz"
      sha256 "1d750ecf387f4a1a0ae70706d498234c2805b4e40ffa9645e2c96589c69842e9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.4.0/heliosdb-proxy-linux-x86_64.tar.gz"
      sha256 "cd3d8010436778595ca3c8e3f5dce0dfb268ddb67c95305b534a8f90e52e92d5"
    end
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.4.0/heliosdb-proxy-linux-aarch64.tar.gz"
      sha256 "e8e8b943f375f7f71a64e8e4f3f7bc9c2f0b7bf2aec24e910fa4b057363efe64"
    end
  end

  def install
    candidate = Dir["heliosdb-proxy*"].find { |f| File.file?(f) && !f.end_with?(".tar.gz", ".sha256") }
    raise "heliosdb-proxy binary not found in archive" unless candidate

    bin.install candidate => "heliosdb-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-proxy --version 2>&1")
  end
end
