# rex.kak - Kakoune windowing module for the Rex terminal multiplexer

provide-module rex %{

# Only load when Kakoune itself was started inside a Rex terminal
evaluate-commands %sh{
    [ -n "$REX_SESSION" ] || echo 'fail rex not detected'
}

# Run a rex subcommand that creates a new block/window running the given program.
# Anchors on the *client's* block so splits appear beside the kak client that requested
# the split.
define-command rex-terminal-impl -hidden -params 2.. %{
    nop %sh{
        sub="$1"; shift
        export REX_SERVER="${kak_client_env_REX_SERVER:-$REX_SERVER}"
        block="${kak_client_env_REX_BLOCK}"
        case "$sub" in
            split-*)
                dir="${sub#split-}"
                rex split --split="$dir" ${block:+-b "$block"} \
                    -c "$PWD" --shell=none -- "$@" ;;
            window)
                rex window new -s "${kak_client_env_REX_SESSION}" \
                    -c "$PWD" --shell=none -- "$@" ;;
        esac </dev/null >/dev/null 2>&1 &
    }
}

define-command rex-terminal-vertical -params 1.. -docstring '
rex-terminal-vertical <program> [<arguments>]: open a new block below the client' %{
    rex-terminal-impl split-below %arg{@}
}

define-command rex-terminal-horizontal -params 1.. -docstring '
rex-terminal-horizontal <program> [<arguments>]: open a new block right of the client' %{
    rex-terminal-impl split-right %arg{@}
}

define-command rex-terminal-window -params 1.. -docstring '
rex-terminal-window <program> [<arguments>]: open a new Rex window (tab)' %{
    rex-terminal-impl window %arg{@}
}

define-command rex-focus -params ..1 -docstring '
rex-focus [<client>]: focus the Rex block holding the given (or current) client' %{
    evaluate-commands %sh{
        if [ $# -eq 1 ]; then
            printf "evaluate-commands -client '%s' focus" "$1"
        else
            export REX_SERVER="${kak_client_env_REX_SERVER:-$REX_SERVER}"
            rex block focus "${kak_client_env_REX_BLOCK}" </dev/null >/dev/null 2>&1 &
        fi
    }
}

alias global terminal            rex-terminal-vertical
alias global terminal-vertical   rex-terminal-vertical
alias global terminal-horizontal rex-terminal-horizontal
alias global terminal-window     rex-terminal-window
alias global terminal-tab        rex-terminal-window
alias global focus               rex-focus

}
