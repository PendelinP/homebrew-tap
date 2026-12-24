# PendelinP's Homebrew tap

[Homebrew](https://brew.sh) packages by [Philipp Pendelin](https://github.com/PendelinP).

## NotFinder

[NotFinder](https://notfinder.app) is a fast, open source file manager for
macOS 12 and later, on Apple Silicon and Intel.

```sh
brew install --cask pendelinp/tap/notfinder
```

If NotFinder is already in your Applications folder, let Homebrew take it over:

```sh
brew install --cask --adopt pendelinp/tap/notfinder
```

To remove it:

```sh
brew uninstall --cask notfinder         # keeps your settings
brew uninstall --cask --zap notfinder   # also moves its settings and scripts to the Trash
```

The cask is updated by NotFinder's
[release workflow](https://github.com/PendelinP/NotFinder/blob/main/.github/workflows/release.yml).
Found a bug or have an idea? Please open it in
[PendelinP/NotFinder](https://github.com/PendelinP/NotFinder/issues).
