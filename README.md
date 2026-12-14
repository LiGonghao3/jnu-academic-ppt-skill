# 暨南大学学术技能与模板（`jnu-academic-skills`）

面向暨南大学学生的学术模板与 AI 技能合集，覆盖**学术汇报 PPT** 与**本科论文 LaTeX 排版（毕业论文 & 课程论文）**。

- **不用 AI**：直接下载 5 套暨大 `.pptx` 模板，或取用毕业论文 / 课程论文 LaTeX 模板（本地 XeLaTeX / Overleaf 均可）。
- **配合 AI**：支持 **Claude Code**、**OpenAI Codex** 及其他兼容 Agent Skills 的助手。

| 模块 | 目录 | 适用场景 | 直达 |
|---|---|---|---|
| **第一部分：学术汇报 PPT** | [`jnu-academic-ppt/`](jnu-academic-ppt) | 组会、论文精读、开题/中期/毕业答辩、竞赛汇报；附 5 套 `.pptx` 模板 | [下载 PPT 模板](#不用-ai直接下载-5-套-ppt-模板) · [PPT 效果](#效果展示论文精读-ppt) |
| **第二部分：本科论文 LaTeX** | [`jnu-thesis-latex/`](jnu-thesis-latex) | **本科毕业论文（`jnuthesis`）**与**本科生课程论文（`jnucourse`）**；附官方 Word 原件与示例 PDF | [获取 LaTeX 模板](#不用-ai直接获取论文-latex-模板) · [论文版式](#模板样式展示) |
| **第三部分：安装与说明** | 两个技能共用 | 安装路径、环境依赖、仓库结构与许可 | [安装指南](#第三部分安装仓库结构与许可) |

---

## 第一部分：学术汇报 PPT（`jnu-academic-ppt`）

把周记、素材文件夹、论文 PDF 或口述整理成逻辑清晰的汇报，套用暨大主题生成**可编辑 `.pptx`**，并附模拟导师问答。

<p align="center">
  <img src="examples/attention-is-all-you-need/preview/teal-s07.jpg" width="49%" alt="示例：Transformer 结构页">
  <img src="examples/attention-is-all-you-need/preview/teal-s14.jpg" width="49%" alt="示例：消融实验图表页">
</p>
<p align="center"><sub>出自下方 <a href="#效果展示论文精读-ppt">Transformer 精读示例</a>：正文、原生表格与图表均可直接编辑，选用 LaTeX 三线表时以高清透明图插入</sub></p>

### 不用 AI？直接下载 5 套 PPT 模板

五套暨大 `.pptx` 模板位于 [`templates/`](templates)，下载后用 PowerPoint / WPS 替换文字即可：

| 模板（点击下载） | 风格 | 适合场合 | 页数 | 技能主题 |
|---|---|---|---|---|
| [暨大PPT模板1-清爽简洁.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF1-%E6%B8%85%E7%88%BD%E7%AE%80%E6%B4%81.pptx) | 蓝色渐变、校园实景 | 社团、活动汇报 | 7 | `jnu-crisp` |
| [暨大PPT模板2-大气通用.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF2-%E5%A4%A7%E6%B0%94%E9%80%9A%E7%94%A8.pptx) | 墨青、左侧章节导航 | 组会、论文精读 | 18 | `jnu-teal` |
| [暨大PPT模板3-红色主题.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF3-%E7%BA%A2%E8%89%B2%E4%B8%BB%E9%A2%98.pptx) | 红绸、百年暨南 | 党团、思政活动 | 5 | `jnu-red` |
| [暨大PPT模板4-蓝色简约.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF4-%E8%93%9D%E8%89%B2%E7%AE%80%E7%BA%A6.pptx) | 深青、顶部标签页 | 开题、中期、竞赛答辩 | 6 | `jnu-defense` |
| [暨大PPT模板5-严谨有序.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF5-%E4%B8%A5%E8%B0%A8%E6%9C%89%E5%BA%8F.pptx) | 蓝紫、中英双语 | 毕业论文答辩 | 6 | `jnu-rigor` |

> **字体**：为控制体积未内嵌字体。模板 3、5 使用开源的思源宋体 / 思源黑体（见 [Adobe Fonts](https://github.com/adobe-fonts)），未安装时将自动回退系统字体。

### 效果展示：论文精读 PPT

以 *Attention Is All You Need*（NIPS 2017）制作的 21 页精读汇报：涵盖问题动机、方法拆解、原文 Table 3 原生可编辑图表与第三方复现对比。

<p align="center">
  <img src="examples/attention-is-all-you-need/preview/teal-s01.jpg" width="49%" alt="封面">
  <img src="examples/attention-is-all-you-need/preview/teal-s13.jpg" width="49%" alt="头数实验图表">
  <img src="examples/attention-is-all-you-need/preview/teal-s17.jpg" width="49%" alt="复现口径对比">
  <img src="examples/attention-is-all-you-need/preview/teal-s20.jpg" width="49%" alt="对我们的启发">
</p>

**同一份 `deck.json`，改一个参数即可切换四种风格**：

<p align="center">
  <img src="examples/attention-is-all-you-need/preview/four-themes-s13.jpg" width="90%" alt="同一页在四套主题中的效果">
</p>

四份成品 `.pptx`、总览图、源文件与 [模拟导师问答.md](examples/attention-is-all-you-need/模拟导师问答.md)（含“可能怎么问 / 建议怎么答 / 你还缺什么”）均在 [`examples/attention-is-all-you-need/`](examples/attention-is-all-you-need)。

### 核心特点

- **先大纲再出页**：先整理出“进展 → 证据 → 卡点 → 下一步”（组会）或“背景 → 方法 → 结果 → 不足”（答辩），确认每页标题后再生成。
- **不编数字**：指标与引用严格溯源到输入材料，信息不足时追问或做精简版。
- **原生对象 + 可选 LaTeX 三线表**：正文、普通表格与图表为原生可编辑对象；实验结果支持 `booktabs` 三线表（无 LaTeX 时自动回退原生表格）。
- **交付前自检 + 模拟问答**：检查缺图、占位字残留、溢出越界、对比度与字号；同步生成 5–12 题模拟导师问答（精简版写入尾页备注）。

### 五套主题

| 主题 | 风格 | 默认用于 | 封面 | 内容页 |
|---|---|---|---|---|
| `jnu-teal` | 墨青、左侧章节导航 | 组会、论文精读 | <img src="jnu-academic-ppt/themes/jnu-teal/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-teal/preview/content.png" width="220"> |
| `jnu-defense` | 深青、顶部标签页 | 开题、中期、竞赛答辩 | <img src="jnu-academic-ppt/themes/jnu-defense/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-defense/preview/content.png" width="220"> |
| `jnu-rigor` | 蓝紫、中英双语 | 毕业论文答辩 | <img src="jnu-academic-ppt/themes/jnu-rigor/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-rigor/preview/content.png" width="220"> |
| `jnu-crisp` | 蓝色渐变、校园实景 | 社团、活动汇报 | <img src="jnu-academic-ppt/themes/jnu-crisp/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-crisp/preview/content.png" width="220"> |
| `jnu-red` | 红绸、百年暨南 | 党团、思政活动 | <img src="jnu-academic-ppt/themes/jnu-red/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-red/preview/content.png" width="220"> |

### 用法（AI 对话 & 命令行）

安装后直接对 AI 说明主题与材料即可（仅在提及“暨大风格”或对应主题时触发；详细准备方式见 [用户教程](jnu-academic-ppt/references/user-guide.md) 与 [周记模板](jnu-academic-ppt/assets/weekly-template.md)）：

> 帮我用暨大主题做这周组会 PPT，10 分钟，材料在 `第12周流水账.md`。  
> 我要做毕业答辩，这是论文和实验图目录，先出大纲；实验对比用 LaTeX 三线表。

命令行直接构建与自检（格式见 [deck-schema.md](jnu-academic-ppt/references/deck-schema.md) 与 [tables.md](jnu-academic-ppt/references/tables.md)）：

```bash
python jnu-academic-ppt/scripts/build_deck.py jnu-academic-ppt/examples/组会示例.deck.json --theme jnu-teal --out 组会.pptx
python jnu-academic-ppt/scripts/check_deck.py 组会.pptx --theme jnu-teal
```

| 脚本 | 作用 |
|---|---|
| `build_deck.py` | `deck.json` + 主题 → 可编辑 `.pptx`（缺图默认中止） |
| `check_deck.py` | 11 项静态自检；Windows 下加 `--deep` 用 PowerPoint 实测外框 |
| `render_preview.ps1` | 导出逐页 PNG 与总览图（Windows PowerPoint） |
| `render_latex_table.py` | 检查并调用 LaTeX 生成高清透明 `booktabs` 三线表 |
| `gen_figure.py` | 生成概念示意图/流程图（禁止画具体数据曲线） |
| `smoke_test.py` | 全主题 × 示例冒烟与回归测试 |

---

## 第二部分：本科论文 LaTeX 排版（`jnu-thesis-latex`）

对照暨南大学官方 Word 原件校准的两套 LaTeX 模板（**本科毕业论文** + **本科生课程论文**），统一页边距（上下 2.5 cm、左 3 cm、右 2 cm）、32.5 bp 行距网格、跨平台字体方案与 GB/T 7714-2015 顺序编码制参考文献。

### 不用 AI？直接获取论文 LaTeX 模板

模板源文件在 [`jnu-thesis-latex/assets/template/`](jnu-thesis-latex/assets/template)，官方 Word 原件在 [`jnu-thesis-latex/assets/official/`](jnu-thesis-latex/assets/official)：

| 模板 | 文档类 / 主文件 | 基类 | 包含内容 | 示例 PDF |
|---|---|---|---|---|
| **本科毕业论文（设计）** | [`jnuthesis.cls`](jnu-thesis-latex/assets/template/jnuthesis.cls) / [`jnuthesis.tex`](jnu-thesis-latex/assets/template/jnuthesis.tex) | `ctexbook` | 校徽校名封面、楷体诚信声明、中英文摘要、目录、分章正文、GB/T 7714 文献、附录、致谢 | [jnuthesis-example.pdf](examples/jnu-thesis-latex/jnuthesis-example.pdf)（15 页） |
| **本科生课程论文** | [`jnucourse.cls`](jnu-thesis-latex/assets/template/jnucourse.cls) / [`jnucourse.tex`](jnu-thesis-latex/assets/template/jnucourse.tex) | `ctexart` | 居中宋体课程论文封面（含`课程名称`）、题目/摘要/关键词与正文连续排版、可选页眉与目录 | [jnucourse-example.pdf](examples/jnu-thesis-latex/jnucourse-example.pdf)（5 页） |

> **直接编译**：必须使用 **XeLaTeX**（本地执行 `latexmk -xelatex jnuthesis.tex` 或 `jnucourse.tex`；上传 Overleaf / TeXPage 时将 Compiler 设为 XeLaTeX，字体选项建议 `fontset=fandol` 或按 [`fonts/README.md`](jnu-thesis-latex/assets/template/fonts/README.md) 使用 `fontset=bundled`）。

### 模板样式展示

#### 本科毕业论文（`jnuthesis`）

<p align="center">
  <img src="examples/jnu-thesis-latex/preview/thesis-cover.jpg" width="31%" alt="毕业论文封面">
  <img src="examples/jnu-thesis-latex/preview/thesis-abstract.jpg" width="31%" alt="毕业论文中文摘要与页眉">
  <img src="examples/jnu-thesis-latex/preview/thesis-body.jpg" width="31%" alt="毕业论文插图与公式编号">
</p>
<p align="center"><sub>封面（校徽校名、自动折行下划线）· 中文摘要与页眉 · 插图与公式编号（<code>图 3-1</code>、<code>（式 3-1）</code>）；完整 15 页见 <a href="examples/jnu-thesis-latex/jnuthesis-example.pdf">jnuthesis-example.pdf</a></sub></p>

#### 本科生课程论文（`jnucourse`）

<p align="center">
  <img src="examples/jnu-thesis-latex/preview/course-cover.jpg" width="31%" alt="课程论文封面">
  <img src="examples/jnu-thesis-latex/preview/course-body.jpg" width="31%" alt="课程论文摘要与正文">
  <img src="examples/jnu-thesis-latex/preview/course-fig.jpg" width="31%" alt="课程论文表格与插图">
</p>
<p align="center"><sub>居中宋体封面（36/18/15/14 bp 对齐官方 <code>.docx</code>）· 摘要与正文连续排版 · 表格与插图示例；完整 5 页见 <a href="examples/jnu-thesis-latex/jnucourse-example.pdf">jnucourse-example.pdf</a></sub></p>

### 用法（AI 对话 & 命令行）

装好 [`jnu-thesis-latex/`](jnu-thesis-latex) 技能后，可直接让 AI 建项目、迁移 Word/Markdown 草稿并编译排错：

> 用暨大毕业论文 LaTeX 模板新建项目，把我这份 Word 初稿整理进去并编译。  
> 用暨大课程论文 LaTeX 模板排版《自然语言处理导论》结课论文，开启正文页眉和 GB/T 7714 参考文献。

命令行一键新建与编译（`build_thesis.py` 在 Windows 缺 Perl 时自动降级 `xelatex → biber → xelatex ×2`，并检查缺字与未定义引用）：

```bash
# 新建本科毕业论文（默认 --type thesis）
python jnu-thesis-latex/scripts/new_thesis.py 我的毕业论文 \
    --title "中文论文题目" --en-title "English Thesis Title" \
    --college 信息科学技术学院 --department 计算机科学系 --major 人工智能 \
    --name 张三 --student-id 2022000001 --advisor 李四 --date 2027-05-20 --fontset windows

# 新建本科生课程论文（--type course；可选 --header 启用正文页眉）
python jnu-thesis-latex/scripts/new_thesis.py 我的课程论文 --type course \
    --title "基于深度学习的自然语言处理综述" --course 自然语言处理导论 \
    --college 信息科学技术学院 --major 人工智能 \
    --name 张三 --student-id 2025000001 --advisor 李四 --date 2026-12-14 --fontset windows

# 进入项目目录编译并汇总问题（自动识别 jnuthesis.tex / jnucourse.tex）
python jnu-thesis-latex/scripts/build_thesis.py
```

详细用法见 [`writing-guide.md`](jnu-thesis-latex/references/writing-guide.md)、[`format-spec.md`](jnu-thesis-latex/references/format-spec.md) 与 [`troubleshooting.md`](jnu-thesis-latex/references/troubleshooting.md)。

> **提交前核对**：模板为社区整理的非官方版本，学院或任课教师可能另有规定，定稿提交前请对照学院当年下发的官方模板（及 `assets/official/` 原件）逐页核验。

---

## 第三部分：安装、仓库结构与许可

### 安装技能

```bash
git clone https://github.com/LiGonghao3/jnu-academic-skills.git
```

按需将 `jnu-academic-ppt/` 和/或 `jnu-thesis-latex/` 放到对应技能目录（Windows 将 `~` 替换为 `C:\Users\<用户名>`）：

| 助手 | PPT 技能 | 论文 LaTeX 技能 |
|---|---|---|
| Claude Code（全局） | `~/.claude/skills/jnu-academic-ppt/` | `~/.claude/skills/jnu-thesis-latex/` |
| Claude Code（项目级） | `<项目>/.claude/skills/jnu-academic-ppt/` | `<项目>/.claude/skills/jnu-thesis-latex/` |
| OpenAI Codex | `~/.codex/skills/jnu-academic-ppt/` | `~/.codex/skills/jnu-thesis-latex/` |
| 其他助手 | 放入对应技能目录，或直接阅读各自 `SKILL.md` | 同左 |

Windows 推荐用符号链接随仓库更新：

```powershell
New-Item -ItemType SymbolicLink -Path "$HOME\.claude\skills\jnu-academic-ppt" -Target "<仓库路径>\jnu-academic-ppt"
New-Item -ItemType SymbolicLink -Path "$HOME\.claude\skills\jnu-thesis-latex" -Target "<仓库路径>\jnu-thesis-latex"
```

#### 环境依赖

- **PPT 生成**：Python 3.9+，安装 `python -m pip install -r jnu-academic-ppt/requirements.txt`（Codex 优先使用自带能力）。
- **论文编译 & PPT 三线表**：TeX Live / MiKTeX / MacTeX（必须使用 **XeLaTeX** + `biber`）。无本地 TeX 时，论文可传 Overleaf，PPT 三线表自动回退原生表格。

### 仓库结构

```text
jnu-academic-skills/
├── README.md
├── LICENSE
├── .github/workflows/                 # CI：PPT 冒烟测试 + 毕业/课程论文 XeLaTeX 编译
├── templates/                         # 5 套暨大 PPT 模板（.pptx）直下
├── examples/
│   ├── attention-is-all-you-need/     # PPT 精读示例（四主题成品 + 预览 + 模拟问答）
│   └── jnu-thesis-latex/              # 毕业论文 & 课程论文示例 PDF 与预览图
├── jnu-academic-ppt/                  # 技能 1：暨大学术 PPT
└── jnu-thesis-latex/                  # 技能 2：暨大本科论文 LaTeX（模板为 GPL-3.0）
    ├── assets/template/               # jnuthesis / jnucourse 模板文件与字体说明
    ├── assets/official/               # 学校官方毕业/课程论文 Word 原件
    ├── references/                    # 写作指引、格式规范、常见问题
    └── scripts/                       # new_thesis.py、build_thesis.py
```

### 限制与贡献

- `--deep` 外框实测与 `render_preview.ps1` 仅支持 Windows 桌面版 PowerPoint；不同系统因中文字体差异，论文与 PPT 展示前建议导出 PDF 复核。
- 欢迎提 Issue / PR（新增主题见 [themes.md](jnu-academic-ppt/references/themes.md)），提交前请运行 `python jnu-academic-ppt/scripts/smoke_test.py` 并测试论文编译。

### 许可与素材声明

- 代码与文档采用 [MIT 许可](LICENSE)。
- `jnu-thesis-latex/assets/template/` 衍生自 [SolarAscent/JNU-Thesis-LaTeX-Template](https://github.com/SolarAscent/JNU-Thesis-LaTeX-Template)，沿用 **GPL-3.0 许可**（见 [`NOTICE.md`](jnu-thesis-latex/assets/template/NOTICE.md) 与 [`LICENSE`](jnu-thesis-latex/assets/template/LICENSE)）。
- `templates/`、`themes/`、`figs/` 及 `official/` 中的学校模板、校徽、校名与官方文件权利均归暨南大学及原权利人所有，仅供本校学生在合规场合使用；本项目非暨南大学官方项目。
