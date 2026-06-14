#!/usr/bin/env bash
#
# webopen / wi — Bash tab-completion
#
# Source this file in your ~/.bashrc:
#   source /path/to/completions/webopen.bash
#

_webopen_completions() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    local prev="${COMP_WORDS[COMP_CWORD-1]}"
    local subcmd="${COMP_WORDS[1]}"

    # Handle global options: --browser consumes next arg
    if [[ "$prev" == "--browser" || "$prev" == "-b" ]]; then
        local browsers
        browsers=$(compgen -c -- "$cur" 2>/dev/null)
        COMPREPLY=($(compgen -W "$browsers" -- "$cur"))
        return 0
    fi

    # First argument: subcommand
    if [[ $COMP_CWORD -eq 1 ]] && [[ "$cur" != -* ]]; then
        COMPREPLY=($(compgen -W "add rm list import export tui help" -- "$cur"))
        return 0
    fi

    # Load bookmark keys from file
    local bookmark_keys
    bookmark_keys=$(awk -F'|' '{print $1}' "${WEBOPEN_BOOKMARKS:-$HOME/.config/webopen/bookmarks.txt}" 2>/dev/null | tr '\n' ' ')

    # Complete bookmark keys for `rm`
    if [[ "$subcmd" == "rm" ]]; then
        COMPREPLY=($(compgen -W "$bookmark_keys" -- "$cur"))
        return 0
    fi

    # Complete bookmark keys when no subcommand is given (direct open)
    if [[ "$subcmd" != "add" && "$subcmd" != "list" && \
          "$subcmd" != "import" && "$subcmd" != "export" && \
          "$subcmd" != "tui" && "$subcmd" != "help" ]]; then
        COMPREPLY=($(compgen -W "$bookmark_keys" -- "$cur"))
        return 0
    fi

    # Complete file paths for `import`
    if [[ "$subcmd" == "import" ]]; then
        COMPREPLY=($(compgen -f -- "$cur"))
        return 0
    fi

    # Complete output formats for `export`
    if [[ "$subcmd" == "export" ]]; then
        COMPREPLY=($(compgen -W "--json --md --txt" -- "$cur"))
        return 0
    fi
}

complete -F _webopen_completions webopen
complete -F _webopen_completions wi
