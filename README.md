# Open Zenith Homebrew Tap (`tank-12/tap`)

Official Homebrew tap for Open Zenith macOS apps and games (<https://openzenith.app>).

## Quick Start

```sh
brew tap tank-12/tap
brew trust tank-12/tap
```

*(Note: `brew trust tank-12/tap` is for Homebrew 6+ / 7+ Tap Trust so companion data formulae like `new-game-data` load cleanly; older Homebrew versions do not need `brew trust`.)*

## Available Casks

- **Misaligned Worlds** (`0.2.3-alpha`, Apple silicon and Intel, about 6.5 GB).
  Formerly New Game. Keep the original tap name and save folder. When upgrading,
  upgrade `tank-12/tap/new-game-data` first to get the three Mac world packs.
  ```sh
  brew install --cask tank-12/tap/new-game
  ```
- **Eighty Six** (`0.2.1-alpha`, Apple silicon and Intel):
  ```sh
  brew install --cask tank-12/tap/eighty-six
  ```
- **Forge Rust** and the standalone **Peregrine**, **CallMate AU** and **Forge Link** packages support Apple silicon and Intel on macOS 13 or later. Pick the commands for the apps you want. These are unsigned, unnotarized builds. Desktop interaction on a physical Mac is untested.
  ```sh
  brew install --cask tank-12/tap/forge-rust
  brew install --cask tank-12/tap/peregrine
  brew install --cask tank-12/tap/callmate-au
  brew install --cask tank-12/tap/forge-link
  ```
  CallMate is an offline demo. Run `callmate serve` to see its local address. Forge Link requires an existing pairing. Run `forge-link --help` for its commands. Peregrine's live game capture runs on Windows.
- **Forge** (Apple Silicon & Intel):
  ```sh
  brew install --cask tank-12/tap/forge
  ```
- **Forge Desktop** (Apple Silicon & Intel):
  ```sh
  brew install --cask tank-12/tap/forge-desktop
  ```
- **Zenith** (Apple Silicon & Intel universal):
  ```sh
  brew install --cask tank-12/tap/zenith
  ```
- **Siliconaut** (Apple Silicon & Intel universal):
  ```sh
  brew install --cask tank-12/tap/siliconaut
  ```

## Updating & Uninstalling

```sh
brew upgrade --cask tank-12/tap/new-game
brew uninstall --cask tank-12/tap/new-game
```

All casks verify SHA-256 checksums and strip `com.apple.quarantine` after installation (our macOS builds are not Apple-notarised yet). Uninstalling preserves your user data, saves, and settings.
