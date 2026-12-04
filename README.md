# CHAMP Homebrew tap

[![Test cask](https://github.com/thirawat27/homebrew-tap/actions/workflows/test.yml/badge.svg)](https://github.com/thirawat27/homebrew-tap/actions/workflows/test.yml)

[Homebrew](https://brew.sh) tap for [CHAMP](https://github.com/thirawat27/CHAMP), a local PHP web
development stack (Caddy, PHP-FPM, MySQL or PostgreSQL, phpMyAdmin or Adminer). macOS 15 or newer,
Apple Silicon or Intel.

## Install

```sh
brew tap thirawat27/tap
brew install --cask champ
```

CHAMP is not notarized by Apple: the first time you open it, go to **System Settings → Privacy &
Security** and click **Open Anyway**.

CHAMP updates itself from inside the app. The cask also follows new releases by itself: a workflow
checks every six hours, points `Casks/champ.rb` at the newest version, and installs it on macOS to
test it.
