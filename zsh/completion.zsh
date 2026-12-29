# custom completions, must be set before compinit
fpath=($HOME/.zsh/completions $fpath)

# turn autocompletion on
autoload -Uz compinit

fresh=(~/.zcompdump(Nmh-24))
if (( $#fresh )); then
    compinit -C
else
    compinit
    touch ~/.zcompdump
fi
unset fresh

# superglobs
setopt extendedglob
unsetopt caseglob

# match regardless of case, and partial words around . _ and -
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}' 'm:{a-zA-Z}={A-Za-z} r:|[._-]=* r:|=*'

# colour matches like ls
zstyle -e ':completion:*' list-colors 'reply=(${(s.:.)LS_COLORS})'
