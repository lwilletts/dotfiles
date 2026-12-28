chpwd() {
    [[ -t 1 ]] || return
    local -a entries=(*(N))

    clear

    if (( ! $#entries )); then
        print -P '%F{magenta}Empty directory!%f\n'
    elif (( $#entries <= 20 )); then
        ls -F --color=auto
        print
    else
        ls -dF --color=auto -- $entries[1,20]
        print -P '%F{yellow}...%f\n'
    fi
}

# rebuild the completion cache
recomp() {
    command rm -f ~/.zcompdump
    rehash
    autoload -Uz compinit
    compinit
    print "${#_comps} completions loaded"
}

zshrc() {
    $EDITOR $(fd . ~/.zsh -t f --exact-depth 1)

    . ~/.zshrc
}

processes() {
    ps xgf "$@" | sed '1d; s/--type.*//' | \
        cut -c1-$(stty size < /dev/tty | cut -d\  -f 2)
}
