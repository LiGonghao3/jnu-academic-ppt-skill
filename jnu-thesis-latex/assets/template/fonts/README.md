# Font Setup / 字体配置

[中文](#中文) · [English](#english)

## 中文

官方 Word 模板（`jnuthesis` 毕业论文与 `jnucourse` 课程论文）主要依赖宋体（SimSun）、黑体（SimHei）、楷体（KaiTi）和 Times New Roman（其中课程论文原件通篇以宋体 + Times New Roman 为主）。LaTeX 要尽量贴近 Word 原件，关键在于中文字体。

### 推荐方案

| 场景 | 文档类选项 | 说明 |
| --- | --- | --- |
| 通用默认 | `fontset=auto`（默认） | 自动探测：macOS→系统宋黑楷，Windows→SimSun/SimHei/KaiTi，Linux→Noto/Fandol |
| Windows 本地 | `fontset=windows` | 使用系统 SimSun / SimHei / KaiTi_GB2312 / FangSong（与官方 Word 一致） |
| Overleaf / TeXPage / macOS / Linux 终稿 | `fontset=bundled` | 从本目录加载中易字体文件，跨平台效果最贴近 Windows Word |
| macOS 草稿 | `fontset=mac` | 使用 Songti SC / Heiti SC / Kaiti SC / STFangsong |
| Linux 本地 | `fontset=noto`（或 `ubuntu`） | 使用 Noto Serif / Sans CJK SC |
| 零配置草稿 / CI | `fontset=fandol` | TeX Live 自带，外观与宋体略有差异 |

### 使用 bundled 字体

从 Windows 的 `C:\Windows\Fonts\` 复制以下文件到本目录：

```text
fonts/
├── README.md
├── simsun.ttc
├── simhei.ttf
├── simkai.ttf
└── simfang.ttf
```

然后在主文件中使用（`jnuthesis` 与 `jnucourse` 均适用）：

```latex
\documentclass[fontset=bundled]{jnuthesis}   % 本科毕业论文
\documentclass[fontset=bundled]{jnucourse}   % 本科生课程论文
```

### 检查字体

```bash
fc-list :lang=zh family | sort -u
fc-match "Songti SC"
fc-match "Noto Serif CJK SC"
```

注意：Word 中的“宋体加粗”通常是宋体伪粗，不等于黑体。两个文档类均已为宋体配置 `AutoFakeBold`，正文与标题里的 `\textbf{...}` 会尽量模拟 Word 的宋体加粗效果。

## English

Both official Word templates (`jnuthesis` for graduation theses and `jnucourse` for course papers) rely primarily on SimSun, SimHei, KaiTi, and Times New Roman (with the course paper template using SimSun + Times New Roman throughout). Matching the Chinese fonts is the key to matching Word output.

### Recommended Settings

| Scenario | Class option | Notes |
| --- | --- | --- |
| Default | `fontset=auto` (default) | Auto-detects: macOS → system Song/Hei/Kai, Windows → SimSun/SimHei/KaiTi, Linux → Noto/Fandol |
| Windows local build | `fontset=windows` | Uses system SimSun / SimHei / KaiTi_GB2312 / FangSong (matches official Word) |
| Overleaf / TeXPage / macOS / Linux final | `fontset=bundled` | Loads font files from this directory; closest cross-platform match to Windows Word |
| macOS draft | `fontset=mac` | Uses Songti SC / Heiti SC / Kaiti SC / STFangsong |
| Linux local build | `fontset=noto` (or `ubuntu`) | Uses Noto Serif / Sans CJK SC |
| Zero-config draft / CI | `fontset=fandol` | TeX Live built-in; slightly different glyphs from SimSun |

### Bundled Fonts

Copy these files from `C:\Windows\Fonts\` into this directory:

```text
fonts/
├── README.md
├── simsun.ttc
├── simhei.ttf
├── simkai.ttf
└── simfang.ttf
```

Then use in your main file (`jnuthesis` or `jnucourse`):

```latex
\documentclass[fontset=bundled]{jnuthesis}   % Undergraduate Thesis
\documentclass[fontset=bundled]{jnucourse}   % Undergraduate Course Paper
```

Word's bold SimSun is usually faux-bold SimSun, not SimHei. Both classes enable `AutoFakeBold` for the Songti CJK font to faithfully reproduce Word's bold behavior.
