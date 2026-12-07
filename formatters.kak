# ─────────────────────────
# Formatters
# Uses kakoune's built-in rc/tools/format.kak. Filetypes without a formatcmd
# (lua, go, typst) fall back to the language server.
# ─────────────────────────
hook -group format-user global BufSetOption filetype=(?:c|cpp|objc) %{
    set-option buffer formatcmd "clang-format --assume-filename='%val{buffile}'"
}
hook -group format-user global BufSetOption filetype=python %{
    set-option buffer formatcmd "black --quiet --stdin-filename '%val{buffile}' -"
}
hook -group format-user global BufSetOption filetype=rust %{
    set-option buffer formatcmd 'rustfmt --emit=stdout --edition 2024'
}
hook -group format-user global BufSetOption filetype=cmake %{
    set-option buffer formatcmd 'gersemi -'
}
hook -group format-user global BufSetOption filetype=toml %{
    set-option buffer formatcmd "tombi format --quiet - --stdin-filename '%val{buffile}'"
}
hook -group format-user global BufSetOption filetype=nix %{
    set-option buffer formatcmd 'nixfmt -'
}
hook -group format-user global BufSetOption filetype=zig %{
    set-option buffer formatcmd 'zig fmt --stdin'
}
hook -group format-user global BufSetOption filetype=markdown %{
    # pipefail so a failing mdformat doesn't wipe the buffer
    set-option buffer formatcmd "set -o pipefail; mdformat - | mdslw --stdin-filepath '%val{buffile}' | mdsf format --stdin --log-level error"
}
hook -group format-user global BufSetOption filetype=sh %{
    set-option buffer formatcmd "shfmt --filename '%val{buffile}'"
}
hook -group format-user global BufSetOption filetype=kdl %{
    set-option buffer formatcmd 'kdlfmt format -'
}

define-command format-auto -docstring 'format the buffer with formatcmd, falling back to the language server' %{
    evaluate-commands %sh{
        if [ -n "$kak_opt_formatcmd" ]; then
            echo format-buffer
        else
            echo lsp-formatting-sync
        fi
    }
}
map global user = ':format-auto<ret>' -docstring 'format buffer'
