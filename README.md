# 暨南大学学术工具箱（PPT 汇报 & 论文 LaTeX）

面向暨南大学学生的学术模板与 AI 技能合集，同时覆盖**学术汇报 PPT** 与 **本科论文 LaTeX 排版（毕业论文 & 课程论文）**两大高频场景。

- **不用 AI**：直接下载 5 套暨大 `.pptx` 模板，或直接取用毕业论文 / 课程论文 LaTeX 模板（支持本地 XeLaTeX 与 Overleaf）。
- **配合 AI**：支持 **Claude Code / Claude 桌面版**、**OpenAI Codex**、**Antigravity** 以及任何支持 Agent Skills / Python 的 AI 助手。

| 模块 | 技能目录 | 覆盖场景 | 快速直达 |
|---|---|---|---|
| **第一部分：学术汇报 PPT** | [`jnu-academic-ppt/`](jnu-academic-ppt) | 组会、论文精读、开题/中期/毕业答辩、竞赛汇报；附 5 套暨大 `.pptx` 模板 | [直接下 PPT 模板](#不用-ai直接下载-5-套-ppt-模板) · [PPT 效果展示](#效果展示一份真实的论文精读) |
| **第二部分：本科论文 LaTeX** | [`jnu-thesis-latex/`](jnu-thesis-latex) | **本科毕业论文（`jnuthesis`）**与**本科生课程论文（`jnucourse`）**；附官方 Word 原件与示例 PDF | [直接用 LaTeX 模板](#不用-ai直接获取论文-latex-模板) · [论文版式预览](#模板样式展示) |
| **第三部分：安装与仓库说明** | 两个技能共用 | Claude Code / Codex 安装、依赖配置、仓库结构、贡献与许可 | [安装指南](#第三部分安装仓库结构与许可) |

---

## 第一部分：学术汇报 PPT（`jnu-academic-ppt`）

把**一周的流水账、素材文件夹、论文 PDF 或口述**整理成讲得清、有证据的汇报，再套用暨大主题生成**可编辑的 `.pptx`**，并附上模拟导师问答。

<p align="center">
  <img src="examples/attention-is-all-you-need/preview/teal-s07.jpg" width="49%" alt="示例：Transformer 结构页">
  <img src="examples/attention-is-all-you-need/preview/teal-s14.jpg" width="49%" alt="示例：消融实验图表页">
</p>
<p align="center"><sub>以上两页出自下方的 <a href="#效果展示一份真实的论文精读">Transformer 论文精读示例</a>，由本技能生成；正文、原生表格和图表可以直接编辑，选择 LaTeX 三线表时表格会作为高清图片插入</sub></p>

### 不用 AI？直接下载 5 套 PPT 模板

五套暨大 PowerPoint 模板（`.pptx`）都放在 [`templates/`](templates) 文件夹里，**不装技能也能直接下载使用**，用 PowerPoint 或 WPS 打开后替换文字即可。

| 模板（点击进入下载页） | 风格 | 适合场合 | 页数 | 对应技能主题 |
|---|---|---|---|---|
| [暨大PPT模板1-清爽简洁.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF1-%E6%B8%85%E7%88%BD%E7%AE%80%E6%B4%81.pptx) | 蓝色渐变、校园实景 | 社团、活动汇报 | 7 | `jnu-crisp` |
| [暨大PPT模板2-大气通用.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF2-%E5%A4%A7%E6%B0%94%E9%80%9A%E7%94%A8.pptx) | 墨青、左侧章节导航 | 组会、论文精读 | 18 | `jnu-teal` |
| [暨大PPT模板3-红色主题.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF3-%E7%BA%A2%E8%89%B2%E4%B8%BB%E9%A2%98.pptx) | 红绸、百年暨南 | 党团、思政活动 | 5 | `jnu-red` |
| [暨大PPT模板4-蓝色简约.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF4-%E8%93%9D%E8%89%B2%E7%AE%80%E7%BA%A6.pptx) | 深青、顶部标签页 | 开题、中期、竞赛答辩 | 6 | `jnu-defense` |
| [暨大PPT模板5-严谨有序.pptx](templates/%E6%9A%A8%E5%A4%A7PPT%E6%A8%A1%E6%9D%BF5-%E4%B8%A5%E8%B0%A8%E6%9C%89%E5%BA%8F.pptx) | 蓝紫、中英双语 | 毕业论文答辩 | 6 | `jnu-rigor` |

进入文件页后点右上角的下载按钮（Download raw file）即可；也可以点绿色的 **Code → Download ZIP** 一次性下载全部。各模板的样子见下文的 [五套主题](#五套主题) 预览。

> **字体说明**：为了控制体积，模板里没有内嵌字体。模板 3、5 用到的**思源宋体 / 思源黑体**是免费开源字体，可从 [Adobe Fonts 的 GitHub](https://github.com/adobe-fonts) 下载安装；没安装时 PowerPoint 会自动用系统字体代替，排版可能略有变化。模板 5 的英文标题原本使用商业字体 Akzidenz-Grotesk，未安装时会显示为替代字体。

### 效果展示：一份真实的论文精读

用本技能为 *Attention Is All You Need*（Vaswani et al., NIPS 2017）做的约 20 分钟精读汇报，共 21 页，分为问题与动机、方法拆解、论文证据、复现与评价、对我们的启发五章。实验部分用原文 Table 3 做成了原生可编辑图表，并对照了一份 GitHub 上的第三方复现结果。

<p align="center">
  <img src="examples/attention-is-all-you-need/preview/teal-s01.jpg" width="49%" alt="封面">
  <img src="examples/attention-is-all-you-need/preview/teal-s13.jpg" width="49%" alt="头数实验图表">
  <img src="examples/attention-is-all-you-need/preview/teal-s17.jpg" width="49%" alt="复现口径对比">
  <img src="examples/attention-is-all-you-need/preview/teal-s20.jpg" width="49%" alt="对我们的启发">
</p>

**同一份内容，换一套主题**：只改一个参数，就能生成下面四种风格，内容一字不改。

<p align="center">
  <img src="examples/attention-is-all-you-need/preview/four-themes-s13.jpg" width="90%" alt="同一页在四套主题中的效果">
</p>

四份成品 `.pptx`、全部 21 页的总览图、内容源文件 `deck.json` 和原文配图都在 [`examples/attention-is-all-you-need/`](examples/attention-is-all-you-need)，可以直接下载。

#### 模拟导师问答（节选）

交付 PPT 时，技能会同时给出一份模拟问答。每题都写明可能怎么问、建议怎么答，以及**你现在还缺什么材料**。它不替你编答案，而是提前告诉你哪里会被问住。

> **Q：自注意力每层是 O(n²·d)，为什么还说比 RNN 快？**（P5）
>
> **建议怎么答**：关键在串行操作数，自注意力是 O(1)，RNN 是 O(n)，前者可以整层并行；而且当 n < d 时（句子级翻译很常见），每层计算量也更小。

> **Q：第三方复现得到 26.4 BLEU，能说明复现成功吗？**（P16）
>
> **建议怎么答**：不能直接和论文的 27.3 比，数据集、分词方式、BLEU 计算工具都不同，只能说明实现能在小数据集上正常收敛。
>
> **你还缺什么**：用统一口径（如 sacreBLEU）的结果，以及同一数据集上的其他基线。

> **Q：Multi30K 只有约 2.9 万句对，用 base 规模的模型会不会过拟合？**（P17）
>
> **建议怎么答**：模型容量明显偏大，通常要换更小的模型或加强正则。
>
> **你还缺什么**：小模型对照，或训练/验证损失曲线。README 只给了最低损失值，看不出过拟合发生在哪个阶段。

完整 8 题见 [模拟导师问答.md](examples/attention-is-all-you-need/模拟导师问答.md)。

### 它和"让 AI 直接做个 PPT"有什么不同

- **先理清主线，再做页面。** AI 会先把你的材料整理成"进展 → 证据 → 卡点 → 下一步"（组会）或"背景 → 方法 → 结果 → 不足"（答辩），在对话里给出每页标题，确认后再生成。
- **不编数字。** 结论、指标、引用都必须能追溯到你给的材料；信息不够时 AI 会追问或做短版，不会注水。
- **五套暨大主题。** 背景、校徽、导航都来自学校发布的 PPT 模板；正文、普通表格和图表使用原生对象，可以在 PowerPoint 里直接改。正式实验结果还可以选用 LaTeX `booktabs` 三线表。
- **交付前自检。** 自动检查缺图、模板占位字残留、文字溢出和越界、字号过小、对比度不足、图片模糊或变形、单页字数过多。缺图会直接中止导出，不会把占位框当成品交给你。
- **模拟导师问答。** 组会 5–8 题、答辩 8–12 题，逐题写"可能怎么问 / 建议怎么答 / 你还缺什么"。完整版在对话里给出，精简版会写进结尾页备注。

### 五套主题

| 主题 | 风格 | 默认用于 | 封面 | 内容页 |
|---|---|---|---|---|
| `jnu-teal` | 墨青、左侧章节导航 | 组会、论文精读 | <img src="jnu-academic-ppt/themes/jnu-teal/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-teal/preview/content.png" width="220"> |
| `jnu-defense` | 深青、顶部标签页 | 开题、中期、竞赛答辩 | <img src="jnu-academic-ppt/themes/jnu-defense/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-defense/preview/content.png" width="220"> |
| `jnu-rigor` | 蓝紫、中英双语 | 毕业论文答辩 | <img src="jnu-academic-ppt/themes/jnu-rigor/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-rigor/preview/content.png" width="220"> |
| `jnu-crisp` | 蓝色渐变、校园实景 | 社团、活动汇报 | <img src="jnu-academic-ppt/themes/jnu-crisp/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-crisp/preview/content.png" width="220"> |
| `jnu-red` | 红绸、百年暨南 | 党团、思政活动 | <img src="jnu-academic-ppt/themes/jnu-red/preview/cover.png" width="220"> | <img src="jnu-academic-ppt/themes/jnu-red/preview/content.png" width="220"> |

同一份内容可以随时换主题重新生成；换主题后会重新自检，标题换行和图片裁切可能需要微调。

### PPT 技能用法（AI 对话 & 命令行）

装好技能后直接对 AI 说话即可，例如：

> 帮我用暨大主题做这周组会的 PPT，10 分钟，导师和同门听。材料在 `第12周流水账.md`。

> 把这篇论文做成精读汇报，重点讲方法和它对我们组的启发。

> 我要做毕业答辩，这是论文和实验图的文件夹，帮我先出大纲。

> 把这组实验结果排成正式的 LaTeX 三线表；如果这台电脑没有 LaTeX，就用可编辑的原生表格。

只有你明确提到"暨大风格"或本技能的主题时，它才会启用；普通商务 PPT 不会误触发。

#### 四种准备材料的方式

1. **每周随手记（推荐）**：复制 [`assets/weekly-template.md`](jnu-academic-ppt/assets/weekly-template.md)，一周里有进展、数字、失败尝试时记一行，汇报前交给 AI。
2. **素材文件夹**：把实验截图、表格、代码输出、参考文献放进一个文件夹，告诉 AI 时长和听众。
3. **论文 PDF**：上传论文，说明为什么选它、最想讲哪部分、和你们组的工作有什么关系。
4. **直接口述**："这周干了什么、最重要的结论是什么、卡在哪、下周做什么"。

AI 每轮只会追问 2–4 个真正缺的信息，不会让你填一整张表。更详细的说明见 [用户教程](jnu-academic-ppt/references/user-guide.md)。

#### 命令行用法（不经过 AI 也能用）

内容写在一份 `deck.json` 里，格式见 [deck.json 规范](jnu-academic-ppt/references/deck-schema.md)，可参考 [`examples/`](jnu-academic-ppt/examples) 里的组会和答辩示例。以下命令在仓库根目录运行：

```bash
# 生成 PPT
python jnu-academic-ppt/scripts/build_deck.py jnu-academic-ppt/examples/组会示例.deck.json --theme jnu-teal --out 组会.pptx

# 交付前自检（有 ERROR 时退出码为 1）
python jnu-academic-ppt/scripts/check_deck.py 组会.pptx --theme jnu-teal
```

| 脚本 | 作用 |
|---|---|
| `build_deck.py` | `deck.json` + 主题 → 可编辑 `.pptx`。缺图默认中止；调试版式时可加 `--allow-missing-assets` |
| `check_deck.py` | 11 项静态自检；Windows 装有 PowerPoint 时加 `--deep` 可实测文字外框 |
| `render_preview.ps1` | 用本机 PowerPoint 把每页导出成 PNG，加 `-Contact` 会拼一张总览图（仅 Windows） |
| `gen_figure.py` | 在没有原生生图能力时，调用 OpenAI 图像接口生成**概念示意图** |
| `render_latex_table.py` | 检查并调用本机 LaTeX 工具链，把实验结果排成透明背景的高清 `booktabs` 三线表 |
| `smoke_test.py` | 全部主题 × 示例的冒烟测试和回归测试 |

`render_preview.ps1` 和 `--deep` 只会关闭它们自己启动的 PowerPoint，不会影响你已经打开的文件。

#### 常用选项：紧凑模式、三线表与 AI 生图

- **紧凑模式与问答备注**：`meta.duration_minutes` 写 10 分钟以内时自动进入紧凑模式（省掉目录页与章节过渡页，也可用 `meta.presentation_mode` 指定 `"compact"` / `"standard"`）；顶层 `qa` 会以精简版写进结尾页备注。
- **原生图表与三线表**：`layout: "chart"` 生成原生可编辑柱状/条形/折线图；`layout: "three-line-table"` 优先用 LaTeX `booktabs` 生成论文级透明 PNG 三线表，无 LaTeX 时自动回退为可编辑原生表格（详见 [tables.md](jnu-academic-ppt/references/tables.md) 与 [三线表示例.deck.json](jnu-academic-ppt/examples/%E4%B8%89%E7%BA%BF%E8%A1%A8%E7%A4%BA%E4%BE%8B.deck.json)）。
- **AI 概念示意图**：优先级为真实实验图 → 论文原图 → 助手自带生图 → `gen_figure.py`（只用于概念示意图与流程图，禁止画具体数据曲线）。

---

## 第二部分：本科论文 LaTeX 排版（`jnu-thesis-latex`）

对照暨南大学官方 Word 原件校准的两套 LaTeX 模板——同时涵盖**本科毕业论文（设计）**与**本科生课程论文**，配有一键建项目与编译检错脚本，既可以直接下载上传 Overleaf 使用，也可以作为 AI 技能把 Word 草稿或 Markdown 笔记直接排成符合学校规范的 PDF。

### 不用 AI？直接获取论文 LaTeX 模板

模板源文件全部位于 [`jnu-thesis-latex/assets/template/`](jnu-thesis-latex/assets/template)，官方 Word 模板与撰写规范原件保存在 [`jnu-thesis-latex/assets/official/`](jnu-thesis-latex/assets/official) 供核对：

| 模板 | 文档类与主文件 | 基类 | 适用内容 | 示例 PDF |
|---|---|---|---|---|
| **本科毕业论文（设计）** | [`jnuthesis.cls`](jnu-thesis-latex/assets/template/jnuthesis.cls) / [`jnuthesis.tex`](jnu-thesis-latex/assets/template/jnuthesis.tex) | `ctexbook` | 校徽校名封面、楷体诚信声明、中英文摘要、目录、分章正文、GB/T 7714 参考文献、附录、致谢 | [jnuthesis-example.pdf](examples/jnu-thesis-latex/jnuthesis-example.pdf)（15 页） |
| **本科生课程论文** | [`jnucourse.cls`](jnu-thesis-latex/assets/template/jnucourse.cls) / [`jnucourse.tex`](jnu-thesis-latex/assets/template/jnucourse.tex) | `ctexart` | 居中宋体课程论文封面（含`课程名称`）、题目/摘要/关键词与正文连续排版、可选页眉与目录 | [jnucourse-example.pdf](examples/jnu-thesis-latex/jnucourse-example.pdf)（5 页） |

> **直接编译（需 XeLaTeX）**：下载 `jnu-thesis-latex/assets/template/` 整个目录，在本地执行 `latexmk -xelatex jnuthesis.tex`（或 `jnucourse.tex`）；也可以打包上传到 **Overleaf / TeXPage**，在设置中把 Compiler 改为 **XeLaTeX**（Overleaf 建议文档类选项改用 `fontset=fandol`，或按 [`fonts/README.md`](jnu-thesis-latex/assets/template/fonts/README.md) 上传中易字体用 `fontset=bundled`）。

### 模板样式展示

#### 本科毕业论文（`jnuthesis`）

<p align="center">
  <img src="examples/jnu-thesis-latex/preview/thesis-cover.jpg" width="31%" alt="毕业论文封面">
  <img src="examples/jnu-thesis-latex/preview/thesis-abstract.jpg" width="31%" alt="毕业论文中文摘要与页眉">
  <img src="examples/jnu-thesis-latex/preview/thesis-body.jpg" width="31%" alt="毕业论文插图与公式编号">
</p>
<p align="center"><sub>从左至右：封面（校徽校名、自动折行下划线）、中文摘要页（小二标题与页眉横线）、正文插图与公式（<code>图 3-1</code>、<code>（式 3-1）</code> 与居中页码）；完整 15 页见 <a href="examples/jnu-thesis-latex/jnuthesis-example.pdf">jnuthesis-example.pdf</a></sub></p>

#### 本科生课程论文（`jnucourse`）

<p align="center">
  <img src="examples/jnu-thesis-latex/preview/course-cover.jpg" width="31%" alt="课程论文封面">
  <img src="examples/jnu-thesis-latex/preview/course-body.jpg" width="31%" alt="课程论文摘要与正文">
  <img src="examples/jnu-thesis-latex/preview/course-fig.jpg" width="31%" alt="课程论文表格与插图">
</p>
<p align="center"><sub>从左至右：居中宋体封面（36/18/15/14 bp 精确对齐官方 <code>.docx</code> XML）、摘要/关键词与正文连续排版、表格与插图示例；完整 5 页见 <a href="examples/jnu-thesis-latex/jnucourse-example.pdf">jnucourse-example.pdf</a></sub></p>

### 它和"让 AI 自己找个 LaTeX 模板写"有什么不同

- **按官方 Word 原件校准**：页边距（上/下 2.5 cm、左 3 cm、右 2 cm）、32.5 bp 官方行距网格（Word“1.5 倍行距 + 对齐网格”）、宋体正文 / 宋体加粗标题 / Times New Roman 西文，均对照 `assets/official/` 实测校准。
- **细节与边角全打磨**：
  - 参考文献内置 `biblatex` + `gb7714-2015` 顺序编码制，`\supercite` / `\upcite` 自动输出带方括号上标并压缩连续引用（如 `[1-3]`）。
  - 图表公式按章/节自动编号为 `图 1-1`、`表 1-1`、`（式 1-1）`；课程论文未分节时自动回退为 `图 1`、`表 1`、`（式 1）`；进入 `\jnuappendix` 附录后自动切换为 `图 A-1`、`表 A-1`、`（式 A-1）`。
  - 超长封面题目或课程名称自动居中折行并逐行加下划线，不会冲出版心。
- **跨平台字体方案**：`fontset=auto`（默认）自动适配 Windows（SimSun/SimHei/KaiTi）、macOS（Songti/Heiti/Kaiti）、Linux（Noto/Fandol），也支持 `fontset=bundled` 自带字体定稿。
- **自动编译与日志检错**：`build_thesis.py` 优先调用 `latexmk`，在 Windows MiKTeX 缺 Perl 时自动降级为 `xelatex → biber → xelatex ×2`，并自动筛出编译错误、未定义引用（`??`）、未定义文献和字体缺字。
- **AI 排版防呆**：`SKILL.md` 与 `references/` 会约束 AI 不擅自改 `.cls` 版式、不编造参考文献、自动清理官方占位说明文字并核对字数与引用格式。

### 论文技能用法（AI 对话 & 命令行）

装好 [`jnu-thesis-latex/`](jnu-thesis-latex) 技能后，可以直接对 AI 说：

> 用暨大毕业论文 LaTeX 模板帮我新建一个项目，把我这份 Word 初稿整理进去并编译成 PDF。

> 用暨大课程论文 LaTeX 模板帮我排版这门《自然语言处理导论》的结课论文，加上正文页眉和参考文献。

也可以直接用内置脚本在命令行一键建项目、填封面、编译检错：

```bash
# 1. 新建本科毕业论文项目（默认 --type thesis）
python jnu-thesis-latex/scripts/new_thesis.py 我的毕业论文 \
    --title "中文论文题目" --en-title "English Thesis Title" \
    --college 信息科学技术学院 --department 计算机科学系 --major 人工智能 \
    --name 张三 --student-id 2022000001 --advisor 李四 \
    --date 2027-05-20 --fontset windows

# 2. 新建本科生课程论文项目（--type course；如需正文页眉可加 --header）
python jnu-thesis-latex/scripts/new_thesis.py 我的课程论文 --type course \
    --title "基于深度学习的自然语言处理综述" --course 自然语言处理导论 \
    --college 信息科学技术学院 --major 人工智能 \
    --name 张三 --student-id 2025000001 --advisor 李四 \
    --date 2026-12-14 --fontset windows

# 3. 编译并自动检查错误 / 缺字 / 未定义引用（进入项目目录运行，自动识别 jnuthesis.tex 或 jnucourse.tex）
python jnu-thesis-latex/scripts/build_thesis.py
```

详细写作命令、格式规范核对表与排障见 [`writing-guide.md`](jnu-thesis-latex/references/writing-guide.md)、[`format-spec.md`](jnu-thesis-latex/references/format-spec.md) 与 [`troubleshooting.md`](jnu-thesis-latex/references/troubleshooting.md)。

> **提交前请务必核对**：本模板是社区整理的非官方 LaTeX 版本，学院或任课教师可能对页眉、页码、参考文献等另有规定。正式提交前，请务必将编译出的 PDF 与学院当年下发的官方模板（可对照 `jnu-thesis-latex/assets/official/` 原件）逐页比对。

---

## 第三部分：安装、仓库结构与许可

### 安装 AI 技能（两个技能可按需装一个，或一起装）

先把仓库下载到本地：

```bash
git clone https://github.com/LiGonghao3/jnu-academic-ppt-skill.git
```

仓库里包含两个独立的技能文件夹：**`jnu-academic-ppt/`**（PPT 汇报）与 **`jnu-thesis-latex/`**（本科论文 LaTeX），按你使用的 AI 助手放到对应技能目录即可：

| 助手 | PPT 技能目录 | 论文 LaTeX 技能目录 |
|---|---|---|
| Claude Code（个人全局） | `~/.claude/skills/jnu-academic-ppt/` | `~/.claude/skills/jnu-thesis-latex/` |
| Claude Code（项目级） | `<项目>/.claude/skills/jnu-academic-ppt/` | `<项目>/.claude/skills/jnu-thesis-latex/` |
| OpenAI Codex | `~/.codex/skills/jnu-academic-ppt/` | `~/.codex/skills/jnu-thesis-latex/` |
| 其他支持 Agent Skills 的助手 | 放入该助手技能目录，或让其阅读 `jnu-academic-ppt/SKILL.md` | 放入该助手技能目录，或让其阅读 `jnu-thesis-latex/SKILL.md` |

Windows 用户把 `~` 换成 `C:\Users\<你的用户名>`。想随仓库自动更新，可以用符号链接代替复制：

```powershell
# PowerShell（可能需要管理员权限或已开启开发者模式）
New-Item -ItemType SymbolicLink -Path "$HOME\.claude\skills\jnu-academic-ppt" -Target "<仓库路径>\jnu-academic-ppt"
New-Item -ItemType SymbolicLink -Path "$HOME\.claude\skills\jnu-thesis-latex" -Target "<仓库路径>\jnu-thesis-latex"
```

#### 环境依赖

- **PPT 生成（Python 3.9+）**：
  ```bash
  python -m pip install -r jnu-academic-ppt/requirements.txt
  ```
  > Windows 提示：如果输入 `python` 弹出了微软商店，请改用 `py`、Anaconda，或从 [python.org](https://www.python.org/downloads/) 安装 Python。Codex 会优先使用自带演示文稿与生图能力。
- **论文编译 & PPT 三线表（XeLaTeX）**：本地安装 TeX Live / MiKTeX / MacTeX（论文编译必须使用 **XeLaTeX** + `biber`，不可用 pdfLaTeX）；不想装本地环境时，论文可直接传 Overleaf（Compiler 选 XeLaTeX），PPT 三线表在无 LaTeX 时会自动回退为可编辑原生表格。

### 仓库结构

```text
jnu-academic-ppt-skill/
├── README.md
├── LICENSE
├── .github/workflows/                 # CI：PPT 冒烟测试 + 毕业论文/课程论文 XeLaTeX 编译测试
├── templates/                         # 五套暨大 PPT 模板（.pptx），不用 AI 直接下载
├── examples/                          # 双向效果展示
│   ├── attention-is-all-you-need/     # PPT 完整示例（Transformer 精读四主题成品 + 预览图 + 模拟问答）
│   └── jnu-thesis-latex/              # 论文示例（毕业论文 15 页 PDF + 课程论文 5 页 PDF + 预览图）
├── jnu-academic-ppt/                  # 技能 1：暨大学术 PPT 技能
│   ├── SKILL.md                       # 技能入口
│   ├── agents/openai.yaml             # Codex 界面元数据
│   ├── requirements.txt
│   ├── assets/                        # 周记模板、示例配图
│   ├── examples/                      # 组会、答辩、三线表示例 deck.json
│   ├── references/                    # 详细规范与用户教程
│   ├── scripts/                       # 生成、自检、预览、三线表、生图脚本
│   └── themes/                        # 五套主题：stencil.pptx + theme.json + 预览图
└── jnu-thesis-latex/                  # 技能 2：暨大本科论文 LaTeX 技能（模板为 GPL-3.0）
    ├── SKILL.md                       # 技能入口
    ├── agents/openai.yaml             # Codex 界面元数据
    ├── assets/
    │   ├── template/                  # jnuthesis / jnucourse 文档类、示例主文件、refs.bib、fonts 说明
    │   └── official/                  # 学校官方毕业论文与课程论文 Word 原件（供格式核对）
    ├── references/                    # 写作指引、格式规范要点、常见问题
    └── scripts/                       # new_thesis.py（一键建项目）与 build_thesis.py（编译检错）
```

### 设计原则与已知限制

- **信息严谨、诚实自检**：PPT 技能坚持先理主线再出页、不编数字、原生对象优先、区分静态估算与 PowerPoint 实测；论文技能坚持不改 `.cls` 版式、不编造参考文献、自动检查缺字与未定义引用。
- **环境限制**：PPT 的 `--deep` 实测与 `render_preview.ps1` 仅支持 Windows 桌面版 PowerPoint；PPT 换主题后需重新核对换行与图片裁切；论文模板在不同系统上因中文字体差异可能略有细微差别，定稿前请对照官方模板核验。

### 参与贡献

欢迎提 Issue 和 PR（新增 PPT 主题、完善论文模板规范、修 bug 等）。提交前请运行：

```bash
# PPT 冒烟与回归测试
python jnu-academic-ppt/scripts/smoke_test.py

# 论文模板新建与编译测试
python jnu-thesis-latex/scripts/new_thesis.py /tmp/test-thesis --title "测试" --name 测试 --fontset auto
python jnu-thesis-latex/scripts/build_thesis.py /tmp/test-thesis/jnuthesis.tex
python jnu-thesis-latex/scripts/new_thesis.py /tmp/test-course --type course --title "测试" --course 测试课程 --name 测试 --fontset auto
python jnu-thesis-latex/scripts/build_thesis.py /tmp/test-course/jnucourse.tex
```

新增 PPT 主题流程见 [主题规范](jnu-academic-ppt/references/themes.md)。

### 许可与素材说明

- 本仓库代码与文档采用 [MIT 许可](LICENSE)。
- `jnu-thesis-latex/assets/template/` 中的 LaTeX 模板衍生自 [SolarAscent/JNU-Thesis-LaTeX-Template](https://github.com/SolarAscent/JNU-Thesis-LaTeX-Template)，继续沿用 **GPL-3.0 许可**（详见 [`NOTICE.md`](jnu-thesis-latex/assets/template/NOTICE.md) 与 [`LICENSE`](jnu-thesis-latex/assets/template/LICENSE)）。
- `templates/` 中的 PPT 模板、`themes/` 中的背景/校徽/照片、`jnu-thesis-latex/assets/template/figs/` 中的校徽校名以及 `jnu-thesis-latex/assets/official/` 中的学校官方文件，相关权利均归暨南大学及原权利人所有，不在 MIT 许可范围内，仅供本校学生在符合学校规定的场合使用。本项目为学生自发的开源工具，并非暨南大学官方项目。
