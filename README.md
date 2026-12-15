# homebrew-tap

Homebrew formulae for [strayer](https://github.com/strayer)'s tools.

```sh
brew install strayer/tap/dock-badge-counter
```

| Formula | Source |
|---|---|
| `claude-code-statusline` | https://github.com/strayer/claude-code-statusline |
| `dock-badge-counter` | https://github.com/strayer/dock-badge-counter |
| `sketchybar` | [SketchyBar](https://github.com/FelixKratz/SketchyBar) with patches for [macOS 27 clicks](https://github.com/FelixKratz/SketchyBar/issues/852) and [hover popup exits](https://github.com/FelixKratz/SketchyBar/pull/907) |

Formula versions are bumped by Renovate (`url` + `sha256` from each project's release tags) and automerge once `brew audit` passes; this repo is not edited by hand except to add or fix formulae.

`sketchybar` is pinned to an upstream commit. Check both patches manually on each update and remove them as upstream ships the fixes.

`claude-code-statusline` installs the project's attested release binaries per platform, which Renovate's Homebrew manager can't rewrite. To bump it, change the version in each `url` and take the `sha256` values from the release's `checksums.txt`.
