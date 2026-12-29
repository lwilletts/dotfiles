bindboth() {
    bindkey -M viins "$@"
    bindkey -M vicmd "$@"
}

zle -N edit-command-line
bindkey -M vicmd v edit-command-line
autoload -U edit-command-line

# Insert Key
bindboth "^[[2~" overwrite-mode
# Delete Key
bindboth "^[3~" delete-char
bindboth "^[[3~" delete-char
# Home Key
bindboth "^[[7~" beginning-of-line
bindboth "^[[1~" beginning-of-line
bindboth "^[[H"  beginning-of-line
bindboth "^[OH"  beginning-of-line
# End key
bindboth "^[[8~" end-of-line
bindboth "^[[4~" end-of-line
bindboth "^[[F"  end-of-line
bindboth "^[OF"  end-of-line

# C-p && C-n | Search History by what's typed so far
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindboth "^P" up-line-or-beginning-search
bindboth "^N" down-line-or-beginning-search

# text objects, such as ci" and da(
autoload -Uz select-quoted select-bracketed
zle -N select-quoted
zle -N select-bracketed
for m in viopp visual; do
    for c in {a,i}{\',\",\`}; do
        bindkey -M $m -- $c select-quoted
    done
    for c in {a,i}${(s..)^:-'()[]{}<>bB'}; do
        bindkey -M $m -- $c select-bracketed
    done
done
unset m c

# Shift-Tab Previous Entry
bindboth '^[[Z' reverse-menu-complete
# Arrow Keys along with highlight
zstyle ':completion:*' menu select

# Ctrl-Backspace
bindboth '^h' backward-kill-word

cdParentKey() {
    pushd ..
    zle reset-prompt
}

zle -N cdParentKey
bindboth "^k" cdParentKey

clearLS() {
    chpwd
    zle redisplay
}

zle -N clearLS
bindboth "^l" clearLS
