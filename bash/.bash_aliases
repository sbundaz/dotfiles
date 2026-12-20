alias cl='clear'

if ls --version >/dev/null 2>&1; then
    alias ls='ls --color=auto --time-style=long-iso'
else
    alias ls='ls -G'
fi
