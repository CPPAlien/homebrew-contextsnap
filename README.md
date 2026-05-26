# homebrew-contextsnap

Homebrew tap for [ContextSnap](https://github.com/CPPAlien/ContextSnap) — the missing macOS screenshot tool for Claude Code, Codex, and Cursor.

## Install

```sh
brew tap CPPAlien/contextsnap
brew install --cask contextsnap
```

Or in one line:

```sh
brew install --cask CPPAlien/contextsnap/contextsnap
```

## Upgrade

```sh
brew upgrade --cask contextsnap
```

## Uninstall

```sh
brew uninstall --cask contextsnap
```

## Why a tap?

ContextSnap isn't notarized through the Apple Developer Program (yet). Installing via Homebrew bypasses the macOS quarantine prompt that you'd otherwise hit when opening the DMG manually, so the app launches on first run without needing `xattr -dr com.apple.quarantine`.
