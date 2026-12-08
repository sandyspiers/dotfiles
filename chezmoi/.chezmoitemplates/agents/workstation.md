{{ if get . "workstation" }}
# This machine

## Dotfiles

Managed by chezmoi, source in `~/.local/share/chezmoi`. Edit the source, never the target in
`$HOME`, then `chezmoi apply <target>`. These instructions are generated from there too:
`chezmoi/.chezmoitemplates/agents/` (`general.md` for every machine, `workstation.md` for
machines like this one) is rendered to `~/.claude/CLAUDE.md`, `~/.claude-work/CLAUDE.md` and
`~/.copilot/copilot-instructions.md`.

## Shell

Interactive shell is nushell (`nu`), including in herdr panes; scripts run by other tools use
POSIX sh or bash.

## herdr

herdr is the terminal workspace manager used instead of tmux for agent work.
To drive it from a shell, load its skill first: `herdr --skill`. Never run bare `herdr`
(it opens the TUI).

Preferred workflow:

- **One workspace per project**, labelled after the git root: `herdr-project` (alias `h`,
  `h <zoxide query>`, or `M-f p` to pick). Reuse an existing workspace; don't make duplicates.
- **Parallel agents on the same repo get their own git worktree** (`herdr worktree`, `M-; N`),
  not a second agent in the same checkout.
- **Name agent panes** after their task (`herdr agent rename`, `M-; P`) so the sidebar reads well.
- Agents are sorted neediest-first; the user jumps with `M-a` to whichever agent is blocked.
  When waiting on the user, stop and ask rather than spin.
- **Remote machines** are saved SSH machines (`herdr machine add <ssh-host>`), shown in the
  same sidebar. Target them with `herdr --machine <label> ...`. Only add, remove or reconnect
  machines when asked; SSH auth is the user's to complete.

Config: `chezmoi/dot_config/herdr/config.toml` (apply, then `herdr server reload-config`).
Keybind sheet: `~/.config/keybinds/herdr.md`; keep it in step with any keybinding change.

## Claude accounts

Two accounts, one config dir each (`CLAUDE_CONFIG_DIR` holds login, settings, history, memory):

| Shell | Account | Config dir |
|-------|---------|------------|
| `cl` | personal (default) | `~/.claude` |
| `clw` | work | `~/.claude-work` |

- Which one am I? `CLAUDE_CONFIG_DIR` set to `~/.claude-work` means work; unset means personal.
- Sessions, `--resume` ids, memory and project history are per account and not shared.
  A session id from one account cannot be resumed from the other.
- herdr starts and resumes agents as plain `claude`, so anything herdr launches itself
  (`herdr agent start`, resuming a session) uses the personal account. To run a work agent,
  type `clw` in a pane. A herdr resume of a work session may land on the wrong account:
  if so, resume it with `clw --resume <id>` instead. (A wrapper to fix this is planned.)
- Settings and hooks are per account: a change to `~/.claude/settings.json` or `hooks/`
  must be repeated in `~/.claude-work` (both have `hooks/herdr-agent-state.sh`).
{{ end -}}
