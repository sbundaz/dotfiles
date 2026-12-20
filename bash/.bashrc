# ~/.bashrc: executed by bash(1) for interactive non-login shells.
# Shared between Linux and macOS: platform-specific parts are detected at runtime.

# --- Environment ---
# Variables and file creation mask applied to every shell, interactive or not.
export LFS=/mnt/lfs
umask 022

# --- Interactive shell guard ---
# Stop here when the shell is not interactive, so scripts and scp are not affected.
case $- in
    *i*) ;;
      *) return;;
esac

# --- History ---
# Skip duplicate commands and commands starting with a space, append to the
# history file instead of overwriting it, and keep a short in-memory history.
# The HSTR block below overrides the sizes with larger values.
HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000

# --- Shell options ---
# Update LINES and COLUMNS after each command when the window is resized.
shopt -s checkwinsize
# Uncomment to let "**" match files and directories recursively.
#shopt -s globstar

# --- Debian helpers ---
# Make less handle non-text files (lesspipe) and detect the chroot name used by the prompt.
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# --- Prompt ---
# Choose between a colored and a plain prompt, depending on terminal support.
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# Uncomment to force a colored prompt when the terminal supports it.
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
        color_prompt=yes
    else
        color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# --- Terminal title ---
# Show user@host:dir in the title bar of xterm-compatible terminals.
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# --- Colors and ls aliases ---
# Enable colored output for ls and grep when GNU dircolors is available (Linux).
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# Uncomment to colorize GCC warnings and errors.
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# Shortcuts for common ls options.
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Desktop notification for long running commands (Linux, needs notify-send).
# Usage: sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# --- Custom aliases ---
# Load personal aliases kept in a separate file (see bash/.bash_aliases in this repository).
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# --- Bash completion (Linux) ---
# Load the system bash-completion framework when it is installed.
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# --- Git completion (macOS) ---
# Load git completion from Command Line Tools or Homebrew, whichever is found first.
if [ "$(uname -s)" = "Darwin" ]; then
    for git_completion in \
        /Library/Developer/CommandLineTools/usr/share/git-core/git-completion.bash \
        /opt/homebrew/etc/bash_completion.d/git-completion.bash \
        /usr/local/etc/bash_completion.d/git-completion.bash; do
        if [ -f "$git_completion" ]; then
            source "$git_completion"
            break
        fi
    done
    unset git_completion
fi

# --- HSTR (history search) ---
# Replace Ctrl-R with hstr, a searchable history browser, and enlarge the history.
# Also share history between open terminals by syncing it before every prompt.
alias hh=hstr
export HSTR_CONFIG=hicolor
shopt -s histappend
export HISTCONTROL=ignorespace
export HISTFILESIZE=10000
export HISTSIZE=${HISTFILESIZE}
export PROMPT_COMMAND="history -a; history -n; ${PROMPT_COMMAND}"
function hstrnotiocsti {
    { READLINE_LINE="$( { </dev/tty hstr ${READLINE_LINE}; } 2>&1 1>&3 3>&- )"; } 3>&1;
    READLINE_POINT=${#READLINE_LINE}
}
if [[ $- =~ .*i.* ]]; then bind -x '"\C-r": "hstrnotiocsti"'; fi
export HSTR_TIOCSTI=n

# --- Git prompt ---
# Find git-prompt.sh on Debian, Command Line Tools or Homebrew and, if found,
# show branch and repository state (dirty, stash, untracked, upstream) in the prompt.
for git_prompt_script in \
    /usr/lib/git-core/git-sh-prompt \
    /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh \
    /opt/homebrew/etc/bash_completion.d/git-prompt.sh \
    /usr/local/etc/bash_completion.d/git-prompt.sh; do
    [ -f "$git_prompt_script" ] && break
    git_prompt_script=
done

if [ -n "$git_prompt_script" ]; then
    source "$git_prompt_script"
    export GIT_PS1_SHOWDIRTYSTATE=1
    export GIT_PS1_SHOWSTASHSTATE=1
    export GIT_PS1_SHOWUNTRACKEDFILES=1
    export GIT_PS1_SHOWUPSTREAM="auto"
    export GIT_PS1_SHOWCOLORHINTS=1

    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[33m\]$(__git_ps1 " (%s)")\[\033[00m\]\$ '
fi
unset git_prompt_script

# --- Welcome message ---
# Greet the user and print the current date when a shell starts.
echo -e "\033[1;32mWelcome $USER!\033[0m"
echo -e "Today is \033[1;34m$(date '+%A, %B %d, %Y - %H:%M')\033[0m"

# --- Node (nvm) ---
# Load nvm and its bash completion when nvm is installed.
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# --- PATH ---
# Add user-local binaries and pixi, when installed, ahead of the system ones.
export PATH="$HOME/.local/bin:$PATH"
[ -d "$HOME/.pixi/bin" ] && export PATH="$HOME/.pixi/bin:$PATH"
