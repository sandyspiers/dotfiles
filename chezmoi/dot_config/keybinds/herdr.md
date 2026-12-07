# herdr

- Everyday actions are `Alt+key`, no prefix. **Right hand moves, left hand acts.**
- herdr's terms: **space** = tmux session (a project or worktree), **tab** = tmux window.
- Differs from tmux: `M-n` `M-p` `M-J` `M-K` `M-g` `M-t` `M-I` `M-O`. Resize with the mouse or `M-; r`.

## Move

```
agents   M-n / M-p      next / previous
spaces   M-J / M-K      down / up the sidebar
panes    M-h M-j M-k M-l
tabs     M-i / M-o      previous / next   (M-I / M-O move the tab)
```

| Key | Jump to | Key | Jump to |
|-----|---------|-----|---------|
| `M-a` | Agent needing you | `M-1`…`M-9` | Agent N (neediest first) |
| `M-; 1`…`9` | Tab N | | |

## Pick

| Key | Picks |
|-----|-------|
| `M-g` | Agents and terminals: `/` search (names, tabs, spaces, branches, paths); `b` `w` `i` `d` blocked / working / idle / done, `a` all |
| `M-w` | Spaces: `j`/`k` space, `J`/`K` `h`/`l` pane, `Enter` go, `Esc` leave |
| `M-t` | Worktrees of this repo (open ones focus, closed ones reopen) |
| `M-f p` | Projects (`herdr-project`; from a shell: `h`, `h vesopt`) |

## Act

| Key | Action | Key | Action |
|-----|--------|-----|--------|
| `M-s` | Split below | `M-v` | Split right |
| `M-x` | Close pane | `M-z` | Zoom pane |
| `M-c` | New tab | `M-q` | Close tab |
| `M-r` | Rename tab | `M-/` | Copy mode |
| `M-d` | Detach (`herdr` reattaches) | `M-b` | Toggle sidebar |

## Manage (`M-;`, then key): lowercase space, uppercase worktree

| Key | Action | Key | Action |
|-----|--------|-----|--------|
| `n` | New space | `N` | New worktree (asks for branch) |
| `x` | Close space (asks) | `X` | Remove worktree (asks; keeps branch) |
| `$` | Rename space | `P` | Rename pane (name the agent) |
| `r` | Resize mode (then `hjkl`) | `e` | Scrollback in `$EDITOR` |
| `R` | Reload config | `?` | All keys |
| `,` | Settings | | |

## Tools (`M-f`, then key)

| Key | Opens | Key | Opens |
|-----|-------|-----|-------|
| `g` | lazygit | `b` | btop |
| `y` | yazi | `t` | fzf-tail |
| `s` | Shell | `k` | Keybind sheets (glow) |
| `p` | Project picker | | |

`M-;` and `M-f` are herdr's one prefix mode, so either works for both tables.

## Not in herdr

- Swap / break / join pane, cycle layout: use the mouse (drag borders and tabs).
