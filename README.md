# homebrew-dhealth

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A [Homebrew](https://brew.sh) tap for [`dhealth`](https://github.com/DevXanderCode/docker-health-dashboard), the terminal dashboard for Docker container health and host resources.

This repo only carries the Homebrew packaging metadata (the `Formula/` directory). `dhealth`'s actual source, docs, and issue tracker all live in the main project repo, linked above.

## Installation

```bash
brew tap DevXanderCode/dhealth
brew install dhealth
```

Or, without a separate tap step:

```bash
brew install DevXanderCode/dhealth/dhealth
```

### First install: trusting the tap

Homebrew requires you to explicitly trust a non-core tap's formula before it will run it, since a formula can execute arbitrary code. The first time you install, you'll see a prompt like:

```
Error: Refusing to load formula devxandercode/dhealth/dhealth from untrusted tap devxandercode/dhealth.
Run `brew trust --formula devxandercode/dhealth/dhealth` or `brew trust devxandercode/dhealth` to trust it.
```

Run the suggested command, then retry `brew install dhealth`:

```bash
brew trust --formula devxandercode/dhealth/dhealth
```

## Formulae

| Formula | Description |
|---|---|
| [`dhealth`](Formula/dhealth.rb) | Terminal dashboard for Docker container health and host resources |

## Usage

See the [main `dhealth` README](https://github.com/DevXanderCode/docker-health-dashboard#usage) for full usage, options, and configuration. Quick check that the install worked:

```bash
dhealth -v
```

## Updating

```bash
brew update
brew upgrade dhealth
```

## Uninstalling

```bash
brew uninstall dhealth
brew untap DevXanderCode/dhealth
```

## Maintaining this tap

Each formula version is pinned to an exact release tarball via `url` + `sha256` in `Formula/dhealth.rb`. On every new `dhealth` release, both fields need to be updated together — the checksum for `v1.2.3` is meaningless once `url` points at `v1.2.4`:

```bash
curl -sL https://github.com/DevXanderCode/docker-health-dashboard/archive/refs/tags/<new-tag>.tar.gz \
  | shasum -a 256
```

Paste the resulting hash into `sha256`, bump the version in `url`, and validate before pushing:

```bash
ruby -c Formula/dhealth.rb   # syntax check
brew style Formula/dhealth.rb   # style check
brew audit --formula DevXanderCode/dhealth/dhealth   # full Homebrew audit
brew test dhealth   # runs the formula's test block against a real install
```

## License

[MIT](LICENSE) — matching the license of the [`dhealth`](https://github.com/DevXanderCode/docker-health-dashboard) project this tap packages.
