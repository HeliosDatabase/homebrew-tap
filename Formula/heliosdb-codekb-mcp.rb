class HeliosdbCodekbMcp < Formula
  desc "Codebase knowledge base and MCP server powered by HeliosDB-Nano"
  homepage "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP/releases/download/v0.5.0/heliosdb-codekb-mcp-macos-aarch64"
      sha256 "28fdfcd9b3086d1b99dd6c33766fe89b710aeca747b88670f04ea5340ee809c2"
    end
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP/releases/download/v0.5.0/heliosdb-codekb-mcp-macos-x86_64"
      sha256 "8f929202519b9372f56f5e7ba0cd5939d872f2a5ce804159ae8e76ae4c5febfa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP/releases/download/v0.5.0/heliosdb-codekb-mcp-linux-aarch64"
      sha256 "845d03d95719af05690b26a96ef582eee3ea383efc60eab8ca8fbb8fa7569478"
    end
    on_intel do
      url "https://github.com/HeliosDatabase/HeliosDB-CodeKB-MCP/releases/download/v0.5.0/heliosdb-codekb-mcp-linux-x86_64-manylinux_2_28"
      sha256 "3107dcf5b82f2c70cf532f5125843f9ca7aff436565318238c424025ddb8de0f"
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
      - Prebuilt Linux x86_64 binaries target portable manylinux_2_28 (glibc >= 2.28).
      - The Intel macOS (x86_64) build omits ONNX code embeddings and uses lexical fallback.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heliosdb-codekb-mcp --version 2>&1")
  end
end
