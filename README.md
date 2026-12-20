# Gabriel Koerich's Homebrew Tap

Homebrew tap for Gabriel Koerich tools.

## Install

```bash
brew tap gabrielkoerich/tap
```

## Packages

### Formulae

- [`brain`](https://brain.gabrielkoerich.com) (`0.1.24`): Knowledge base that you and your coding agents share, through MCP, a CLI or HTTP
  - Install: `brew install brain`
- [`orch`](https://github.com/gabrielkoerich/orch) (`0.123.10`): Multi-agent task orchestrator for AI coding agents (claude, codex, opencode)
  - Install: `brew install orch`
  - Start service: `brew services start orch`
  - Stop service: `brew services stop orch`
- [`orchestrator`](https://github.com/gabrielkoerich/orchestrator) (`0.56.40`): Multi-agent task orchestrator for AI coding agents (claude, codex, opencode)
  - Install: `brew install orchestrator`
  - Start service: `brew services start orchestrator`
  - Stop service: `brew services stop orchestrator`
- [`passbox`](https://github.com/gabrielkoerich/passbox) (`passbox-aarch64-apple-darwin`): Password store that asks for a fingerprint before an agent reads a secret
  - Install: `brew install passbox`
  - Start service: `brew services start passbox`
  - Stop service: `brew services stop passbox`
- [`reclaim`](https://github.com/gabrielkoerich/reclaim) (`reclaim-aarch64-apple-darwin`): Free disk space on a developer Mac, with real sizes for copy-on-write clones
  - Install: `brew install reclaim`
- [`shipcheck`](https://shipcheck.run) (`shipcheck-aarch64-apple-darwin`): Run your CI checks locally and post the result as the PR's required checks
  - Install: `brew install shipcheck`
- [`vault`](https://github.com/gabrielkoerich/vault) (`0.2.1`): Lock down sensitive files with age encryption
  - Install: `brew install vault`

## Update

```bash
brew update
brew upgrade
```

## Uninstall

```bash
brew uninstall <formula>
brew untap gabrielkoerich/tap
```
