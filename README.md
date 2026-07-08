# webopen / wi — CLI & TUI Bookmark Manager

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**webopen** is a lightweight bookmark manager for the terminal.  
Think `zoxide` for URLs — fuzzy search, instant open, zero friction.

Two modes, one bookmark file:

- **`wi`** — CLI with `fzf` fuzzy search (bash)
- **`wi tui`** — interactive TUI with search, add, delete (Python + Textual)

---

## Quick Start

```bash
# Install via Makefile
git clone https://github.com/yourname/webopen.git
cd webopen
make install

# Or just copy the script manually
cp bin/webopen ~/.local/bin/
chmod +x ~/.local/bin/webopen
ln -s ~/.local/bin/webopen ~/.local/bin/wi
```

**Dependencies:**  
- CLI mode: `bash 4+`, `fzf` (for interactive mode), `xdg-open` or `wslview`  
- TUI mode: `python 3.10+`, `textual`

---

## Usage

### Add bookmarks

```bash
wi add gg https://google.com
wi add hn https://news.ycombinator.com

# URL auto-completion (no URL given → guesses https://<key>.com)
wi add github

# URL auto-extract (URL given, no key → extracts domain as key)
wi add https://example.com
```

### Open bookmarks

```bash
# By exact key
wi gg

# Fuzzy search (if no exact match, uses fzf --filter)
wi git

# Interactive picker (no argument)
wi

# TUI mode
wi tui
```

### Manage bookmarks

```bash
wi list              # List all bookmarks
wi rm gg             # Remove a bookmark
wi rm --interactive  # Interactive deletion with fzf (CLI mode)
wi import bookmarks.html   # Import from Firefox/Chrome HTML export
wi export --json     # Export as JSON
wi export --md       # Export as Markdown
```

### Global options

```bash
wi --quiet gg        # Suppress status messages
wi --confirm gg      # Ask before opening URL
wi --browser firefox gg   # Use specific browser
```

---

## WSL Troubleshooting

If you're using WSL and get:

```
WSL Interop 功能已关闭，无法从 WSL 打开浏览器。
```

It means WSL Interop is disabled. Fix:

```powershell
# In Windows PowerShell (as admin):
wsl --shutdown
```

Then restart your WSL terminal. After that, `wi` will be able to launch the
Windows browser.

Alternatively, install `wslu` (provides `wslview`) for better WSL integration:

```bash
sudo apt install wslu       # Debian/Ubuntu
sudo pacman -S wslu         # Arch
```

---

## Environment Variables

| Variable | Default | Description |
|---|---|---|
| `WEBOPEN_BOOKMARKS` | `~/.config/webopen/bookmarks.txt` | Bookmark file path |
| `BROWSER` | system default | Browser command |
| `WEBOPEN_FZF_OPTS` | `--height=10 --border` | Extra `fzf` options |
| `WEBOPEN_NO_COLOR` | — | Set to `1` to disable color output |

---

## Project Structure

```
webopen/
├── bin/
│   ├── webopen              # CLI bookmark manager (bash)
│   └── webopen-tui          # TUI bookmark manager (python + textual)
├── completions/
│   ├── webopen.bash
│   ├── webopen.zsh
│   └── webopen.fish
├── tests/
│   └── test_webopen.bats
├── Makefile
├── README.md
├── LICENSE
└── CONTRIBUTING.md
```

---

## Development

```bash
make test            # Run Bats test suite
make install         # Install to /usr/local/bin
make uninstall       # Remove installed files
```

Requires [bats-core](https://github.com/bats-core/bats-core) for tests.

---

## License

MIT — see [LICENSE](LICENSE).
