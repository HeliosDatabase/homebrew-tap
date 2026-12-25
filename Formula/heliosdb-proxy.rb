class HeliosdbProxy < Formula
  desc "PostgreSQL wire proxy: pooling, Transaction Replay, LSN routing & 1-hop sharding"
  homepage "https://github.com/HeliosDatabase/HeliosDB-Proxy"
  version "3.5.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.5.0/heliosdb-proxy-macos-aarch64.tar.gz"
      sha256 "70f1a0015b0a79874af91d560405ff8bbbd9eedd78871ad4bdcf2fa542433d4d"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.5.0/heliosdb-proxy-macos-x86_64.tar.gz"
      sha256 "0a511604097a19c3f76a6630ba49d555f619212f425c2777af096728ca9c683f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.5.0/heliosdb-proxy-linux-aarch64.tar.gz"
      sha256 "b14828a081c402e2efbbc97f6ed80f7d65373c8167ad02141974f10b41dbcc88"
    else
      url "https://github.com/HeliosDatabase/HeliosDB-Proxy/releases/download/v3.5.0/heliosdb-proxy-linux-x86_64.tar.gz"
      sha256 "a687a9698ea497adf557ffc1fc1b681af62343ca7e5492b29e76a72e693533a4"
    end
  end

  def install
    bin.install Dir["heliosdb-proxy*"].first => "heliosdb-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-proxy --version")
  end
end
