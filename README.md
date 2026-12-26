# 1905/homebrew-tap

Homebrew casks and formulae for apps by 1905.

## Stylus

```sh
brew install --cask 1905/tap/stylus
```

| Cask | App |
|---|---|
| `stylus` | [Stylus](https://github.com/1905/stylus-spotify-mini-player) — a small, fast Spotify player for macOS |

## Icepick Dev

Icepick rents one RTX 5090 at RunPod, Vast or Lium, runs an uncensored model on it, and gives you a private address on your computer that
OpenAI-style tools can use. You pay the provider while the GPU is on. Icepick Dev is the pre-release version.

**Desktop app for macOS 14 or newer** (Apple silicon and Intel). It also links the terminal program as `icepick-dev`:

```sh
brew install --cask 1905/tap/icepick-dev
```

The app is not signed by Apple yet. If macOS refuses the first start: System Settings → Privacy & Security → "Open Anyway".

**Terminal program alone, for macOS** (Apple silicon and Intel) **and Linux** (x86-64). It installs `icepick-dev`, without a window:

```sh
brew install 1905/tap/icepick-dev
```

Install one of the two, not both: each of them brings the command `icepick-dev`. It needs `ssh`, which macOS and most Linux systems include.

## What is where

| Folder | What | Command | Here now |
|---|---|---|---|
| `Casks/` | desktop apps for macOS | `brew install --cask 1905/tap/<name>` | `stylus`, `icepick-dev` |
| `.` (tap root) | terminal programs for macOS and Linux | `brew install 1905/tap/<name>` | `aespass`, `icepick-dev`, `lobo`, `rival` |

The two files of Icepick Dev are generated for each version. Do not edit them by hand.
