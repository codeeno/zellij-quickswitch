# zellij-quickswitch

Switch between [zellij](https://zellij.dev) sessions like Alt Tab, with as few keypresses
as possible.

![The switcher with its list of sessions and a preview](docs/sessions.png)

## Features

- **Last used first:** `Ctrl Tab`, `Enter` goes back to the previous session. Pressing
  `Ctrl Tab` again moves on to the next one.
- **Live preview** of every tab in a session.
- **New sessions without questions:** type a name, press `Alt Enter`.
- **Projects:** opens the folders that [zoxide](https://github.com/ajeetdsouza/zoxide)
  knows as sessions.
- **Nothing in the background:** one Bash script around
  [fzf](https://github.com/junegunn/fzf), gone after each use.

## Requirements

- fzf
- jq
- zoxide

Tested with zellij 0.46.0 to 0.46.2, fzf 0.75 to 0.77 and jq 1.8.2.

On macOS, also install a newer Bash than the one it comes with.

## Set up

### With git

```sh
git clone https://github.com/codeeno/zellij-quickswitch
cp zellij-quickswitch/zellij-quickswitch ~/.local/bin/
```

Any folder in your `PATH` works. To update, run `git pull` and copy it again.

### With Nix

Add the flake to your inputs:

```nix
inputs.zellij-quickswitch.url = "github:codeeno/zellij-quickswitch";
```

Then install the package, for example with Home Manager:

```nix
home.packages = [
  inputs.zellij-quickswitch.packages.${pkgs.stdenv.hostPlatform.system}.default
];
```

### Keybinds

Add this to `~/.config/zellij/config.kdl`. If it has a `keybinds` block already, put only the
`shared` part inside of it, as zellij ignores a second one. With `shared`, the keys also work
in locked mode.

```kdl
keybinds {
  shared {
    bind "Ctrl Tab" {
      Run "zellij-quickswitch" "next" {
        background true
      }
    }
    bind "Ctrl Shift Tab" {
      Run "zellij-quickswitch" "previous" {
        background true
      }
    }
  }
}
```

### Terminal

Many terminals use `Ctrl Tab` for their own tabs:

- **kitty**, in `kitty.conf`:

  ```conf
  map ctrl+tab no_op
  map ctrl+shift+tab no_op
  ```

- **Ghostty**, in `config`:

  ```conf
  keybind = ctrl+tab=unbind
  keybind = ctrl+shift+tab=unbind
  ```

- **Windows Terminal** uses `Ctrl Tab` and also `Alt Enter`. Remove both under Settings,
  Actions.

The terminal has to be able to tell `Ctrl Tab` from `Tab`, which needs the
[kitty keyboard protocol](https://sw.kovidgoyal.net/kitty/keyboard-protocol/) or something
similar. If yours cannot, bind another key such as `Alt s`.

## Usage

| Key | Sessions | Projects |
| --- | --- | --- |
| `Enter` | Switch to the session, or resurrect it | Open the project |
| `Alt Enter` | Create a session with exactly the typed name, or switch to it if it exists | |
| `Ctrl Tab`, `Tab`, `Down` | Next row | Next row |
| `Ctrl Shift Tab`, `Shift Tab`, `Up` | Previous row | Previous row |
| `Ctrl P` | Show the projects | Show the sessions |
| `Ctrl O` | Next layout for the new session | Next layout for the new session |
| `Ctrl R` | Rename a running session. `Enter` renames, `Esc` goes back | |
| `Ctrl X` twice | Kill a running session, delete an exited one | |
| `Esc` | Close | Close |

- `●` is a running session, `○` an exited one that can be resurrected.
- The layout is shown in brackets next to the search, but only if the next step would
  create a session. All layouts in the `layouts` folder of zellij are offered.
- A killed session keeps its tabs, panes and commands and can be resurrected. The
  programs running in it are ended, so save your work first.
- A renamed session keeps its place in the list. Zellij can only rename a running
  session, so resurrect an exited one first.
- The five last used exited sessions are listed.

![The list of projects](docs/projects.png)

## Options

Add them to the keybinds, after `next` and `previous`:

| Option | Meaning | Default |
| --- | --- | --- |
| `--layout <name>` | The layout for new sessions that is offered first | `default` |
| `--mode <mode>` | The input mode to return to when it closes | `normal` |

```kdl
Run "zellij-quickswitch" "next" "--layout" "development" {
  background true
}
```

**Input modes:** zellij is locked while the switcher is open, so that `Ctrl P` and
`Ctrl O` reach it. Zellij does not tell which mode was active before. If you usually work
in locked mode, use `--mode locked`. Your own binds that are active in locked mode still
win over the switcher.

**Colors** come from the theme in `FZF_DEFAULT_OPTS`, if it has one with hex colors:
`prompt` for the sessions and `header` for the projects and main branches. Otherwise the
colors of your terminal are used.

**With [zellij-autolock](https://github.com/fresh2dev/zellij-autolock)** and your own
`lock_regex`, add `zellij-quickswitch _p` to it. Otherwise autolock unlocks zellij while
the switcher is open.

## Development

`tests/run` runs the switcher in real zellij sessions, in tmux, with its own home folder.
Your own sessions are left alone. `nix develop` provides everything it needs, otherwise
install tmux, git and the requirements above.

```sh
tests/run                 # everything
KEEP=1 tests/run create   # one group, showing the screen when a test fails
nix flake check           # shellcheck and shfmt
```

## License

[MIT](LICENSE)
