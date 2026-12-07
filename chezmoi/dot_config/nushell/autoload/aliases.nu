# Generic one-liners; tool-specific aliases live in that tool's file
alias v = nvim
alias ex = exit
alias l = ls -a
alias cm = chezmoi
alias cma = chezmoi apply
alias x = xdg-open
alias lg = lazygit
alias t = tmux-project  # one session per project; ~/.local/bin/tmux-project
alias h = herdr-project  # one herdr space per project; ~/.local/bin/herdr-project
alias g = git  # git aliases live in ~/.gitconfig
alias md = glow
alias t2 = tree -L 2
def pr [] { ps | where status =~ Running | sort-by cpu }

# Pick a running tmux session from outside tmux, via a throwaway picker session
# that tmux destroys once you switch away (on cancel, detach with M-d)
def ts [] {
    let name = 'session_picker'
    ^tmux new -s $name ';' set destroy-unattached on ';' choose-tree -Zs -f $"#{!=:#{session_name},($name)}"
}
