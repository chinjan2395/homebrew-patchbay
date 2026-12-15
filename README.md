# homebrew-patchbay (moved)

Patchbay's Homebrew tap has moved to **`patchbay-build/patchbay`**. This tap no longer carries the cask.

**If you installed Patchbay with Homebrew from this tap**, run these three commands to move over. Patchbay itself updates from inside the app, so nothing stops working if you skip this; Homebrew just won't know about new versions.

```sh
brew tap patchbay-build/patchbay
brew trust --cask patchbay-build/patchbay/patchbay
brew reinstall --cask patchbay-build/patchbay/patchbay
```

Reinstalling replaces the app file with the current version. Your workspaces and settings live outside the app and are not touched. You can then run `brew untap` on this tap.

**New install:**

```sh
brew tap patchbay-build/patchbay
brew trust --cask patchbay-build/patchbay/patchbay
brew install --cask patchbay-build/patchbay/patchbay
```

More at [patchbay.build/install](https://patchbay.build/install).
