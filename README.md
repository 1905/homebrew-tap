# 1905/homebrew-tap

Homebrew casks and formulae for apps by 1905.

## Icepick

Private uncensored LLMs on rented NVIDIA GPUs (RunPod, Vast.ai, Lium.io) over an encrypted SSH tunnel, with a local OpenAI-compatible API and custom `llama.cpp` CUDA engine.

**Desktop app for macOS 14 or newer** (Apple Silicon and Intel; also links `icepick` CLI):

```sh
brew install --cask 1905/tap/icepick
```

**Standalone CLI** (macOS and Linux `x86_64`):

```sh
brew install 1905/tap/icepick
```

**Pre-release (`Icepick Dev`):**

```sh
brew install --cask 1905/tap/icepick-dev   # Desktop app + icepick-dev CLI
brew install 1905/tap/icepick-dev          # Standalone icepick-dev CLI
```

The macOS app is ad-hoc signed and not notarized by Apple yet. If macOS blocks first launch: *System Settings → Privacy & Security → Open Anyway*.

## Stylus

```sh
brew install --cask 1905/tap/stylus
```

| Cask | App |
|---|---|
| `stylus` | [Stylus](https://github.com/1905/stylus-spotify-mini-player) — a small, fast Spotify player for macOS |

## What is where

| Folder | What | Command | Here now |
|---|---|---|---|
| `Casks/` | desktop apps for macOS | `brew install --cask 1905/tap/<name>` | `icepick`, `icepick-dev`, `stylus` |
| `.` (tap root) | terminal programs for macOS and Linux | `brew install 1905/tap/<name>` | `aespass`, `icepick`, `icepick-dev`, `rival` |

The Icepick and Icepick Dev manifests are generated for each release. Do not edit them by hand.
