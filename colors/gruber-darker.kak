##
## gruber-darker.kak
## Port of gruber-darker-theme.el for Kakoune
## With kak-tree-sitter support
##

evaluate-commands %sh{
    fg='rgb:e4e4ef'
    fg_1='rgb:f4f4ff'
    fg_2='rgb:f5f5f5'
    white='rgb:ffffff'
    black='rgb:000000'

    bg_1='rgb:101010'
    bg='rgb:181818'
    bg1='rgb:282828'
    bg2='rgb:453d41'
    bg3='rgb:484848'
    bg4='rgb:52494e'

    red_1='rgb:c73c3f'
    red='rgb:f43841'
    red1='rgb:ff4f58'

    green='rgb:73c936'
    yellow='rgb:ffdd33'
    brown='rgb:cc8c3c'
    quartz='rgb:95a99f'

    niagara_2='rgb:303540'
    niagara_1='rgb:565f73'
    niagara='rgb:96a6c8'

    wisteria='rgb:9e95c7'

    echo "
        ## ---------------------------------------------------------------------
        ## Builtin editor UI
        ## ---------------------------------------------------------------------

        face global Default ${fg},${bg}

        face global PrimarySelection ${fg},${bg3}
        face global SecondarySelection ${fg},${bg3}

        face global PrimaryCursor ${black},${yellow}+fg
        face global SecondaryCursor ${black},${yellow}+fg
        face global PrimaryCursorEol ${black},${yellow}+fg
        face global SecondaryCursorEol ${black},${yellow}+fg

        face global LineNumbers ${bg4},${bg}
        face global LineNumberCursor ${yellow},${bg}

        face global MenuForeground ${fg},${bg_1}
        face global MenuBackground ${fg},${bg1}
        face global MenuInfo ${brown}

        face global Information ${fg},${bg2}
        face global Error ${white},${red}
        face global DiagnosticError ${red1}
        face global DiagnosticWarning ${brown}
        face global DiagnosticHint ${green}
        face global DiagnosticInfo ${niagara}

        face global StatusLine ${white},${bg1}
        face global StatusLineMode ${yellow},${bg1}+b
        face global StatusLineInfo ${niagara},${bg1}
        face global StatusLineValue ${green},${bg1}
        face global StatusCursor ${black},${yellow}

        face global Prompt ${niagara},${bg}+b
        face global MatchingChar ${fg},${bg4}+b

        face global BufferPadding ${bg2},${bg}
        face global Whitespace ${bg1}+f

        ## Search / matching
        face global Search ${black},${fg_2}
        face global IncSearch ${black},${yellow}

        ## Selections and ranges
        face global Reference ${fg},${bg1}
        face global InlayHint ${bg4}

        ## Window separators / borders
        face global Window ${bg2},${bg}
        face global WindowSeparator ${bg2},${bg}

        ## Spell / lint style approximations
        face global Spell ${red}+u
        face global DiagnosticDeprecated ${brown}+s

        ## ---------------------------------------------------------------------
        ## Standard Kakoune code highlighting
        ## ---------------------------------------------------------------------

        face global value ${quartz}
        face global type ${quartz}
        face global variable ${fg_1}
        face global module ${green}
        face global function ${niagara}
        face global string ${green}
        face global keyword ${yellow}+b
        face global operator ${niagara}
        face global attribute ${brown}
        face global comment ${brown}
        face global documentation ${green}
        face global meta ${quartz}
        face global builtin ${yellow}+b

        ## Common extra captures
        face global constant ${quartz}
        face global number ${wisteria}
        face global boolean ${quartz}
        face global character ${green}
        face global symbol ${quartz}
        face global namespace ${green}
        face global class ${quartz}
        face global enum ${quartz}
        face global interface ${quartz}
        face global struct ${quartz}
        face global macro ${quartz}
        face global method ${niagara}
        face global property ${fg_1}
        face global field ${fg_1}
        face global parameter ${fg_1}
        face global label ${yellow}
        face global regex ${green}
        face global escape ${yellow}
        face global format_specifier ${yellow}

        ## ---------------------------------------------------------------------
        ## kak-tree-sitter highlighting
        ## ---------------------------------------------------------------------
        ##
        ## kak-tree-sitter uses faces named after tree-sitter captures with a
        ## ts_ prefix. Dots in captures become underscores.
        ##
        ## Examples:
        ##   @function        -> ts_function
        ##   @function.call   -> ts_function_call
        ##   @variable.member -> ts_variable_member
        ##

        face global ts_attribute ${brown}
        face global ts_boolean ${quartz}
        face global ts_character ${green}
        face global ts_character_special ${yellow}
        face global ts_comment ${brown}
        face global ts_comment_documentation ${green}
        face global ts_conditional ${yellow}+b
        face global ts_constant ${quartz}
        face global ts_constant_builtin ${yellow}+b
        face global ts_constant_macro ${quartz}
        face global ts_constructor ${quartz}
        face global ts_debug ${red1}
        face global ts_define ${yellow}+b
        face global ts_error ${red1}
        face global ts_exception ${yellow}+b
        face global ts_field ${fg_1}
        face global ts_float ${wisteria}
        face global ts_function ${niagara}
        face global ts_function_builtin ${yellow}+b
        face global ts_function_call ${niagara}
        face global ts_function_macro ${quartz}
        face global ts_include ${yellow}+b
        face global ts_keyword ${yellow}+b
        face global ts_keyword_conditional ${yellow}+b
        face global ts_keyword_coroutine ${yellow}+b
        face global ts_keyword_debug ${red1}
        face global ts_keyword_directive ${yellow}+b
        face global ts_keyword_exception ${yellow}+b
        face global ts_keyword_function ${yellow}+b
        face global ts_keyword_import ${yellow}+b
        face global ts_keyword_modifier ${yellow}+b
        face global ts_keyword_operator ${yellow}+b
        face global ts_keyword_repeat ${yellow}+b
        face global ts_keyword_return ${yellow}+b
        face global ts_label ${yellow}
        face global ts_macro ${quartz}
        face global ts_method ${niagara}
        face global ts_method_call ${niagara}
        face global ts_module ${green}
        face global ts_namespace ${green}
        face global ts_none ${fg}
        face global ts_number ${wisteria}
        face global ts_number_float ${wisteria}
        face global ts_operator ${niagara}
        face global ts_parameter ${fg_1}
        face global ts_property ${fg_1}
        face global ts_punctuation ${fg}
        face global ts_punctuation_bracket ${fg}
        face global ts_punctuation_delimiter ${fg}
        face global ts_punctuation_special ${yellow}
        face global ts_repeat ${yellow}+b
        face global ts_string ${green}
        face global ts_string_escape ${yellow}
        face global ts_string_regex ${green}
        face global ts_string_regexp ${green}
        face global ts_string_special ${green}
        face global ts_string_special_path ${green}
        face global ts_string_special_symbol ${quartz}
        face global ts_string_symbol ${quartz}
        face global ts_symbol ${quartz}
        face global ts_tag ${niagara}
        face global ts_tag_attribute ${brown}
        face global ts_tag_delimiter ${fg}
        face global ts_text ${fg}
        face global ts_text_danger ${red1}+b
        face global ts_text_emphasis ${fg}+i
        face global ts_text_environment ${brown}
        face global ts_text_environment_name ${yellow}
        face global ts_text_literal ${green}
        face global ts_text_math ${wisteria}
        face global ts_text_note ${niagara}+b
        face global ts_text_reference ${niagara}+u
        face global ts_text_strike ${fg}+s
        face global ts_text_strong ${fg}+b
        face global ts_text_title ${niagara}+b
        face global ts_text_todo ${yellow}+b
        face global ts_text_underline ${fg}+u
        face global ts_text_uri ${niagara}+u
        face global ts_text_warning ${brown}+b
        face global ts_type ${quartz}
        face global ts_type_builtin ${yellow}+b
        face global ts_type_definition ${quartz}
        face global ts_type_qualifier ${yellow}+b
        face global ts_variable ${fg_1}
        face global ts_variable_builtin ${yellow}+b
        face global ts_variable_member ${fg_1}
        face global ts_variable_parameter ${fg_1}

        ## ---------------------------------------------------------------------
        ## kak-tree-sitter semantic tokens / aliases
        ## ---------------------------------------------------------------------

        face global ts_class ${quartz}
        face global ts_enum ${quartz}
        face global ts_enum_member ${quartz}
        face global ts_interface ${quartz}
        face global ts_struct ${quartz}
        face global ts_type_parameter ${quartz}

        face global ts_deprecated ${brown}+s
        face global ts_unnecessary ${bg4}
        face global ts_modifier ${yellow}+b

        ## ---------------------------------------------------------------------
        ## Diffs
        ## ---------------------------------------------------------------------

        face global DiffAdd ${green}
        face global DiffDelete ${red1}
        face global DiffChange ${brown}
        face global DiffText ${yellow},${bg1}+b

        ## ---------------------------------------------------------------------
        ## Markup
        ## ---------------------------------------------------------------------

        face global title ${niagara}+b
        face global header ${niagara}+b
        face global mono ${green}
        face global block ${brown}
        face global link ${niagara}+u
        face global bullet ${red_1}
        face global list ${brown}

        ## Markdown / markup tree-sitter aliases
        face global ts_markup_heading ${niagara}+b
        face global ts_markup_heading_1 ${niagara}+b
        face global ts_markup_heading_2 ${niagara}+b
        face global ts_markup_heading_3 ${niagara}+b
        face global ts_markup_heading_4 ${niagara}+b
        face global ts_markup_heading_5 ${niagara}+b
        face global ts_markup_heading_6 ${niagara}+b
        face global ts_markup_link ${niagara}+u
        face global ts_markup_link_label ${brown}
        face global ts_markup_link_url ${niagara}+u
        face global ts_markup_list ${brown}
        face global ts_markup_list_checked ${green}
        face global ts_markup_list_unchecked ${brown}
        face global ts_markup_math ${wisteria}
        face global ts_markup_quote ${brown}
        face global ts_markup_raw ${green}
        face global ts_markup_raw_block ${green}
        face global ts_markup_strikethrough ${fg}+s
        face global ts_markup_strong ${fg}+b
        face global ts_markup_emphasis ${fg}+i
        face global ts_markup_underline ${fg}+u
    "
}
