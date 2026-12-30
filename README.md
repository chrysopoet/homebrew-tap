# homebrew-tap

Homebrew tap for [chrysopoet](https://github.com/chrysopoet) tools on macOS Apple silicon.

## Install ampoule

```sh
brew install chrysopoet/tap/ampoule
```

This installs:

- `ampoule` and `ampoule-hook` in `$(brew --prefix)/bin`
- `ampoule-belljar-runner` (signed with `com.apple.security.hypervisor`) and `ampoule-cell` in `$(brew --prefix ampoule)/libexec`

Verify installation in any Git repository:

```sh
ampoule ready vm --dir .
ampoule run -- sh -c 'echo hello > greeting.txt'
ampoule diff
ampoule apply
```

## License

Dual-licensed under MIT or Apache-2.0. See [LICENSE-MIT](LICENSE-MIT) and [LICENSE-APACHE](LICENSE-APACHE).
