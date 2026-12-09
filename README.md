# Homebrew tap for SpeedDock

[SpeedDock](https://github.com/Wout-VDWG/SpeedDock) adds two panels of one-click tools next to the macOS Dock.

```bash
brew tap Wout-VDWG/tap
brew trust wout-vdwg/tap
brew install --cask speeddock
```

Homebrew only installs from a third-party tap after you trust it, which is what
the middle line does.

SpeedDock isn't notarized by Apple, so macOS blocks it the first time you open it. Open it once, then click **Open Anyway** under System Settings › Privacy & Security.

Update with `brew upgrade --cask speeddock`. Remove it with `brew uninstall --cask speeddock`, or `brew uninstall --zap --cask speeddock` to also delete its settings and saved files.
