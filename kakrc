evaluate-commands %sh{
  # We're assuming the default bundle_path here...
  plugins="$kak_config/bundle"
  mkdir -p "$plugins"
  [ ! -e "$plugins/kak-bundle" ] && \
    git clone -q https://codeberg.org/jdugan6240/kak-bundle "$plugins/kak-bundle"
  printf "%s\n" "source '$plugins/kak-bundle/rc/kak-bundle.kak'"
}
bundle-noload kak-bundle https://codeberg.org/jdugan6240/kak-bundle

eval %sh{ kak-tree-sitter -dks --init $kak_session }

colorscheme gruber-darker

add-highlighter global/ number-lines -relative -hlcursor -separator "  " -cursor-separator " |"
add-highlighter global/ show-matching
add-highlighter global/ show-whitespaces -lf "" -spc "-" -nbsp "+" -tab ">" -tabpad " " -indent ">"
# add-highlighter global/ wrap -word -indent -width 80 -marker ">>"

hook global WinSetOption filetype=markdown|typst|text %{
    set window autowrap_column 80
    autowrap-enable
}

set-option global tabstop 4
set-option global indentwidth 4
set-option global scrolloff 8,3
set-option global ui_options terminal_assistant=none

source "%val{config}/lsp-servers.kak"
source "%val{config}/formatters.kak"
source "%val{config}/clipboard.kak"

# yazi's bulk rename file: drop the buffer once the client editing it closes
hook global BufOpenFile .*/bulk-rename-\d+ %{
    hook -always buffer ClientClose .* "delete-buffer! %val{hook_param}"
}

# ─────────────────────────
# Plugins
# ─────────────────────────
bundle kak-harpoon https://codeberg.org/raiguard/kak-harpoon.git %{
    harpoon-add-bindings
}

bundle kak-byline https://codeberg.org/ficd/byline.kak.git %{
    require-module byline
    map global normal x ": byline-drag-down<ret>"
    map global normal X ": byline-drag-up<ret>"
}

bundle pickers.kak https://codeberg.org/kmafeni04/pickers.kak.git %{
    set-option global grepcmd 'rg --column --with-filename --line-number --no-heading'
}
declare-user-mode pickers
map global user o        ':enter-user-mode pickers<ret>'  -docstring 'pickers mode'
map global pickers b     ':pickers-buffer<ret>'           -docstring 'Open fuzzy buffer picker'
map global pickers i     ':pickers-buffer-info<ret>'      -docstring 'Show currently open buffers'
map global pickers a     ':pickers-buffer-alternate<ret>' -docstring 'Switch to previously opened buffer'
map global pickers f     ':pickers-file<ret>'             -docstring 'Open fuzzy file picker in git root or current working directory'
map global pickers o     ':pickers-file-cbd<ret>'         -docstring "Open fuzzy file picker in current buffer's directory"
map global pickers g     ':pickers-grep<ret>'             -docstring "Open grep picker in git root"
map global pickers <a-g> ':pickers-grep-cbd<ret>'         -docstring "Open grep picker in buffer's directory"

hook global WinCreate \*pickers-grep\* %{
  map window normal <ret> ':pickers-grep-open<ret>'
  map window normal <a-ret> "%%s<ret>)" -docstring "Select all matched grep text"
  alias window write pickers-grep-write
  alias window w pickers-grep-write
}
hook global WinCreate \*pickers-file\* %{
  map window normal <ret> ':pickers-file-open<ret>'
}
hook global WinCreate \*pickers-buffer\* %{
  map window normal <ret> ':pickers-buffer-open<ret>'
}

bundle kak-lsp https://github.com/kakoune-lsp/kakoune-lsp %{
    try %{
        eval %sh{kak-lsp}
    }
    set-option global lsp_snippet_support false
    lsp-enable
}
bundle-install-hook kak-lsp %{
    nop %sh{
        plugins="$kak_config/bundle"
        cd "$plugins/kak-lsp"
        cargo install --locked --force --path .
    }
}
set-option global modelinefmt "%opt{lsp_modeline} %opt{modelinefmt}"
map global user l ':enter-user-mode lsp<ret>'      -docstring 'LSP mode'
map global goto d '<esc>:lsp-definition<ret>'      -docstring 'LSP definition'
map global goto r '<esc>:lsp-references<ret>'      -docstring 'LSP references'
map global goto y '<esc>:lsp-type-definition<ret>' -docstring 'LSP type definition'
# map global insert '<tab>' <a-;>:try lsp-snippets-select-next-placeholders catch %{ execute-keys -with-hooks <lt>tab> }<ret>' -docstring 'Select next snippet placeholder'
map global object a     '<a-;>lsp-object<ret>'                                         -docstring 'LSP any symbol'
map global object <a-a> '<a-;>lsp-object<ret>'                                         -docstring 'LSP any symbol'
map global object f     '<a-;>lsp-object Function Method<ret>'                         -docstring 'LSP function or method'
map global object t     '<a-;>lsp-object Class Interface Module Namespace Struct<ret>' -docstring 'LSP class or module'
map global object d     '<a-;>lsp-diagnostic-object error warning<ret>'                -docstring 'LSP errors and warnings'
map global object D     '<a-;>lsp-diagnostic-object error<ret>'                        -docstring 'LSP errors'

bundle fzf.kak 'https://github.com/andreyorst/fzf.kak' %{
    require-module fzf
    set-option global fzf_highlight_command "bat"
    require-module fzf-grep
    set-option global fzf_grep_command "rg"
    require-module fzf-file
    set-option global fzf_file_command "fd . --type f --follow"
    # set-option global fzf_file_command "fd . --no-ignore-vcs"
    map -docstring "fzf mode" global user f ": fzf-mode<ret>"
}

bundle kak-ansi 'https://github.com/eraserhd/kak-ansi.git' %{
    nop %sh{
        plugins="$kak_config/bundle"
        cd $plugins/kak-ansi
        make
    }
}

# ▏, ▍, █
set-option global git_diff_add_char "▏"
set-option global git_diff_mod_char "▏"
set-option global git_diff_del_char "_"
set-option global git_diff_top_char "‾"

bundle git-async.kak 'https://github.com/evannjohnson/git-async.kak' %{
    hook global -group git-gutter-setup BufCreate /.* %{
        add-highlighter buffer/git-diff flag-lines Default git_diff_flags
        try %{ git show-diff }

        hook buffer -group git-gutter-buffer FocusIn .* %{
            try %{ git-async update-diff }
        }
        hook buffer -group git-gutter-buffer BufReload .* %{
            try %{ git-async update-diff }
        }
        hook buffer -group git-gutter-buffer BufWritePost .* %{
            try %{ git-async update-diff }
        }
        hook buffer -group git-gutter-buffer NormalIdle .* %{
            try %{ git-async update-diff }
        }
    }
}
