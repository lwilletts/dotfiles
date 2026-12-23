# custom completions, must be set before compinit
fpath=($HOME/.zsh/completions $fpath)

# turn autocompletion on
autoload -Uz compinit
compinit

# superglobs
setopt extendedglob
unsetopt caseglob
