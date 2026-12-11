# Homebrew tap for clai-reopen

[clai-reopen](https://github.com/ScherbakovMike/clai-reopen) reopens the Claude Code, Codex and
Antigravity CLI sessions that were open before a restart.

```sh
brew install --cask scherbakovmike/tap/clai-reopen
```

This installs `clai-reopen.app` and the `clai-reopen` command. Update with
`brew upgrade --cask clai-reopen`. On Homebrew 7 or later that closes a running clai-reopen, so open
it again afterwards (older Homebrew leaves it running until you quit it). Start at login keeps
working. `brew uninstall --zap --cask clai-reopen` also turns off start at login
and deletes its settings and history.

clai-reopen isn't notarized by Apple. If macOS won't open it the first time, open it once, then go to
System Settings → Privacy & Security and click **Open Anyway**.

The cask follows the project's releases by itself: a workflow checks every six hours and takes the new
version's checksums from the release.
