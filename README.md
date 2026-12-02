# jhnhnsn/homebrew-tap

Homebrew formulae for [xbmg](https://github.com/jhnhnsn/xbmg).

```sh
brew install jhnhnsn/tap/xbmg
```

## Bottles

Every formula ships as a bottle, so `brew install` does not need Xcode or
the Command Line Tools. To release a new version:

1. Open a pull request that changes the formula (new `url` and `sha256`).
2. Wait for the `brew test-bot` checks to pass. They build the bottles.
3. Run the `brew pr-pull` workflow with the pull request number. It uploads
   the bottles to a release, adds the `bottle do` block and pushes to `main`.
   Do not merge the pull request with the GitHub button; `pr-pull` closes it.
