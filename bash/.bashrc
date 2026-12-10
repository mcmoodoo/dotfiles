# Interactive Bash configuration.
[[ $- == *i* ]] || return

HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend checkwinsize

PS1='[\u@\h \W]\$ '
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias l='ls -l'
alias ll='ls -al'
if command -v eza >/dev/null 2>&1; then
    alias l='eza -l'
    alias ll='eza -al'
fi

# Preserve user-installed executables without hardcoded usernames.
export BUN_INSTALL="${BUN_INSTALL:-$HOME/.bun}"
for _dir in "$HOME/.local/bin" "$HOME/.cargo/bin" "$BUN_INSTALL/bin"; do
    if [[ -d $_dir && ":$PATH:" != *":$_dir:"* ]]; then
        export PATH="$_dir:$PATH"
    fi
done
unset _dir

command -v zellij >/dev/null 2>&1 && alias z='zellij'
command -v yazi >/dev/null 2>&1 && alias y='yazi'
command -v lazygit >/dev/null 2>&1 && alias lg='lazygit'
command -v nvim >/dev/null 2>&1 && export EDITOR=nvim
[[ -t 0 ]] && export GPG_TTY="$(tty)"
set -o vi

if [[ -r /usr/share/bash-completion/bash_completion ]]; then
    source /usr/share/bash-completion/bash_completion
fi

if command -v fzf >/dev/null 2>&1; then
    eval "$(fzf --bash)"
fi
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init bash --cmd j)"
fi
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init bash)"
fi

timer() {
    local seconds=0
    while true; do
        clear
        printf 'Elapsed: %s seconds\n' "$seconds"
        sleep 1
        ((seconds++))
    done
}

[[ ! -r "$HOME/.bash_aliases" ]] || source "$HOME/.bash_aliases"

# ROCm interactive PATH (also for non-login terminals)
if [[ -d /opt/rocm/bin && ":$PATH:" != *":/opt/rocm/bin:"* ]]; then
    export ROCM_PATH=/opt/rocm
    export PATH="$PATH:/opt/rocm/bin"
fi
