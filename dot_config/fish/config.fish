source /usr/share/cachyos-fish-config/cachyos-config.fish

function fish_greeting
    if test "$TERM_PROGRAM" = vscode
        fastfetch --config ~/.config/fastfetch/vscode.jsonc
    else
        fastfetch
    end
end

starship init fish | source
atuin init fish | source

# ─── Zoxide (replaces cd) ───
zoxide init fish | source
# This automatically gives you:
#   z foo      → jump to best match for "foo"
#   zi foo     → interactive selection with fzf
# If you want cd itself to use zoxide:
alias cd='z'

# ─── eza (replaces ls) ───
alias ls='eza --icons --group-directories-first'
alias ll='eza --icons --group-directories-first -la --git'
alias lt='eza --icons --group-directories-first --tree --level=2'
alias la='eza --icons --group-directories-first -a'
alias tree='eza --tree --icons --git-ignore'
alias Tree='eza --tree --icons'

# ─── bat (replaces cat) ───
alias cat='bat --paging=never'
# Keep real cat available when you need raw output:
alias rcat='/usr/bin/cat'

# ─── fd (replaces find) ───
alias find='fd'

# ─── ripgrep ───
alias grep='rg'

# ─── fzf ───
fzf --fish | source
export PATH="$HOME/.local/bin:$PATH"

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"
