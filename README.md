# bentzi259/tap

Homebrew tap for [Spell](https://github.com/bentzi259/spell-activity-monitor), an Activity Monitor that explains every running process.

## Install

```
brew install --cask bentzi259/tap/spell
```

Homebrew 6 requires trust for non-official taps. Installing the fully qualified name above trusts only the Spell cask. You can also trust the whole tap first with `brew trust bentzi259/tap`, which then allows `brew install --cask spell`. See [Tap Trust](https://docs.brew.sh/Tap-Trust).

Requires Apple silicon and macOS 26 (Tahoe) or newer.

## First launch

Spell is not notarized. If macOS blocks it, open System Settings > Privacy & Security and click "Open Anyway". The optional helper is enabled from Spell's Settings > Helper.

## Update / uninstall

```
brew upgrade --cask spell
brew uninstall --cask spell          # keep preferences and history
brew uninstall --cask --zap spell    # also remove preferences, caches and logs
```

## License

MIT, see [LICENSE](LICENSE).
