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

# print the main wired device: the one with the best default route, or else
# the first with a cable connected
ethdev() {
    local dev
    for dev in $(ip route show default | grep -o 'dev [^ ]*' | cut -c 5-) \
        /sys/class/net/*(N:t); do
        [[ -e /sys/class/net/$dev/device ]] || continue
        [[ -e /sys/class/net/$dev/phy80211 ]] && continue
        [[ $(cat /sys/class/net/$dev/operstate) == up ]] || continue
        print $dev
        return
    done
    print -u2 'ethdev: no wired device connected'
    return 1
}
