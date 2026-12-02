# alexd-gh/tap

A [Homebrew](https://brew.sh) tap with the casks for my macOS apps. This repository holds only the casks; each app's
downloads, documentation and issues live in its own repository.

## Apps

| App | Install | Home |
|---|---|---|
| **Paint.MAC**: a raster image editor with Paint.NET's workflow | `brew install --cask alexd-gh/tap/paintdotmac` | [alexd-gh/paint-dot-mac](https://github.com/alexd-gh/paint-dot-mac) |
| **Task Manager for Mac**: a Windows 11-style Task Manager for macOS | `brew install --cask alexd-gh/tap/win-task-manager` | [alexd-gh/task-manager-mac](https://github.com/alexd-gh/task-manager-mac) |

## Using the tap

Install any app above with its command; Homebrew adds the tap by itself. If Homebrew refuses to load a cask from an
untrusted tap (Homebrew 7 and later), trust this tap first:

```bash
brew trust alexd-gh/tap
```

| Task | Command |
|---|---|
| Update all | `brew upgrade --cask` |
| Uninstall an app | `brew uninstall --cask <cask>` |
| Remove the tap | `brew untap alexd-gh/tap` |

Older Task Manager downloads (1.0–1.27) remain on this repository's
[Releases](https://github.com/alexd-gh/homebrew-tap/releases); newer ones are on
[Task Manager's releases](https://github.com/alexd-gh/task-manager-mac/releases).

Problems with an app? Open an issue in that app's repository.
