# AGENTS.md

A session switcher for zellij: one Bash script, `zellij-quickswitch`, around fzf.

## Layout

- `zellij-quickswitch`: the whole program. The keybinds run `next` and `previous`, which
  open a floating pane running `_pick`. Commands starting with `_` are called by the
  switcher itself and by fzf (`_preview`, `_info`, `_remove`, `_rename-start`, ...).
- `tests/run`: end to end tests in real zellij sessions inside tmux, each group with its
  own home folder and zellij server.
- `package.nix`, `flake.nix`: the Nix package, checks and dev shell.
- `README.md`: user docs. Keep the key table and options in sync with the script.

## How it works

- The switcher runs fzf in a loop in `pick_session`. Switching views (sessions,
  projects, rename) ends fzf with `become(echo <word>)`, and the loop starts it again.
- fzf actions and the main loop share state through files in `$dir` (a temp folder):
  `running`, `exited`, `layout`, `rename`, `new-name`. Prefer files over passing names
  through fzf actions, as names can contain anything (spaces, quotes, `$(...)`, `-`).
- `$state/history` keeps the last used order and the folder of each session.
- `$state/open-<session>` marks an open switcher, so that a second keypress moves the
  selection instead of opening another one.

## Conventions

- Bash, `set -euo pipefail`. Formatted with `shfmt --indent 2 --case-indent`, clean
  under `shellcheck`.
- Functions that return text set `REPLY` instead of using `$(...)`, to avoid starting
  processes for every row or keypress.
- Use `zj <session> <action...>` to talk to other sessions (it has a timeout). Pass
  names with `--session=` or after `--`, since a name can start with `-`.
- Comments are short, plain sentences explaining why, not what.
- Every user visible feature gets a test in `tests/run` and a line in the README.

## Checks

```sh
nix develop               # everything the tests need
tests/run                 # all test groups, in parallel
KEEP=1 tests/run rename   # one group, printing the screen on failure
nix flake check           # shellcheck, shfmt and the package build
```

## Versioning

Semantic versioning. The version lives in `package.nix`. Bump the minor version for new
features, the patch version for fixes, add an entry to `CHANGELOG.md`, and tag releases
as `vX.Y.Z`.
