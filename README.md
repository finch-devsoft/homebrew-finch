# Finch Homebrew Tap

Homebrew tap for the Finch IDE family.

## Tap

```bash
brew tap finch-devsoft/finch
```

## Install

```bash
# Flagship
brew install --cask finch-devsoft/finch/finch-code
```

Install any Finch IDE:

```bash
brew install --cask finch-devsoft/finch/finch-code
brew install --cask finch-devsoft/finch/finch-script
brew install --cask finch-devsoft/finch/finch-pyde
brew install --cask finch-devsoft/finch/finch-rustygo
brew install --cask finch-devsoft/finch/finch-cmonster
brew install --cask finch-devsoft/finch/finch-cup-of-java
brew install --cask finch-devsoft/finch/finch-database
brew install --cask finch-devsoft/finch/finch-webby
brew install --cask finch-devsoft/finch/finch-shell
brew install --cask finch-devsoft/finch/finch-docker
brew install --cask finch-devsoft/finch/finch-php
brew install --cask finch-devsoft/finch/finch-etcetera
```

## Upgrade

```bash
brew update
brew upgrade --cask
```

Or upgrade a single IDE:

```bash
brew upgrade --cask finch-devsoft/finch/finch-code
```

## Available casks

| Product | Cask token | Install |
|---|---|---|
| Finch Code IDE | `finch-code` | `brew install --cask finch-devsoft/finch/finch-code` |
| Finch Script | `finch-script` | `brew install --cask finch-devsoft/finch/finch-script` |
| Finch Pyde | `finch-pyde` | `brew install --cask finch-devsoft/finch/finch-pyde` |
| Finch Rustygo | `finch-rustygo` | `brew install --cask finch-devsoft/finch/finch-rustygo` |
| Finch CMonster | `finch-cmonster` | `brew install --cask finch-devsoft/finch/finch-cmonster` |
| Finch Cup of Java | `finch-cup-of-java` | `brew install --cask finch-devsoft/finch/finch-cup-of-java` |
| Finch Database | `finch-database` | `brew install --cask finch-devsoft/finch/finch-database` |
| Finch Webby | `finch-webby` | `brew install --cask finch-devsoft/finch/finch-webby` |
| Finch Shell | `finch-shell` | `brew install --cask finch-devsoft/finch/finch-shell` |
| Finch Docker Support IDE | `finch-docker` | `brew install --cask finch-devsoft/finch/finch-docker` |
| Finch PHP IDE | `finch-php` | `brew install --cask finch-devsoft/finch/finch-php` |
| Finch Etcetera | `finch-etcetera` | `brew install --cask finch-devsoft/finch/finch-etcetera` |

## Notes

- Casks install the `.app` bundle from the official Finch Code GitHub Releases (`finch-devsoft/finch-code`).
- Each cask targets macOS Monterey (`>= :monterey`) and publishes separate arm64/x64 DMG URLs.
- `generate_casks.py` can regenerate all casks for a release version (and optionally embed SHA256s from a `sha256sums.txt`).

## Regenerating casks

```bash
python3 generate_casks.py --version 1.2.3 --products-dir /path/to/finch-code/products --out Casks
# with checksums
python3 generate_casks.py --version 1.2.3 --products-dir /path/to/finch-code/products --out Casks --sha256sums sha256sums.txt
```

When SHA256s are not supplied, casks use `sha256 :no_check` to avoid checksum mismatch failures.
