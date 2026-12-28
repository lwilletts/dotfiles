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
