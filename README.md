# mktbsh/homebrew-tap

Homebrew Casks for tools published by mktbsh.

## Install

```sh
brew tap mktbsh/tap
brew install --cask launchd-studio
```

Upgrade a Homebrew-managed tool with Homebrew:

```sh
brew upgrade --cask launchd-studio
```

Each tool has one definition under `Casks/`. Add another `Casks/<tool>.rb` for
the next tool; keep its versioned upstream URL and SHA-256 checksums in that
Cask. Homebrew owns updates for tools installed from this tap.
