#compdef webopen wi

_webopen_zsh() {
    local state state_descr line
    typeset -A opt_args

    _arguments -C \
        '--quiet[静默模式]' \
        '--confirm[打开前确认]' \
        '--browser[指定浏览器]:浏览器:()' \
        '1: :->subcommand' \
        '*: :->args'

    case $state in
        subcommand)
            local -a subcommands
            subcommands=(
                'add:添加书签'
                'rm:删除书签'
                'list:列出所有书签'
                'import:从 HTML 导入书签'
                'export:导出书签'
                'tui:启动 TUI 界面'
                'help:显示帮助'
            )
            _describe -t subcommands 'webopen 子命令' subcommands
            ;;
        args)
            case $line[1] in
                rm)
                    local -a keys
                    keys=(${(f)"$(awk -F'|' '{print $1}' $HOME/.config/webopen/bookmarks.txt 2>/dev/null)"})
                    _describe -t keys '书签关键词' keys
                    ;;
                *)
                    local -a keys
                    keys=(${(f)"$(awk -F'|' '{print $1}' $HOME/.config/webopen/bookmarks.txt 2>/dev/null)"})
                    _describe -t keys '书签关键词' keys
                    ;;
            esac
            ;;
    esac
}

_webopen_zsh
