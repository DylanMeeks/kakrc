# System clipboard handling
# The backend is picked each time from the client's environment
# ($kak_client_env_*)
declare-option -hidden str clipboard_backend
declare-option -hidden str clipboard_env

define-command -hidden clipboard-detect %{
    evaluate-commands %sh{
        if [ -n "$kak_client_env_SSH_TTY" ]; then
            backend=osc52
        elif [ -n "$kak_client_env_WAYLAND_DISPLAY" ]; then
            backend=wayland
            env="WAYLAND_DISPLAY=$kak_client_env_WAYLAND_DISPLAY"
            [ -n "$kak_client_env_XDG_RUNTIME_DIR" ] && env="$env XDG_RUNTIME_DIR=$kak_client_env_XDG_RUNTIME_DIR"
        elif [ -n "$kak_client_env_DISPLAY" ]; then
            backend=x11
            env="DISPLAY=$kak_client_env_DISPLAY"
        elif [ "$(uname)" = Darwin ]; then
            backend=macos
        else
            echo "fail 'clipboard: no display found for this client'"
            exit
        fi
        printf "set-option window clipboard_backend %s\n" "$backend"
        printf "set-option window clipboard_env '%s'\n" "$env"
    }
}

define-command -hidden clipboard-copy-text -params 1.. %{
    clipboard-detect
    nop %sh{
        text="$*"
        case "$kak_opt_clipboard_backend" in
            osc52)
                tty=/proc/$kak_client_pid/fd/0
                [ -w "$tty" ] || tty=/dev/tty
                printf '\033]52;c;%s\a' "$(printf '%s' "$text" | base64 | tr -d '\n')" > "$tty" ;;
            wayland) printf '%s' "$text" | env $kak_opt_clipboard_env wl-copy  > /dev/null 2>&1 ;;
            x11)     printf '%s' "$text" | env $kak_opt_clipboard_env xsel -ib > /dev/null 2>&1 ;;
            macos)   printf '%s' "$text" | pbcopy ;;
        esac
    }
}

define-command clipboard-copy -docstring 'copy the main selection to the system clipboard' %{
    clipboard-copy-text %val{selection}
    echo -markup "{Information}copied selection to %opt{clipboard_backend} clipboard"
}

define-command clipboard-paste -params 1 -docstring %{
    clipboard-paste <keys>: run the clipboard paste command through the given
    shell key: <a-!> (insert after), ! (insert before) or | (replace)
} %{
    clipboard-detect
    evaluate-commands %sh{
        case "$kak_opt_clipboard_backend" in
            osc52)   echo "fail 'clipboard: paste over SSH is not supported, use your terminal''s paste'"; exit ;;
            wayland) cmd="env $kak_opt_clipboard_env wl-paste --no-newline" ;;
            x11)     cmd="env $kak_opt_clipboard_env xsel -ob" ;;
            macos)   cmd="pbpaste" ;;
        esac
        printf "execute-keys '%s%s<ret>'\n" "$1" "$cmd"
    }
}

define-command echo-to-clipboard -params .. -docstring 'copy the arguments to the system clipboard' %{
    clipboard-copy-text %arg{@}
}

map global user y ':clipboard-copy<ret>'       -docstring 'yank to clipboard'
map global user p ':clipboard-paste <lt>a-!><ret>' -docstring 'paste (after) from clipboard'
map global user P ':clipboard-paste !<ret>'    -docstring 'paste (before) from clipboard'
map global user R ':clipboard-paste |<ret>'    -docstring 'replace from clipboard'
