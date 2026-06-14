complete -c webopen -f -n '__fish_use_subcommand' -a 'add' -d '添加书签'
complete -c webopen -f -n '__fish_use_subcommand' -a 'rm' -d '删除书签'
complete -c webopen -f -n '__fish_use_subcommand' -a 'list' -d '列出所有书签'
complete -c webopen -f -n '__fish_use_subcommand' -a 'import' -d '从 HTML 导入书签'
complete -c webopen -f -n '__fish_use_subcommand' -a 'export' -d '导出书签'
complete -c webopen -f -n '__fish_use_subcommand' -a 'tui' -d '启动 TUI 界面'
complete -c webopen -f -n '__fish_use_subcommand' -a 'help' -d '显示帮助'

# Global options
complete -c webopen -f -l 'quiet' -d '静默模式'
complete -c webopen -f -l 'confirm' -d '打开前确认'
complete -c webopen -f -l 'browser' -d '指定浏览器' -x -a '(firefox google-chrome chromium brave wslview)'

# For `rm` and direct key opening, complete bookmark keys
complete -c webopen -f -n '__fish_seen_subcommand_from rm' -a '(awk -F"|" "{print \$1}" ~/.config/webopen/bookmarks.txt 2>/dev/null)' -d '书签关键词'
complete -c webopen -f -n 'not __fish_seen_subcommand_from add rm list import export tui help' -a '(awk -F"|" "{print \$1}" ~/.config/webopen/bookmarks.txt 2>/dev/null)' -d '书签关键词'
