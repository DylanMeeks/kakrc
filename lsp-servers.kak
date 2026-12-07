# ─────────────────────────
# Language servers
# ─────────────────────────
hook global BufCreate .*/Makefile\.am %{ set-option buffer filetype makefile }

hook -group lsp-user global BufSetOption filetype=makefile %{
    set-option buffer lsp_language_id make
    set-option buffer lsp_servers %{
        [autotools-language-server]
        root_globs = ["configure.ac", "Makefile.am", "Makefile", "*.mk", ".git"]
    }
}

hook -group lsp-user global BufSetOption filetype=sh %{
    set-option buffer lsp_servers %{
        [bash-language-server]
        root_globs = [".git", ".hg"]
        args = ["start"]
    }
}

hook -group lsp-user global BufSetOption filetype=(?:c|cpp|objc) %{
    set-option buffer lsp_servers %{
        [clangd]
        args = [
            "--background-index",
            "--clang-tidy",
            "--log=error",
            "--query-driver=**",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--header-insertion=iwyu",
        ]
        root_globs = [".clangd", ".clang-tidy", ".clang-format", "compile_commands.json", "compile_flags.txt", "configure.ac", ".git"]
    }
}

hook -group lsp-user global BufSetOption filetype=lua %{
    set-option buffer lsp_servers %{
        [emmylua_ls]
        root_globs = [".luarc.json", ".emmyrc.json", ".luacheckrc", ".git"]
    }
}

hook -group lsp-user global BufSetOption filetype=markdown %{
    set-option buffer lsp_servers %{
        [marksman]
        root_globs = [".marksman.toml", ".git"]
        args = ["server"]
    }
}

hook -group lsp-user global BufSetOption filetype=nix %{
    set-option buffer lsp_servers %{
        [nixd]
        root_globs = ["flake.nix", ".nixd.json", ".git"]
    }
}

hook -group lsp-user global BufSetOption filetype=python %{
    set-option buffer lsp_servers %{
        [ruff]
        root_globs = ["pyproject.toml", "ruff.toml", ".ruff.toml", ".git"]
        args = ["server"]
        [ty]
        root_globs = ["ty.toml", "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git"]
        args = ["server"]
    }
}

hook -group lsp-user global BufSetOption filetype=toml %{
    set-option buffer lsp_servers %{
        [tombi]
        root_globs = ["tombi.toml", "pyproject.toml", ".git"]
        args = ["lsp"]
    }
}

hook -group lsp-user global BufSetOption filetype=zig %{
    set-option buffer lsp_servers %{
        [zls]
        root_globs = ["zls.json", "build.zig", ".git"]
        settings_section = "zls"
        [zls.settings.zls]
        enable_build_on_save = true
        semantic_tokens = "partial"
    }
}

hook -group lsp-user global BufSetOption filetype=typst %{
    set-option buffer lsp_servers %{
        [tinymist]
        root_globs = [".git"]
        args = ["lsp"]
        settings_section = "_"
        [tinymist.settings._]
        formatterMode = "typstyle"
        exportPdf = "onType"
        semanticTokens = "disable"
    }
    set-option -add buffer lsp_servers "formatterPrintWidth = %opt{autowrap_column}"
}

hook -group lsp-user global BufSetOption filetype=rust %{
    set-option buffer lsp_servers %{
        [rust-analyzer]
        root_globs = ["Cargo.toml", "rust-project.json", ".git"]
        single_instance = true
        [rust-analyzer.experimental]
        commands.commands = ["rust-analyzer.runSingle"]
        hoverActions = true
        [rust-analyzer.settings.rust-analyzer]
        check.command = "clippy"
        lens.enable = true
        lens.implementations.enable = true
        lens.references.adt.enable = true
        lens.references.enumVariant.enable = true
        lens.references.method.enable = true
        lens.references.trait.enable = true
        lens.run.enable = true
    }
}

hook -group lsp-user global BufSetOption filetype=go %{
    set-option buffer lsp_servers %{
        [gopls]
        root_globs = ["go.work", "go.mod", ".git"]
        settings_section = "gopls"
        [gopls.settings.gopls]
        hints.assignVariableTypes = true
        hints.compositeLiteralFields = true
        hints.compositeLiteralTypes = true
        hints.constantValues = true
        hints.functionTypeParameters = true
        hints.parameterNames = true
        hints.rangeVariableTypes = true
        staticcheck = true
        gofumpt = true
        semanticTokens = true
    }
}
