# Claude Code, one config dir per account (CLAUDE_CONFIG_DIR holds login, settings, history)
# cl  -> default account, ~/.claude
# clw -> second account, ~/.claude-work (run `/login` once on first use)
alias cl = claude
def --wrapped clw [...args] {
    with-env { CLAUDE_CONFIG_DIR: ($env.HOME | path join .claude-work) } { ^claude ...$args }
}
