# homebrew-patchbay

Homebrew tap for [Patchbay](https://patchbay.build/), a macOS app that runs Claude Code, Codex and Gemini CLI sessions as panes in one window.

```sh
brew install --cask chinjan2395/patchbay/patchbay
```

Apple silicon, macOS 13 (Ventura) or later. The build is signed with an Apple Developer ID and notarized by Apple.

- Patchbay updates itself from inside the app (`auto_updates true`), so `brew upgrade` is rarely needed; `brew upgrade --cask patchbay` still works.
- `brew uninstall --cask patchbay` removes the app. `brew uninstall --zap --cask patchbay` also removes its data, logs, caches and preferences.
- `Casks/patchbay.rb` is updated by `.github/workflows/update-cask.yml` every six hours to match the latest published release. Edit nothing by hand.
