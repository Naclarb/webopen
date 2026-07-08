# `webopen` / `wi` — 命令行书签管理器

**一句话介绍**：`webopen` 是一个轻量、高效的命令行书签工具，让你像使用 `zoxide` 一样，用快捷键或模糊搜索快速打开常用网址 —— 全程不离开终端。

---

## 📌 项目概述

在日常开发和工作中，我们经常需要在终端和浏览器之间频繁切换：查文档、看 PR、搜资料…… 传统方式是复制链接 → 切换到浏览器 → 粘贴 → 回车。`webopen` 把这个流程压缩成一条命令或一次交互选择。

它借鉴了 `zoxide` 的核心体验：  
- **短命令**：`wi gg` 直接打开 Google  
- **交互式模糊搜索**：输入 `wi`，用方向键 / 输入关键字匹配书签，回车即开  
- **极简配置**：书签存在一个纯文本文件里，可手动编辑，可脚本管理  

同时，它提供两个命令名：  
- **`webopen`**：全名，语义清晰，适合脚本或正式环境  
- **`wi`**：短别名，日常高频使用，像 `z` 之于 `zoxide`

---

## ✨ 功能特性

### 核心功能

### CLI 模式

| 功能         | 命令示例                            | 说明                                        |
| ------------ | ----------------------------------- | ------------------------------------------- |
| 添加书签     | `webopen add gh https://github.com` | 快捷键 `gh` 绑定到 GitHub                   |
| 用快捷键打开 | `wi gh`                             | 直接打开对应网址                            |
| 交互式打开   | `wi` (无参数)                       | 用 `fzf` 列出所有快捷键，模糊搜索后回车打开 |
| 列出所有书签 | `webopen list`                      | 显示快捷键 → 网址映射                       |
| 删除书签     | `wi rm gh`                          | 移除快捷键                                  |
| 帮助         | `webopen --help`                    | 显示用法                                    |

### TUI 模式

| 功能         | 命令示例                            | 说明                                        |
| ------------ | ----------------------------------- | ------------------------------------------- |
| 启动 TUI     | `wi tui` 或 `webopen tui`           | 基于 Textual 的终端交互界面                 |
| 搜索书签     | `Ctrl+F` 或 `/`                     | 实时过滤表格内容                            |
| 添加书签     | `Ctrl+N`                            | 弹窗填写关键词和网址                        |
| 删除书签     | `Delete`                            | 弹窗确认后删除                              |
| 打开网址     | `Enter` 或鼠标单击                  | 调用系统浏览器打开选中书签                  |

### 进阶特性（可扩展）

- **Shell 自动补全**（bash / zsh / fish）：输入 `wi ` 后按 Tab 自动列出所有快捷键  
- **多配置文件**：通过环境变量 `WEBOPEN_BOOKMARKS` 切换不同的书签集合（工作/个人/项目）  
- **导入/导出**：支持从 Firefox/Chrome 书签 HTML 文件导入，或导出为 JSON / Markdown  
- **静默模式**：`--quiet` 选项，用于脚本中静默打开，不输出提示  
- **打开前确认**：`--confirm` 选项，防止误触  
- **自定义浏览器**：通过 `--browser firefox` 临时指定，或设置环境变量 `BROWSER`
- **WSL Interop 检测**：自动检测 WSL Interop 状态，禁用时给出明确修复指引

---

## 🚀 快速安装

### 方式一：Homebrew（推荐，macOS / Linux）

```bash
brew tap Naclarb/webopen
brew install webopen
```

安装后 `webopen` 和 `wi` 同时可用。

### 方式二：源码安装（任意 Linux）

```bash
git clone https://github.com/Naclarb/webopen.git
cd webopen
sudo make install
```

默认安装到 `/usr/local/bin`，会创建 `wi` 软链接。

### 方式三：手动下载

从 [Releases](https://github.com/Naclarb/webopen/releases) 页面下载 `webopen` 脚本，放到 `$PATH` 目录下（如 `~/.local/bin`），并手动创建软链接：

```bash
chmod +x webopen
ln -s webopen wi
```

---

## 📖 使用指南

### 1️⃣ 添加你的第一个书签

```bash
webopen add gg "https://google.com"
webopen add yt "https://youtube.com"
webopen add hn "https://news.ycombinator.com"
```

书签文件默认位置：`~/.config/webopen/bookmarks.txt`  
格式：每行 `快捷键|网址`

### 2️⃣ 日常打开

```bash
# 直接使用快捷键
wi gg

# 交互式选择（只显示快捷键，不显示长网址）
wi
# 然后输入 "go" 会自动过滤出 google，回车打开
```

### 3️⃣ 管理书签

```bash
# 查看所有书签
webopen list

# 删除
wi rm yt

# 交互式删除（先搜索，再选择删除）
webopen rm --interactive
```

### 4️⃣ 高级用法

- **临时使用其他浏览器**：  
  `webopen --browser firefox gg`

- **在脚本中静默打开多个链接**：  
  ```bash
  for site in gh so; do
      webopen --quiet "$site"
  done
  ```

- **使用不同的书签文件**：  
  `export WEBOPEN_BOOKMARKS="$HOME/.config/webopen/work.txt"`

---

## ⚙️ 配置与定制

### 环境变量

| 变量                | 默认值                            | 作用                    |
| ------------------- | --------------------------------- | ----------------------- |
| `WEBOPEN_BOOKMARKS` | `~/.config/webopen/bookmarks.txt` | 书签文件路径            |
| `BROWSER`           | 系统默认（`xdg-open` 或 `open`）  | 默认浏览器              |
| `WEBOPEN_FZF_OPTS`  | `--height=10 --border`            | 传递给 `fzf` 的额外选项 |
| `WEBOPEN_NO_COLOR`  | (未设置)                          | 设为 `1` 关闭彩色输出   |

### 自定义 fzf 外观

```bash
export WEBOPEN_FZF_OPTS="--height=20 --border --reverse --color=16"
```

### Shell 自动补全（可选）

安装后，将补全脚本放入对应目录：

- **bash**：`completions/webopen.bash` → `/etc/bash_completion.d/` 或 `~/.bash_completion`
- **zsh**：`completions/webopen.zsh` → 放入 `$fpath` 目录
- **fish**：`completions/webopen.fish` → `~/.config/fish/completions/`

---

## 🧪 开发与贡献

### 项目结构

```
webopen/
├── bin/
│   ├── webopen              # 主脚本（Bash CLI）
│   └── webopen-tui          # TUI 界面（Python + Textual）
├── completions/
│   ├── webopen.bash         # Bash 自动补全
│   ├── webopen.zsh          # Zsh 自动补全
│   └── webopen.fish         # Fish 自动补全
├── tests/
│   └── test_webopen.bats    # Bats 集成测试
├── Makefile                 # 安装/卸载/测试
├── README.md
├── LICENSE                  # MIT
├── CONTRIBUTING.md
└── document.md              # 设计文档
```

### 运行测试

```bash
make test
```

需要安装 [bats-core](https://github.com/bats-core/bats-core)。

### 贡献指南

1. Fork 仓库
2. 新建 `feature/xxx` 分支
3. 确保 `make test` 通过
4. 提交 PR，描述你的改动

---

## 📦 发布到包管理器的路线图

- [x] 核心功能与交互体验
- [x] 软链接 `wi` 支持
- [ ] Homebrew tap 正式上线
- [ ] AUR (Arch User Repository) 打包
- [ ] Snap / Flatpak 支持
- [ ] 自动更新提示

---

## ❓ 常见问题

**Q: 为什么需要 `fzf`？没有 `fzf` 能运行吗？**  
A: 交互模式依赖 `fzf`。如果不安装，`wi` 命令依然可以工作（直接传递快捷键），但无参数的 `wi` 会提示安装 `fzf`。

**Q: 书签文件可以手动编辑吗？**  
A: 可以。格式是纯文本 `key|url`，编辑后立即生效。

**Q: 如何备份 / 同步书签？**  
A: 直接复制 `~/.config/webopen/bookmarks.txt` 文件，或将其放入 dotfiles 仓库。

**Q: 和 `buku` / `sherlock` 这类工具相比有什么优势？**  
A: `webopen` 追求极简 —— 无数据库、无复杂依赖（仅依赖 `fzf` 和 `xdg-open`）、配置是一行文本文件。它更像 `zoxide` 而不是全功能书签管理器。

**Q: 如何在 Windows WSL 中使用？**  
A: 完全支持。需要安装 `fzf` 和 `wslu`（提供 `wslview` 作为 `xdg-open` 替代）。
如果遇到 `WSL Interop 已关闭` 错误，请在 Windows PowerShell 中运行 `wsl --shutdown` 后重新打开 WSL 终端。

---

## 📄 许可证

MIT License —— 自由使用、修改、分发。

---

## 🌟 致谢

- [fzf](https://github.com/junegunn/fzf) —— 提供优雅的交互式模糊搜索
- [zoxide](https://github.com/ajeetdsouza/zoxide) —— 交互式目录跳转工具，启发核心 UX 设计

---

**立即开始**：`brew install yourname/webopen` 或 `git clone` 亲自体验。  
让 `wi` 成为你终端里打开网页最快的方式。
