# HeliosDB Homebrew Tap (`HeliosDatabase/homebrew-tap`)

Official unified Homebrew tap for **Apache-2.0** HeliosDB command-line tools and servers (macOS & Linux):

```bash
brew tap heliosdatabase/tap

# Live verified formulas:
brew install heliosdatabase/tap/heliosdb-proxy       # HeliosDB-Proxy v3.4.0 (macOS arm64/x64, Linux x64/arm64)
brew install heliosdatabase/tap/heliosdb-nano        # HeliosDB-Nano v5.4.0 (macOS arm64, Linux x64/arm64)
brew install heliosdatabase/tap/heliosdb-codekb-mcp  # HeliosDB-CodeKB-MCP v0.4.1 (macOS arm64/x64, Linux x64/arm64)
```

## Formula Coverage

| Formula | Version | Platforms | Auto-Sync Release Workflow |
|---|---|---|---|
| [`heliosdb-proxy`](Formula/heliosdb-proxy.rb) | `3.4.0` | macOS `arm64`/`x86_64`, Linux `x86_64`/`aarch64` (`manylinux_2_28`) | Yes (`HeliosDB-Proxy/.github/workflows/release.yml`) |
| [`heliosdb-nano`](Formula/heliosdb-nano.rb) | `5.4.0` | macOS `arm64`, Linux `x86_64`/`aarch64` (`manylinux_2_28`) | Yes (`HeliosDB-Nano/.github/workflows/release.yml`) |
| [`heliosdb-codekb-mcp`](Formula/heliosdb-codekb-mcp.rb) | `0.4.1` | macOS `arm64`/`x86_64`, Linux `x86_64` (`manylinux_2_28`) / `aarch64` | Manual/initial push (release workflow hook pending) |

### Other Public HeliosDB Tools (Alternative Package Channels)

- **`Any2HeliosDB` (Python CLI & MCP server):** install with `pipx install any2heliosdb` or `uv tool install any2heliosdb` (`pypi.org/project/any2heliosdb`, currently `1.7.0`). Not packaged as a Homebrew formula because `typer`/`pydantic-core` and `psycopg[binary]` require platform-specific wheels or a Rust source build inside Brew.
- **`HeliosDB-SDKs`:** language SDK packages distributed via their native registries (npm, PyPI, Go, Maven, NuGet, Cargo).
- **`HeliosDB-Proxy-Plugins`:** signed WASM plugin artefacts installed via `helios-plugin` / proxy plugin directories.

## Maintenance
- Only formulas with verified real SHA-256 checksums and clean `brew install` + `brew test` runs are committed to `Formula/`.
- Automated release jobs authenticate with the organization secret `HOMEBREW_TAP_TOKEN`.

## License
Apache-2.0
