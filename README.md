# HANZIVA Homebrew Tap

Install BundleDiff, a command-line tool that compares two FileLedger manifests locally.

```sh
brew install yhqt-code/hanziva/bundlediff
bundlediff --version
bundlediff before.json after.json
```

The formula builds the native tool from a pinned source archive. Homebrew installs Go as a build dependency when needed. BundleDiff takes two manifests and reports added, removed, modified, and unchanged files. [BundleDiff documentation and examples](https://github.com/YHQT-code/hanziva-bundlediff)

Verify an installation with `brew test yhqt-code/hanziva/bundlediff`.
