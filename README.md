# HeliosDB Homebrew Tap (`HeliosDatabase/homebrew-tap`)

Official unified Homebrew tap for all **Apache-2.0** HeliosDB command-line tools and servers:

```bash
brew tap heliosdatabase/tap

# Install formulas once published by release workflows:
brew install heliosdatabase/tap/heliosdb-proxy       # HeliosDB-Proxy v3.3.2 (live)
brew install heliosdatabase/tap/heliosdb-nano        # HeliosDB-Nano (awaiting HOMEBREW_TAP_TOKEN sync)
brew install heliosdatabase/tap/heliosdb-codekb-mcp  # HeliosDB-CodeKB-MCP (awaiting HOMEBREW_TAP_TOKEN sync)
brew install heliosdatabase/tap/heliosdb-cli         # HeliosDB CLI (awaiting HOMEBREW_TAP_TOKEN sync)
```

## Purpose & Maintenance
- One tap repository hosts formulas for all public HeliosDB Apache-2.0 tools under `Formula/`.
- Release workflows in `HeliosDB-Nano`, `HeliosDB-Proxy`, `HeliosDB-CodeKB-MCP`, and `HeliosDB-SDKs` push updated formulas with verified SHA-256 checksums using the organization/repo secret `HOMEBREW_TAP_TOKEN`.
- Only formulas with verified non-placeholder SHA-256 checksums are committed to `Formula/`.

## License
Apache-2.0
