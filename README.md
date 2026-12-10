# thirawat27 Homebrew tap

[![Test packages](https://github.com/thirawat27/homebrew-tap/actions/workflows/test.yml/badge.svg)](https://github.com/thirawat27/homebrew-tap/actions/workflows/test.yml) [![Follow upstream releases](https://github.com/thirawat27/homebrew-tap/actions/workflows/update.yml/badge.svg)](https://github.com/thirawat27/homebrew-tap/actions/workflows/update.yml)

[Homebrew](https://brew.sh) casks and formulae for apps and tools by
[thirawat27](https://github.com/thirawat27).

## Add the tap

```sh
brew tap thirawat27/tap
```

## Packages

| Package | Install | What it is |
| --- | --- | --- |
| [CHAMP](https://github.com/thirawat27/CHAMP) | `brew install --cask champ` | Local PHP web development stack (Caddy, PHP-FPM, MySQL or PostgreSQL). macOS 15 or newer, Apple Silicon or Intel. |
| [QBNex](https://github.com/thirawat27/QBNex) | `brew install thirawat27/tap/qbnex` | QBasic and QB64 compatible compiler and toolchain written in Rust (`qb`, `qbnex`, formatter, language server, debug adapter, and the package manager `qbit`). Apple Silicon macOS and x86_64 Linux. |

Update everything with `brew upgrade`. Apps that update themselves (such as CHAMP) can also be
updated from inside the app.

Some apps here are not notarized by Apple. The first time you open one, go to **System Settings →
Privacy & Security** and click **Open Anyway**. The package's caveats say when this applies.

## How packages stay current

Every six hours, [update.yml](.github/workflows/update.yml) runs `brew livecheck` on every cask and
formula here. It updates the outdated ones to the newest release with `brew bump-cask-pr` or
`brew bump-formula-pr --write-only`, then commits the change. [test.yml](.github/workflows/test.yml)
then installs each changed package on Apple Silicon and Intel, audits it and removes it. Each
package is bumped on its own, so one failure does not hold the others back.

## Adding a package

1. Add `Casks/<token>.rb` for an app, or `Formula/<name>.rb` for a command-line tool. Give it a
   `livecheck` block, usually `url :url` with `strategy :github_latest`, and use only release
   asset names that keep the same pattern from version to version.
2. Check it locally with `brew style` and `brew audit --strict`.
3. Push. The test workflow installs it, and the update workflow follows it from then on. No
   workflow changes are needed.
4. Add a row to the table above.
