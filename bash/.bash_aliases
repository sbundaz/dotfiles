alias cl='clear'

if ls --version >/dev/null 2>&1; then
    alias ls='ls --color=auto --time-style=long-iso'
else
    alias ls='ls -G'
fi

# --- Custom manual ---
# `cman --<topic>` opens ~/.cman/<topic>.md in less. ~/.cman is a symlink to
# docs/cman, created by bootstrap.sh.
cman() {
    local docs_dir="$HOME/.cman" page topic
    topic="${1#--}"
    page="$docs_dir/$topic.md"

    if [ $# -ne 1 ] || [ ! -f "$page" ]; then
        echo "Usage: cman --<topic>" >&2
        echo "Available topics:" >&2
        for page in "$docs_dir"/*.md; do
            page="${page##*/}"
            echo "  --${page%.md}" >&2
        done
        return 1
    fi

    less -i "$page"
}
