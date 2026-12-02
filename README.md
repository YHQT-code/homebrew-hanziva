# HANZIVA Homebrew Tap

## BundleDiff

Install BundleDiff, a command-line tool that compares two FileLedger manifests locally.

```sh
brew install yhqt-code/hanziva/bundlediff
bundlediff --version
bundlediff before.json after.json
```

The formula builds the native tool from a pinned source archive. Homebrew installs Go as a build dependency when needed. BundleDiff takes two manifests and reports added, removed, modified, and unchanged files. [BundleDiff documentation and examples](https://github.com/YHQT-code/hanziva-bundlediff)

Verify an installation with `brew test yhqt-code/hanziva/bundlediff`.

## FileLedger

Create a SHA-256 manifest for a folder and check a received copy against it. [FileLedger usage and examples](https://github.com/YHQT-code/hanziva-fileledger)

```sh
brew install yhqt-code/hanziva/fileledger
fileledger --help
```

Verify an installation with `brew test yhqt-code/hanziva/fileledger`.

## RunReceipt

Record a command’s exit status and file hashes, then verify the recorded inputs and outputs offline. [RunReceipt usage and examples](https://github.com/YHQT-code/hanziva-runreceipt)

```sh
brew install yhqt-code/hanziva/runreceipt
runreceipt --help
```

Verify an installation with `brew test yhqt-code/hanziva/runreceipt`.
