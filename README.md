# chrysopoet/homebrew-tap

Homebrew tap for [Chrysopoet](https://github.com/chrysopoet) local-AI building blocks on macOS Apple silicon.

## Start here (recommended)

Install `poet` plus all 5 Starter blocks (`poet-sandbox`, `poet-filter`, `poet-fit`, `poet-eval`, `poet-proxy`) with one command:

```sh
brew install chrysopoet/tap/poet
```

Then verify your setup:

```sh
poet doctor
poet sandbox run -- sh -c 'echo hello > greeting.txt'
poet sandbox diff
```

## Standalone formulae

Install any building block independently:

| Formula | Command | What it does |
|---|---|---|
| `chrysopoet/tap/poet-sandbox` | `poet-sandbox`, `poet-sandbox-hook` | Copy-on-write process-VM sandbox with diff/apply and signed receipts |
| `chrysopoet/tap/poet-filter` | `poet-filter` | Deterministic pipe filter that cuts noisy output while preserving failures |
| `chrysopoet/tap/poet-fit` | `poet-fit` | Inspect GGUF/MLX models and check RAM/KV-cache fit before loading |
| `chrysopoet/tap/poet-eval` | `poet-eval` | Statistical A/B benchmark and eval runner (Mann-Whitney U) |
| `chrysopoet/tap/poet-proxy` | `poet-proxy` | Secret-substituting egress allowlist proxy |
| `chrysopoet/tap/poet-budget` | `poet-budget` | Machine-wide cooperative memory and disk admission permits |

## License

Dual-licensed under MIT or Apache-2.0. See [LICENSE-MIT](LICENSE-MIT) and [LICENSE-APACHE](LICENSE-APACHE).
