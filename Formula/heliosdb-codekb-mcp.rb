class HeliosdbCodekbMcp < Formula
  desc "Codebase knowledge base and MCP server powered by HeliosDB-Nano"
  homepage "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP/releases/download/v0.4.1/heliosdb-codekb-mcp-macos-aarch64", using: :nounzip
      sha256 "31468806a3689d1741f2e4a6186bd02823a50754099e4a05f399f41157061bca"
    end
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP/releases/download/v0.4.1/heliosdb-codekb-mcp-macos-x86_64", using: :nounzip
      sha256 "d84edac920d0141eb03cdd261b6e89ec7d5f4b766fa14ad2ee5af320ac0b3087"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP/releases/download/v0.4.1/heliosdb-codekb-mcp-linux-x86_64-manylinux_2_28", using: :nounzip
      sha256 "db44936d58002db2765be1de42d115be30b9bdb5ecd48d9ec8590800c8fef8f5"
    end
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP/releases/download/v0.4.1/heliosdb-codekb-mcp-linux-aarch64", using: :nounzip
      sha256 "c75191edf52975447446d2d2b0869adf7673ff083377fe36499e7a8ff605f7f2"
    end
  end

  def install
    candidate = Dir["heliosdb-codekb-mcp*"].find { |f| File.file?(f) }
    raise "heliosdb-codekb-mcp binary not found" unless candidate

    bin.install candidate => "heliosdb-codekb-mcp"
  end

  def caveats
    <<~EOS
      Quickstart:
        heliosdb-codekb-mcp init --source . --ingest
        heliosdb-codekb-mcp serve --source . --http 127.0.0.1:8765 --wrapper-cache-size 128

      Notes:
      - Prebuilt Linux x86_64 binary targets portable manylinux_2_28 (glibc >= 2.28).
      - The Intel macOS (x86_64) build omits ONNX code embeddings and uses lexical fallback.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-codekb-mcp --version 2>&1")
  end
end
